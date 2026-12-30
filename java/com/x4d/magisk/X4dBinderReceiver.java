package com.x4d.magisk;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes12.dex */
public class X4dBinderReceiver extends BroadcastReceiver {
    /* JADX WARN: Type inference failed for: r1v1, types: [com.x4d.magisk.X4dBinderReceiver$1] */
    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        if ("rikka.shizuku.intent.action.REQUEST_BINDER".equals(intent.getAction())) {
            Bundle bundleExtra = intent.getBundleExtra("data");
            final IBinder binder = bundleExtra == null ? null : bundleExtra.getBinder("binder");
            if (binder == null) {
                return;
            }
            final BroadcastReceiver.PendingResult pendingResultGoAsync = goAsync();
            new Thread(this) { // from class: com.x4d.magisk.X4dBinderReceiver.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    Parcel parcelObtain = Parcel.obtain();
                    for (int i = 0; i < 30; i++) {
                        try {
                            if (Shizuku.pingBinder()) {
                                break;
                            }
                            Thread.sleep(100L);
                        } catch (Throwable unused) {
                        }
                    }
                    parcelObtain.writeStrongBinder(Shizuku.getBinder());
                    parcelObtain.writeString(context.getApplicationInfo().sourceDir);
                    binder.transact(1, parcelObtain, null, 1);
                    parcelObtain.recycle();
                    pendingResultGoAsync.finish();
                }
            }.start();
        }
    }
}
