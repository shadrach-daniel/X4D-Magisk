package com.x4d.magisk;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes4.dex */
public class QuickReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        final String stringExtra = intent != null ? intent.getStringExtra("k") : null;
        final BroadcastReceiver.PendingResult pendingResultGoAsync = goAsync();
        new Thread(new Runnable() { // from class: com.x4d.magisk.QuickReceiver.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (stringExtra != null && !"refresh".equals(stringExtra)) {
                        QuickActions.run(context.getApplicationContext(), stringExtra);
                    }
                } catch (Throwable th) {
                } finally {
                    try {
                        QuickWidgets.refreshAll(context.getApplicationContext());
                    } catch (Throwable th2) {
                    }
                    pendingResultGoAsync.finish();
                }
            }
        }).start();
    }
}
