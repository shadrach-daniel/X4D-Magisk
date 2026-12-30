package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.pm.ApplicationInfo;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import rikka.shizuku.Shizuku;
import rikka.shizuku.ShizukuApiConstants;

/* JADX INFO: loaded from: classes12.dex */
public class ShizukuAskActivity extends Activity {
    private boolean answered;
    private int code;
    private AlertDialog dialog;
    private int pid;
    private int tries;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private int uid;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.uid = getIntent().getIntExtra("uid", -1);
        this.pid = getIntent().getIntExtra("pid", -1);
        this.code = getIntent().getIntExtra("requestCode", -1);
        ApplicationInfo applicationInfo = (ApplicationInfo) getIntent().getParcelableExtra("applicationInfo");
        if (this.uid < 0 || this.pid < 0 || applicationInfo == null) {
            finish();
        } else {
            waitThenAsk(String.valueOf(applicationInfo.loadLabel(getPackageManager())), applicationInfo.packageName);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void waitThenAsk(final String str, final String str2) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (!Shizuku.pingBinder()) {
            int i = this.tries + 1;
            this.tries = i;
            if (i > 50) {
                Toast.makeText(this, "Shizuku server is not connected. Try again.", 1).show();
                finish();
                return;
            } else {
                this.ui.postDelayed(new Runnable() { // from class: com.x4d.magisk.ShizukuAskActivity.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ShizukuAskActivity.this.waitThenAsk(str, str2);
                    }
                }, 100L);
                return;
            }
        }
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setTitle("Allow " + str + "?").setMessage(str2 + "\n\nwants to run commands with ADB shell access through X4D.").setPositiveButton("Allow always", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ShizukuAskActivity.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                ShizukuAskActivity.this.reply(true, false);
            }
        }).setNeutralButton("Only this time", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ShizukuAskActivity.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                ShizukuAskActivity.this.reply(true, true);
            }
        }).setNegativeButton("Deny", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ShizukuAskActivity.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                ShizukuAskActivity.this.reply(false, false);
            }
        }).setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.x4d.magisk.ShizukuAskActivity.2
            @Override // android.content.DialogInterface.OnCancelListener
            public void onCancel(DialogInterface dialogInterface) {
                ShizukuAskActivity.this.reply(false, true);
            }
        }).create();
        this.dialog = alertDialogCreate;
        alertDialogCreate.setCanceledOnTouchOutside(false);
        this.dialog.show();
        this.dialog.getButton(-1).setFilterTouchesWhenObscured(true);
        this.dialog.getButton(-3).setFilterTouchesWhenObscured(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reply(boolean z, boolean z2) {
        if (this.answered) {
            return;
        }
        this.answered = true;
        try {
            Bundle bundle = new Bundle();
            bundle.putBoolean(ShizukuApiConstants.REQUEST_PERMISSION_REPLY_ALLOWED, z);
            bundle.putBoolean(ShizukuApiConstants.REQUEST_PERMISSION_REPLY_IS_ONETIME, z2);
            Shizuku.dispatchPermissionConfirmationResult(this.uid, this.pid, this.code, bundle);
        } catch (Throwable th) {
            Toast.makeText(this, "Could not send the answer: " + th.getMessage(), 1).show();
        }
        finish();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.ui.removeCallbacksAndMessages(null);
        AlertDialog alertDialog = this.dialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        super.onDestroy();
    }
}
