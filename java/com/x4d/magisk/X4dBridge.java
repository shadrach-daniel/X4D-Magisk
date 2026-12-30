package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Toast;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes13.dex */
public final class X4dBridge {
    private static final String MARK = "x4d-bridge";
    static final String PKG = "moe.shizuku.privileged.api";
    private static final String TMP = "/data/local/tmp/x4d-bridge.apk";
    private static final String VERSION = "x4d-bridge-1.1";
    private static volatile boolean working;

    private X4dBridge() {
    }

    static boolean isBridge(PackageManager packageManager) {
        try {
            String str = packageManager.getPackageInfo("moe.shizuku.privileged.api", 0).versionName;
            return str != null && str.startsWith(MARK);
        } catch (Throwable th) {
            return false;
        }
    }

    public static PackageInfo realShizuku(PackageManager packageManager, String str, int i) throws PackageManager.NameNotFoundException {
        PackageInfo packageInfo = packageManager.getPackageInfo(str, i);
        if (packageInfo.versionName != null && packageInfo.versionName.startsWith(MARK)) {
            throw new PackageManager.NameNotFoundException(str);
        }
        return packageInfo;
    }

    public static Intent realLaunchIntent(PackageManager packageManager, String str) {
        if (isBridge(packageManager)) {
            return null;
        }
        return packageManager.getLaunchIntentForPackage(str);
    }

    public static void addRow(final Activity activity, LinearLayout linearLayout) {
        Button button = new Button(activity);
        button.setText("Let other apps detect Shizuku");
        button.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.X4dBridge.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                X4dBridge.ask(activity);
            }
        });
        linearLayout.addView(button);
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("x4dbridge", 0);
    }

    private static boolean settled(PackageManager packageManager) {
        try {
            String str = packageManager.getPackageInfo("moe.shizuku.privileged.api", 0).versionName;
            return str == null || !str.startsWith(MARK) || VERSION.equals(str);
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String installCommand(Context context) {
        return "A=$(pm path " + context.getPackageName() + " | head -n1 | cut -d: -f2); rm -f " + TMP + "; unzip -p \"$A\" assets/bridge/x4d-shizuku-bridge.apk > " + TMP + " && pm install -r " + TMP + " 2>&1; rm -f " + TMP;
    }

    /* JADX WARN: Type inference failed for: r1v6, types: [com.x4d.magisk.X4dBridge$2] */
    public static void auto(Context context) {
        final Context applicationContext = context.getApplicationContext();
        if (!working && !prefs(applicationContext).getBoolean("removed", false) && !settled(applicationContext.getPackageManager())) {
            working = true;
            new Thread() { // from class: com.x4d.magisk.X4dBridge.2
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    final String strValueOf = "";
                    for (int i = 0; i < 10; i++) {
                        try {
                            if (strValueOf.contains("Success")) {
                                break;
                            }
                            Thread.sleep(1000L);
                            try {
                                if (Shizuku.pingBinder()) {
                                    strValueOf = ShizukuHelper.exec(X4dBridge.installCommand(applicationContext)).trim();
                                }
                            } catch (Throwable th) {
                                strValueOf = String.valueOf(th.getMessage());
                            }
                        } catch (InterruptedException e) {
                            boolean unused = X4dBridge.working = false;
                        } catch (Throwable th2) {
                            boolean unused2 = X4dBridge.working = false;
                            throw th2;
                        }
                    }
                    boolean unused3 = X4dBridge.working = false;
                    new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.X4dBridge.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            String str;
                            Context context2 = applicationContext;
                            if (strValueOf.contains("Success")) {
                                str = "Shizuku bridge installed. Reopen apps that use Shizuku.";
                            } else {
                                str = "Shizuku bridge not installed: " + strValueOf;
                            }
                            Toast.makeText(context2, str, 1).show();
                        }
                    });
                }
            }.start();
        }
    }

    public static void keepUsbDebugging() {
        try {
            Context contextCtx = Adb.ctx();
            if (contextCtx.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0 && Settings.Global.getInt(contextCtx.getContentResolver(), "development_settings_enabled", 0) == 1 && Settings.Global.getInt(contextCtx.getContentResolver(), "adb_enabled", 0) != 1) {
                Settings.Global.putInt(contextCtx.getContentResolver(), "adb_enabled", 1);
                Thread.sleep(1500L);
            }
        } catch (Throwable th) {
        }
    }

    static void ask(final Activity activity) {
        final boolean z;
        String str;
        boolean zPingBinder = false;
        PackageManager packageManager = activity.getPackageManager();
        try {
            packageManager.getPackageInfo("moe.shizuku.privileged.api", 0);
            z = true;
        } catch (Throwable th) {
            z = false;
        }
        if (z && !isBridge(packageManager)) {
            toast(activity, "The original Shizuku app is installed, so other apps can already see it. Uninstall it first if you want the X4D bridge instead.");
            return;
        }
        try {
            zPingBinder = Shizuku.pingBinder();
        } catch (Throwable th2) {
        }
        if (!zPingBinder) {
            toast(activity, "Tap Start first. The bridge is installed through the running server.");
            return;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(activity).setTitle(z ? "Bridge is installed" : "Install the bridge?");
        if (z) {
            str = "Other apps can see Shizuku. Remove the bridge?";
        } else {
            str = "Some apps look for the package moe.shizuku.privileged.api before they use Shizuku. This installs a small helper app with that name. It has no server of its own; X4D Magisk still does the work.";
        }
        title.setMessage(str).setPositiveButton(z ? "Remove" : "Install", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.X4dBridge.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                X4dBridge.apply(activity, z);
            }
        }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [com.x4d.magisk.X4dBridge$4] */
    static void apply(final Activity activity, final boolean z) {
        toast(activity, z ? "Removing..." : "Installing...");
        prefs(activity).edit().putBoolean("removed", z).commit();
        final String strInstallCommand = z ? "pm uninstall moe.shizuku.privileged.api 2>&1" : installCommand(activity);
        new Thread() { // from class: com.x4d.magisk.X4dBridge.4
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String strValueOf;
                try {
                    strValueOf = ShizukuHelper.exec(strInstallCommand).trim();
                } catch (Throwable th) {
                    strValueOf = String.valueOf(th.getMessage());
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.X4dBridge.4.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (strValueOf.contains("Success")) {
                            X4dBridge.toast(activity, z ? "Bridge removed." : "Done. Force stop the other app, then open it again.");
                        } else {
                            X4dBridge.toast(activity, (z ? "Remove failed: " : "Install failed: ") + (strValueOf.length() == 0 ? "no output from the shell" : strValueOf));
                        }
                    }
                });
            }
        }.start();
    }

    static void toast(Activity activity, String str) {
        Toast.makeText(activity, str, 1).show();
    }
}
