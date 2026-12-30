package com.x4d.magisk;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public class BootReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        PersistAdb.onBoot(context);
        DevAuto.onBoot(context);
        X4dShz.onBoot(context);
        ScriptRunner.resumeEnabled(context);
        try {
            if ((XiaomiPerf.on(context, "master", false) || Prefs.bool(context, "ovl", false)) && Prefs.bool(context, "boot", true)) {
                RootShell.probeAsync();
                GuardService.start(context);
            }
        } catch (Throwable th) {
        }
    }
}
