package com.x4d.magisk.installer;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;

/* JADX INFO: loaded from: classes3.dex */
public final class Nudge {
    private static final String CHAN = "x4d_uninstall";

    private Nudge() {
    }

    public static void uninstallDialog(Context context, String str, String str2) {
        Intent intent = new Intent("android.intent.action.DELETE", Uri.parse("package:" + context.getPackageName()));
        intent.addFlags(268435456);
        try {
            context.startActivity(intent);
        } catch (Exception e) {
        }
        try {
            NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
            if (Build.VERSION.SDK_INT >= 26) {
                Class<?> cls = Class.forName("android.app.NotificationChannel");
                Object objNewInstance = cls.getConstructor(String.class, CharSequence.class, Integer.TYPE).newInstance(CHAN, "Finish uninstalling", 4);
                cls.getMethod("setShowBadge", Boolean.TYPE).invoke(objNewInstance, false);
                notificationManager.getClass().getMethod("createNotificationChannel", cls).invoke(notificationManager, objNewInstance);
            }
            PendingIntent activity = PendingIntent.getActivity(context, 0, intent, (Build.VERSION.SDK_INT >= 23 ? 67108864 : 0) | 134217728);
            Notification.Builder builder = new Notification.Builder(context);
            if (Build.VERSION.SDK_INT >= 26) {
                Notification.Builder.class.getMethod("setChannelId", String.class).invoke(builder, CHAN);
            }
            builder.setSmallIcon(context.getApplicationInfo().icon).setContentTitle(str).setContentText(str2).setContentIntent(activity).setAutoCancel(true).setPriority(2);
            notificationManager.notify(9411, builder.getNotification());
        } catch (Exception e2) {
        }
    }
}
