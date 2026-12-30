package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.RandomAccessFile;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes17.dex */
public final class PersistAdb {
    private static final String TEST = "id; setprop persist.adb.tcp.port 5555 2>&1; [ \"$(getprop persist.adb.tcp.port)\" = 5555 ] && echo SAVED || echo BLOCKED";

    private PersistAdb() {
    }

    static boolean enabled(Context context) {
        return context.getSharedPreferences("persistadb", 0).getBoolean("on", false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static File file(Context context) {
        return new File(context.getFilesDir(), "persist_adb.log");
    }

    static synchronized void log(Context context, String str) {
        if (context != null) {
            try {
                File file = file(context);
                if (file.length() > 120000) {
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
                    byte[] bArr = new byte[60000];
                    randomAccessFile.seek(file.length() - ((long) bArr.length));
                    randomAccessFile.readFully(bArr);
                    randomAccessFile.close();
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    fileOutputStream.write(bArr);
                    fileOutputStream.close();
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream(file, true);
                fileOutputStream2.write((new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date()) + "  " + str + "\n").getBytes("UTF-8"));
                fileOutputStream2.close();
            } catch (Throwable th) {
            }
        }
    }

    static synchronized String read(Context context) {
        String str;
        int i;
        int i2;
        int i3 = 0;
        synchronized (PersistAdb.class) {
            try {
                File file = file(context);
                byte[] bArr = new byte[(int) file.length()];
                FileInputStream fileInputStream = new FileInputStream(file);
                while (true) {
                    i = i3;
                    if (i >= bArr.length || (i2 = fileInputStream.read(bArr, i, bArr.length - i)) < 0) {
                        break;
                    }
                    i3 = i2 + i;
                }
                fileInputStream.close();
                str = new String(bArr, 0, i, "UTF-8");
            } catch (Throwable th) {
                str = "Log is empty.";
            }
        }
        return str;
    }

    public static void cmd(String[] strArr, String str) {
        String strTrim;
        if (strArr != null) {
            try {
                if (strArr.length != 0) {
                    if ("pair".equals(strArr[0])) {
                        strTrim = "pair (code hidden)";
                    } else if ("connect".equals(strArr[0]) || "disconnect".equals(strArr[0]) || (strArr.length > 2 && "tcpip".equals(strArr[2])) || (strArr.length > 3 && "shell".equals(strArr[2]) && "id".equals(strArr[3]))) {
                        StringBuilder sb = new StringBuilder();
                        for (String str2 : strArr) {
                            sb.append(str2).append(' ');
                        }
                        strTrim = sb.toString().trim();
                    } else {
                        return;
                    }
                    String strReplace = str == null ? "" : str.trim().replace('\n', ' ');
                    if (strReplace.length() > 200) {
                        strReplace = strReplace.substring(0, 200);
                    }
                    log(Adb.ctx(), "adb " + strTrim + " -> " + strReplace);
                }
            } catch (Throwable th) {
            }
        }
    }

    static boolean portOpen() {
        try {
            Socket socket = new Socket();
            try {
                socket.connect(new InetSocketAddress("127.0.0.1", 5555), 1500);
                return true;
            } finally {
                socket.close();
            }
        } catch (Throwable th) {
            return false;
        }
    }

    private static String prop(String str) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ProcessBuilder("getprop", str).start().getInputStream()));
            String line = bufferedReader.readLine();
            bufferedReader.close();
            return (line == null || line.length() == 0) ? "(empty)" : line;
        } catch (Throwable th) {
            return "(unreadable)";
        }
    }

    static String snapshot(Context context) {
        return "uptime=" + (SystemClock.elapsedRealtime() / 1000) + "s port5555=" + (portOpen() ? "OPEN" : "closed") + " persist.adb.tcp.port=" + prop("persist.adb.tcp.port") + " service.adb.tcp.port=" + prop("service.adb.tcp.port") + " secureSettings=" + (context.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0) + " paired=" + context.getSharedPreferences("ladb", 0).getBoolean("paired", false) + " ladbOff=" + ConnCard.ladbOff();
    }

    private static boolean shizukuReady() {
        try {
            return Shizuku.pingBinder() && Shizuku.checkSelfPermission() == 0;
        } catch (Throwable th) {
            return false;
        }
    }

    static String test(Context context) {
        String str;
        String strShell;
        try {
            if (shizukuReady()) {
                str = "Shizuku (same shell as rish)";
                strShell = ShizukuHelper.exec(TEST);
            } else if (Adb.ready() || Adb.connect()) {
                str = "LADB";
                strShell = Adb.shell(TEST);
            } else {
                log(context, "TEST not run: no Shizuku and no LADB. " + Adb.last);
                return "Start Shizuku or connect LADB first.";
            }
            String strTrim = strShell.trim();
            log(context, "TEST via " + str + ":\n" + strTrim);
            log(context, "TEST state: " + snapshot(context));
            if (strTrim.endsWith("SAVED")) {
                return "SAVED. Reboot, then check the log: the AFTER BOOT line shows if port 5555 came back by itself.";
            }
            return "BLOCKED. Android refused the property. Turn on the switch so the app re-opens the port after each reboot (needs Wi-Fi once).";
        } catch (Throwable th) {
            log(context, "TEST error: " + th);
            return "Error: " + th.getMessage();
        }
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [com.x4d.magisk.PersistAdb$1] */
    public static void onBoot(Context context) {
        final Context applicationContext = context.getApplicationContext();
        new Thread() { // from class: com.x4d.magisk.PersistAdb.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                try {
                    PersistAdb.log(applicationContext, (SystemClock.elapsedRealtime() < 600000 ? "AFTER REBOOT" : "APP UPDATE, not a reboot") + " (Android " + Build.VERSION.RELEASE + ", " + Build.MANUFACTURER + " " + Build.MODEL + "): " + PersistAdb.snapshot(applicationContext));
                    if (PersistAdb.enabled(applicationContext)) {
                        PersistAdb.schedule(applicationContext);
                    }
                } catch (Throwable th) {
                    PersistAdb.log(applicationContext, "boot error: " + th);
                }
            }
        }.start();
    }

    static void schedule(Context context) {
        try {
            log(context, ((JobScheduler) context.getSystemService("jobscheduler")).schedule(new JobInfo.Builder(7302, new ComponentName(context.getPackageName(), "com.x4d.magisk.PersistJob")).setRequiredNetworkType(2).build()) == 1 ? "Re-open job scheduled, waiting for Wi-Fi." : "Could not schedule the re-open job.");
        } catch (Throwable th) {
            log(context, "Schedule error: " + th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.PersistAdb$2] */
    public static void later(final Activity activity, final TextView textView, final boolean z) {
        textView.setText("Working...");
        new Thread() { // from class: com.x4d.magisk.PersistAdb.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String strTest = z ? PersistAdb.test(activity) : PersistAdb.snapshot(activity).replace(' ', '\n');
                if (!z) {
                    PersistAdb.log(activity, "STATUS " + PersistAdb.snapshot(activity));
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.PersistAdb.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        textView.setText(strTest);
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showLog(final Activity activity) {
        final String str = read(activity);
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextSize(11.0f);
        textView.setTextIsSelectable(true);
        textView.setPadding(32, 24, 32, 24);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.addView(textView);
        new AlertDialog.Builder(activity).setTitle("Persistent ADB log").setView(scrollView).setPositiveButton("Copy", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.PersistAdb.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ((ClipboardManager) activity.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("persist adb log", str));
                Toast.makeText(activity, "Log copied", 0).show();
            }
        }).setNeutralButton("Clear", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.PersistAdb.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                PersistAdb.file(activity).delete();
            }
        }).setNegativeButton("Close", (DialogInterface.OnClickListener) null).show();
    }

    public static void add(final Activity activity, LinearLayout linearLayout) {
        try {
            GlassLayout glassLayoutCard = Glass.card(activity, linearLayout, -11337776);
            glassLayoutCard.setOrientation(1);
            Switch r1 = new Switch(activity);
            r1.setText("Persistent ADB (port 5555)");
            r1.setTextColor(-1);
            r1.setTextSize(15.0f);
            r1.setChecked(enabled(activity));
            glassLayoutCard.addView(r1, new LinearLayout.LayoutParams(-1, -2));
            final TextView textView = new TextView(activity);
            textView.setTextColor(-1);
            textView.setTextSize(13.0f);
            textView.setText("No root or LSPosed. Test whether your phone lets the port be saved. If it is blocked, the switch re-opens it after reboot once Wi-Fi connects.\nPort 5555 is reachable from your network, so switch this off on public Wi-Fi.");
            glassLayoutCard.addView(textView);
            r1.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.x4d.magisk.PersistAdb.5
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    activity.getSharedPreferences("persistadb", 0).edit().putBoolean("on", z).commit();
                    PersistAdb.log(activity, "Switch " + (z ? "ON" : "OFF"));
                    if (z) {
                        PersistAdb.schedule(activity);
                    } else {
                        ((JobScheduler) activity.getSystemService("jobscheduler")).cancel(7302);
                    }
                }
            });
            Glass.button(activity, linearLayout, "Test persist (setprop)", new View.OnClickListener() { // from class: com.x4d.magisk.PersistAdb.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PersistAdb.later(activity, textView, true);
                }
            });
            Glass.button(activity, linearLayout, "Check ADB status", new View.OnClickListener() { // from class: com.x4d.magisk.PersistAdb.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PersistAdb.later(activity, textView, false);
                }
            });
            Glass.button(activity, linearLayout, "View log", new View.OnClickListener() { // from class: com.x4d.magisk.PersistAdb.8
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PersistAdb.showLog(activity);
                }
            });
        } catch (Throwable th) {
            log(activity, "card error: " + th);
        }
    }
}
