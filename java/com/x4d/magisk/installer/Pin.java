package com.x4d.magisk.installer;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.content.SharedPreferences;
import android.graphics.drawable.Icon;

/* JADX INFO: loaded from: classes2.dex */
public final class Pin {
    private Pin() {
    }

    public static void once(Activity activity) {
        try {
            long j = activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0).lastUpdateTime;
            SharedPreferences sharedPreferences = activity.getSharedPreferences("pin", 0);
            if (sharedPreferences.getLong("at", 0L) != j) {
                Class<?> cls = Class.forName("android.content.pm.ShortcutManager");
                Object systemService = activity.getSystemService("shortcut");
                if (systemService != null) {
                    Class<?> cls2 = Class.forName("android.content.pm.ShortcutInfo$Builder");
                    Object objNewInstance = cls2.getConstructor(Context.class, String.class).newInstance(activity, "home");
                    Intent launchIntentForPackage = activity.getPackageManager().getLaunchIntentForPackage(activity.getPackageName());
                    launchIntentForPackage.setAction("android.intent.action.MAIN");
                    cls2.getMethod("setShortLabel", CharSequence.class).invoke(objNewInstance, activity.getApplicationInfo().loadLabel(activity.getPackageManager()));
                    cls2.getMethod("setIcon", Icon.class).invoke(objNewInstance, Icon.createWithResource(activity, activity.getApplicationInfo().icon));
                    cls2.getMethod("setIntent", Intent.class).invoke(objNewInstance, launchIntentForPackage);
                    cls.getMethod("requestPinShortcut", Class.forName("android.content.pm.ShortcutInfo"), IntentSender.class).invoke(systemService, cls2.getMethod("build", new Class[0]).invoke(objNewInstance, new Object[0]), null);
                    sharedPreferences.edit().putLong("at", j).commit();
                }
            }
        } catch (Exception e) {
        }
    }
}
