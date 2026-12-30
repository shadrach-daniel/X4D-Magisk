package com.x4d.magisk;

import android.app.AppOpsManager;
import android.content.Context;
import android.os.PowerManager;
import android.os.Process;
import android.provider.Settings;

/* JADX INFO: loaded from: classes.dex */
public final class Caps {
    private Caps() {
    }

    public static boolean secure(Context context) {
        return context.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0;
    }

    public static boolean usage(Context context) {
        try {
            return ((AppOpsManager) context.getSystemService("appops")).checkOpNoThrow("android:get_usage_stats", Process.myUid(), context.getPackageName()) == 0;
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean writeSettings(Context context) {
        return Settings.System.canWrite(context);
    }

    public static boolean standalone(Context context) {
        return secure(context) && usage(context);
    }

    public static boolean battery(Context context) {
        try {
            return ((PowerManager) context.getSystemService("power")).isIgnoringBatteryOptimizations(context.getPackageName());
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean exemptBattery(Context context) throws Exception {
        String packageName = context.getPackageName();
        return ShizukuHelper.exec("{\ncmd deviceidle whitelist +" + packageName + "\nappops set " + packageName + " RUN_ANY_IN_BACKGROUND allow\nappops set " + packageName + " RUN_IN_BACKGROUND allow\nam set-standby-bucket " + packageName + " active\necho done\n} 2>/dev/null").contains("done");
    }

    public static boolean overlay(Context context) {
        return Settings.canDrawOverlays(context);
    }

    public static boolean grantOverlay(Context context) throws Exception {
        ShizukuHelper.exec("appops set " + context.getPackageName() + " SYSTEM_ALERT_WINDOW allow 2>/dev/null");
        return Settings.canDrawOverlays(context);
    }

    public static boolean setup(Context context) throws Exception {
        String packageName = context.getPackageName();
        return ShizukuHelper.exec("{\npm grant " + packageName + " android.permission.WRITE_SECURE_SETTINGS\npm grant " + packageName + " android.permission.POST_NOTIFICATIONS\npm grant " + packageName + " android.permission.DUMP\nappops set " + packageName + " GET_USAGE_STATS allow\nappops set " + packageName + " WRITE_SETTINGS allow\nappops set " + packageName + " SYSTEM_ALERT_WINDOW allow\nappops set " + packageName + " MANAGE_EXTERNAL_STORAGE allow\npm grant " + packageName + " android.permission.WRITE_EXTERNAL_STORAGE\npm grant " + packageName + " android.permission.READ_EXTERNAL_STORAGE\nappops set " + packageName + " RUN_ANY_IN_BACKGROUND allow\nappops set " + packageName + " RUN_IN_BACKGROUND allow\ncmd deviceidle whitelist +" + packageName + "\nam set-standby-bucket " + packageName + " active\necho done\n} 2>/dev/null").contains("done");
    }
}
