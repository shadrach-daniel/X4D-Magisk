package com.x4d.magisk;

import android.app.Activity;
import android.app.AppOpsManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.PowerManager;
import android.os.Process;
import android.widget.Toast;
import rikka.shizuku.ShizukuProvider;

/* JADX INFO: loaded from: classes7.dex */
public final class Perms {
    private static final String[] GRANTS = {"android.permission.WRITE_SECURE_SETTINGS", "android.permission.DUMP", "android.permission.POST_NOTIFICATIONS", "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE", ShizukuProvider.PERMISSION};
    private static final String[][] OPS = {new String[]{"android:get_usage_stats", "GET_USAGE_STATS"}, new String[]{"android:system_alert_window", "SYSTEM_ALERT_WINDOW"}, new String[]{"android:write_settings", "WRITE_SETTINGS"}, new String[]{"android:manage_external_storage", "MANAGE_EXTERNAL_STORAGE"}, new String[]{"android:request_install_packages", "REQUEST_INSTALL_PACKAGES"}};
    private static volatile boolean busy;
    private static boolean told;

    private Perms() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SharedPreferences store(Context context) {
        return context.getSharedPreferences("lowkey_perms", 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String current(Context context) {
        String packageName = context.getPackageName();
        StringBuilder sb = new StringBuilder();
        for (String str : GRANTS) {
            if (context.checkSelfPermission(str) == 0) {
                sb.append("pm grant ").append(packageName).append(' ').append(str).append('\n');
            }
        }
        AppOpsManager appOpsManager = (AppOpsManager) context.getSystemService("appops");
        for (String[] strArr : OPS) {
            try {
                if (appOpsManager.checkOpNoThrow(strArr[0], Process.myUid(), packageName) == 0) {
                    sb.append("appops set ").append(packageName).append(' ').append(strArr[1]).append(" allow\n");
                }
            } catch (Exception e) {
            }
        }
        try {
            if (((PowerManager) context.getSystemService("power")).isIgnoringBatteryOptimizations(packageName)) {
                sb.append("dumpsys deviceidle whitelist +").append(packageName).append('\n');
            }
        } catch (Exception e2) {
        }
        return sb.toString();
    }

    public static void save(Context context) {
        SharedPreferences sharedPreferencesStore = store(context);
        StringBuilder sb = new StringBuilder(sharedPreferencesStore.getString("cmds", ""));
        for (String str : current(context).split("\n")) {
            if (str.length() > 0 && sb.indexOf(str + "\n") < 0) {
                sb.append(str).append('\n');
            }
        }
        sharedPreferencesStore.edit().putString("cmds", sb.toString()).commit();
    }

    /* JADX WARN: Type inference failed for: r1v4, types: [com.x4d.magisk.Perms$1] */
    public static void restore(final Activity activity) {
        final String string = store(activity).getString("cmds", "");
        if (string.length() != 0 && !busy) {
            busy = true;
            new Thread() { // from class: com.x4d.magisk.Perms.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    boolean zContains = true;
                    final String str = null;
                    try {
                        RootShell.probeBlocking();
                        if (ShizukuHelper.state() != 2) {
                            try {
                                Adb.connect();
                            } catch (Exception e) {
                            }
                        }
                        if (ShizukuHelper.state() != 2) {
                            if (!Perms.told) {
                                boolean unused = Perms.told = true;
                                str = "To restore permissions, turn on Wireless debugging and tap Reconnect.";
                            }
                        } else {
                            ShizukuHelper.exec(string);
                            String strCurrent = Perms.current(activity);
                            for (String str2 : string.split("\n")) {
                                zContains &= strCurrent.contains(str2 + "\n");
                            }
                            if (zContains) {
                                Perms.store(activity).edit().remove("cmds").commit();
                                str = "Permissions restored.";
                            } else {
                                str = null;
                            }
                        }
                    } catch (Exception e2) {
                        str = "Permissions not restored yet: " + e2.getMessage();
                    }
                    boolean unused2 = Perms.busy = false;
                    if (str != null) {
                        activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.Perms.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                Toast.makeText(activity, str, 1).show();
                            }
                        });
                    }
                }
            }.start();
        }
    }

    public static void onResume(Activity activity) {
        Pin.once(activity);
        restore(activity);
    }
}
