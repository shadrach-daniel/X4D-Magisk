package com.x4d.magisk;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.RemoteInput;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Icon;
import android.os.Bundle;

/* JADX INFO: loaded from: classes5.dex */
public class AdbReceiver extends BroadcastReceiver {
    static void notify(Context context, String str, boolean z) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        notificationManager.createNotificationChannel(new NotificationChannel("ladb", "LADB pairing", 4));
        Notification.Builder contentText = new Notification.Builder(context, "ladb").setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle("X4D LADB").setContentText(str);
        if (z) {
            contentText.addAction(new Notification.Action.Builder((Icon) null, "Enter pairing code", PendingIntent.getBroadcast(context, 7, new Intent(context, (Class<?>) AdbReceiver.class), 167772160)).addRemoteInput(new RemoteInput.Builder("code").setLabel("6-digit code").build()).build());
        }
        notificationManager.notify(77, contentText.build());
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [com.x4d.magisk.AdbReceiver$1] */
    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        Bundle resultsFromIntent = RemoteInput.getResultsFromIntent(intent);
        if (resultsFromIntent != null) {
            final String strValueOf = String.valueOf(resultsFromIntent.getCharSequence("code"));
            notify(context, "Pairing...", false);
            final BroadcastReceiver.PendingResult pendingResultGoAsync = goAsync();
            new Thread() { // from class: com.x4d.magisk.AdbReceiver.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    AdbReceiver.notify(context, Adb.last, !Adb.pair(strValueOf));
                    pendingResultGoAsync.finish();
                }
            }.start();
        }
    }
}
