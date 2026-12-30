package com.x4d.magisk;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.widget.Toast;

/* JADX INFO: loaded from: classes5.dex */
public final class DevAuto {
    public static volatile boolean manualOff;
    private static volatile boolean running;

    public interface Done {
        void done(boolean z, String str);
    }

    private DevAuto() {
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.DevAuto$1] */
    public static void grant(final Activity activity, final Done done) {
        if (!can(activity)) {
            new Thread() { // from class: com.x4d.magisk.DevAuto.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    String str = "pm grant " + activity.getPackageName() + " android.permission.WRITE_SECURE_SETTINGS";
                    final String strValueOf = "";
                    try {
                        if (Adb.ready()) {
                            Adb.shell(str);
                        } else {
                            ShizukuHelper.exec(str);
                        }
                    } catch (Throwable th) {
                        strValueOf = String.valueOf(th.getMessage());
                    }
                    final boolean zCan = DevAuto.can(activity);
                    new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.DevAuto.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            done.done(zCan, strValueOf);
                        }
                    });
                }
            }.start();
        } else {
            done.done(true, "");
        }
    }

    public static void openSettings(Activity activity) {
        try {
            if (can(activity) && !devOn(activity)) {
                enable(activity);
            }
        } catch (Throwable th) {
        }
        try {
            activity.startActivity(new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS"));
        } catch (Throwable th2) {
            try {
                activity.startActivity(new Intent("android.settings.DEVICE_INFO_SETTINGS"));
                Toast.makeText(activity, "Developer options is hidden. Tap Build number 7 times to unlock it.", 1).show();
            } catch (Throwable th3) {
                Toast.makeText(activity, "Could not open Settings.", 1).show();
            }
        }
    }

    public static boolean can(Context context) {
        return context.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0;
    }

    private static int get(ContentResolver contentResolver, String str) {
        try {
            return Settings.Global.getInt(contentResolver, str, 0);
        } catch (Throwable th) {
            return 0;
        }
    }

    private static boolean put(ContentResolver contentResolver, String str, int i) {
        try {
            return Settings.Global.putInt(contentResolver, str, i);
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean devOn(Context context) {
        return get(context.getContentResolver(), "development_settings_enabled") == 1;
    }

    public static boolean usbOn(Context context) {
        return get(context.getContentResolver(), "adb_enabled") == 1;
    }

    public static boolean wifiOn(Context context) {
        return get(context.getContentResolver(), "adb_wifi_enabled") == 1;
    }

    public static String status(Context context) {
        if (can(context)) {
            return "Developer options: " + (devOn(context) ? "ON" : "OFF") + "\nUSB debugging: " + (usbOn(context) ? "ON" : "OFF") + "\nWireless debugging: " + (wifiOn(context) ? "ON" : "OFF");
        }
        return "Permission missing: WRITE_SECURE_SETTINGS is not granted yet.";
    }

    public static boolean enable(Context context) {
        if (!can(context)) {
            return false;
        }
        ContentResolver contentResolver = context.getContentResolver();
        boolean zPut = put(contentResolver, "development_settings_enabled", 1) & put(contentResolver, "adb_enabled", 1);
        if (Build.VERSION.SDK_INT >= 30) {
            put(contentResolver, "adb_wifi_enabled", 1);
            return zPut;
        }
        return zPut;
    }

    public static boolean disableMaster(Context context) {
        if (can(context)) {
            return put(context.getContentResolver(), "development_settings_enabled", 0);
        }
        return false;
    }

    public static boolean disable(Context context) {
        if (!can(context)) {
            return false;
        }
        ContentResolver contentResolver = context.getContentResolver();
        if (Build.VERSION.SDK_INT >= 30) {
            put(contentResolver, "adb_wifi_enabled", 0);
        }
        put(contentResolver, "adb_enabled", 0);
        return put(contentResolver, "development_settings_enabled", 0);
    }

    public static void onBoot(final Context context) {
        try {
            if (Prefs.bool(context, "devAuto", false) && can(context)) {
                enable(context);
                if (!running) {
                    running = true;
                    new Thread() { // from class: com.x4d.magisk.DevAuto.2
                        @Override // java.lang.Thread, java.lang.Runnable
                        public void run() {
                            try {
                                long jCurrentTimeMillis = System.currentTimeMillis() + 120000;
                                while (System.currentTimeMillis() < jCurrentTimeMillis) {
                                    DevAuto.enable(context);
                                    if (DevAuto.wifiOn(context) || Build.VERSION.SDK_INT < 30) {
                                        Thread.sleep(4000L);
                                        if (Adb.connect()) {
                                            break;
                                        }
                                    }
                                    Thread.sleep(5000L);
                                }
                            } catch (Throwable th) {
                            } finally {
                                boolean unused = DevAuto.running = false;
                            }
                        }
                    }.start();
                }
            }
        } catch (Throwable th) {
        }
    }
}
