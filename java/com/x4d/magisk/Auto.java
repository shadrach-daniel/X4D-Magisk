package com.x4d.magisk;

import android.app.Activity;
import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.Date;

/* JADX INFO: loaded from: classes16.dex */
public final class Auto {
    static SharedPreferences p(Context context) {
        return context.getSharedPreferences("x4dauto", 0);
    }

    static boolean on(Context context, String str) {
        if (str.equals("ladb") || str.equals("shz")) {
            return true;
        }
        return p(context).getBoolean(str, (str.equals("boost") || str.equals("bt") || str.equals("loc") || str.equals("loc")) ? false : true);
    }

    static void status(Context context, String str) {
        p(context).edit().putString("status", str + "  (" + new SimpleDateFormat("MMM d HH:mm").format(new Date()) + ")").commit();
    }

    public static boolean capped(Context context) {
        return p(context).getBoolean("capped", false);
    }

    /* JADX WARN: Type inference failed for: r0v9, types: [com.x4d.magisk.Auto$1] */
    public static void boot(Context context) {
        final Context applicationContext = context.getApplicationContext();
        try {
            if (on(applicationContext, "boost")) {
                applicationContext.startForegroundService(new Intent(applicationContext, (Class<?>) ChargeService.class));
            }
            if (on(applicationContext, "shz") || on(applicationContext, "ladb")) {
                status(applicationContext, "Waiting for Wi-Fi");
                ((JobScheduler) applicationContext.getSystemService("jobscheduler")).schedule(new JobInfo.Builder(7301, new ComponentName(applicationContext.getPackageName(), "com.x4d.magisk.X4dBootJob")).setRequiredNetworkType(2).build());
                new Thread() { // from class: com.x4d.magisk.Auto.1
                    @Override // java.lang.Thread, java.lang.Runnable
                    public void run() {
                        try {
                            if (Auto.on(applicationContext, "shz") && !X4dShz.off(applicationContext) && RootShell.probeBlocking() && X4dShz.start(applicationContext)) {
                                Auto.status(applicationContext, "Shizuku started with root");
                            }
                        } catch (Throwable th) {
                        }
                    }
                }.start();
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [com.x4d.magisk.Auto$2] */
    public static boolean job(final JobService jobService, final JobParameters jobParameters) {
        if (!on(jobService, "shz") && !on(jobService, "ladb")) {
            return false;
        }
        new Thread() { // from class: com.x4d.magisk.Auto.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                String str;
                String str2;
                boolean z;
                boolean zStart;
                boolean z2 = true;
                boolean zConnect = !Auto.on(jobService, "ladb");
                if (Auto.on(jobService, "shz") && !X4dShz.off(jobService)) {
                    z2 = false;
                }
                int i = 0;
                while (i < 3 && (!zConnect || !z2)) {
                    try {
                        Thread.sleep(4000L);
                    } catch (Throwable th) {
                    }
                    if (!zConnect) {
                        try {
                            if (!ConnCard.ladbOff()) {
                                zConnect = Adb.connect();
                            }
                        } catch (Throwable th2) {
                            z = zConnect;
                        }
                    }
                    z = zConnect;
                    if (z2) {
                        zStart = z2;
                    } else {
                        try {
                            zStart = X4dShz.start(jobService);
                        } catch (Throwable th3) {
                        }
                    }
                    z2 = zStart;
                    i++;
                    zConnect = z;
                }
                JobService jobService2 = jobService;
                StringBuilder sbAppend = new StringBuilder().append("LADB: ");
                if (Auto.on(jobService, "ladb")) {
                    str = zConnect ? "connected" : "failed";
                } else {
                    str = "off";
                }
                StringBuilder sbAppend2 = sbAppend.append(str).append(", Shizuku: ");
                if (!Auto.on(jobService, "shz") || X4dShz.off(jobService)) {
                    str2 = "off";
                } else {
                    str2 = z2 ? "started" : "failed";
                }
                Auto.status(jobService2, sbAppend2.append(str2).toString());
                jobService.jobFinished(jobParameters, false);
            }
        }.start();
        return true;
    }

    static void sw(final Activity activity, LinearLayout linearLayout, String str, final String str2) {
        Switch r0 = new Switch(activity);
        r0.setText(str);
        r0.setTextColor(-1);
        r0.setChecked(on(activity, str2));
        int iDp = UI.dp(activity, 8.0f);
        r0.setPadding(0, iDp, 0, iDp);
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.x4d.magisk.Auto.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                Auto.p(activity).edit().putBoolean(str2, z).commit();
                if (str2.equals("boost") || (Auto.on(activity, "boost") && !str2.equals("ladb") && !str2.equals("shz"))) {
                    try {
                        activity.startForegroundService(new Intent(activity, (Class<?>) ChargeService.class));
                    } catch (Throwable th) {
                    }
                }
            }
        });
        linearLayout.addView(r0, new LinearLayout.LayoutParams(-1, -2));
    }

    public static void add(Activity activity, LinearLayout linearLayout) {
        try {
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setOrientation(1);
            int iDp = UI.dp(activity, 18.0f);
            linearLayout2.setPadding(iDp, iDp, iDp, iDp);
            linearLayout2.setBackground(UI.card(activity, 24.0f, UI.MINT));
            TextView textView = new TextView(activity);
            textView.setTextColor(-1);
            textView.setText("Auto-start on boot · v4.5.1\nLast: " + p(activity).getString("status", "no boot yet"));
            linearLayout2.addView(textView);
            TextView textView2 = new TextView(activity);
            textView2.setTextColor(-1);
            textView2.setText("LADB and Shizuku start automatically after reboot.");
            linearLayout2.addView(textView2);
            sw(activity, linearLayout2, "Charge Boost while plugged in", "boost");
            sw(activity, linearLayout2, "Boost: use 30 Hz if the screen has it", "hz30");
            sw(activity, linearLayout2, "Boost: limit background apps", "limit");
            sw(activity, linearLayout2, "Boost: turn location off", "loc");
            sw(activity, linearLayout2, "Boost: turn Bluetooth off", "bt");
            if (on(activity, "boost")) {
                try {
                    activity.startForegroundService(new Intent(activity, (Class<?>) ChargeService.class));
                } catch (Throwable th) {
                }
            }
            if (activity.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") != 0 || !Settings.System.canWrite(activity)) {
                TextView textView3 = new TextView(activity);
                textView3.setTextColor(-1);
                textView3.setText("Some permissions are missing. Open the permissions card on Home.");
                linearLayout2.addView(textView3);
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(0, 0, 0, UI.dp(activity, 14.0f));
            linearLayout.addView(linearLayout2, layoutParams);
        } catch (Throwable th2) {
            TextView textView4 = new TextView(activity);
            textView4.setTextColor(-1);
            textView4.setText("Auto-start card failed (4.4.1): " + th2);
            linearLayout.addView(textView4);
        }
    }
}
