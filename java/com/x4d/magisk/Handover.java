package com.x4d.magisk;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Process;
import android.provider.Settings;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/* JADX INFO: loaded from: classes7.dex */
public final class Handover {
    private static final String INSTALLER = "com.x4d.magisk.installer";
    private static final int REQ_HANDOFF = 7102;
    private static final int REQ_INSTALL = 7101;

    private Handover() {
    }

    public static void start(Activity activity, File file) {
        Intent intent = new Intent("android.intent.action.INSTALL_PACKAGE");
        intent.setData(Uri.parse("content://com.x4d.magisk.bomm/" + file.getName()));
        intent.addFlags(1);
        intent.putExtra("android.intent.extra.RETURN_RESULT", true);
        activity.startActivityForResult(intent, REQ_INSTALL);
    }

    public static void onResult(Activity activity, int i, int i2) {
        if (i == REQ_INSTALL) {
            if (i2 != -1) {
                toast(activity, "Installer was not installed. Nothing removed.");
                return;
            } else {
                sendSelf(activity);
                return;
            }
        }
        if (i == REQ_HANDOFF) {
            if (i2 != -1) {
                toast(activity, "Installer did not save the backup. Nothing removed.");
            } else {
                removeSelf(activity);
            }
        }
    }

    private static void sendSelf(Activity activity) {
        try {
            if (activity.getPackageManager().checkSignatures(activity.getPackageName(), INSTALLER) != 0) {
                toast(activity, "Installer signature does not match. Nothing removed.");
                return;
            }
            File file = new File(activity.getCacheDir(), "bomm");
            file.mkdirs();
            File file2 = new File(file, "self.apk");
            FileInputStream fileInputStream = new FileInputStream(activity.getApplicationInfo().sourceDir);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    byte[] bArr = new byte[65536];
                    while (true) {
                        int i = fileInputStream.read(bArr);
                        if (i <= 0) {
                            fileOutputStream.close();
                            fileInputStream.close();
                            Intent intent = new Intent("com.x4d.magisk.installer.HANDOFF");
                            intent.setClassName(INSTALLER, "com.x4d.magisk.installer.MainActivity");
                            intent.setData(Uri.parse("content://com.x4d.magisk.bomm/self.apk"));
                            intent.addFlags(1);
                            activity.startActivityForResult(intent, REQ_HANDOFF);
                            return;
                        }
                        fileOutputStream.write(bArr, 0, i);
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                try {
                    fileInputStream.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        } catch (Exception e) {
            toast(activity, "Handover failed: " + e.getMessage() + ". Nothing removed.");
        }
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [com.x4d.magisk.Handover$1] */
    private static void removeSelf(final Activity activity) {
        final Context applicationContext = activity.getApplicationContext();
        toast(applicationContext, "Backup saved. Removing X4D Magisk, keeping its data.");
        new Thread() { // from class: com.x4d.magisk.Handover.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                try {
                    Perms.save(applicationContext);
                    DevAuto.manualOff = true;
                    RootShell.probeBlocking();
                    if (DevAuto.can(applicationContext)) {
                        Settings.Global.putLong(applicationContext.getContentResolver(), "adb_allowed_connection_time", 0L);
                    }
                    if (ShizukuHelper.state() != 2) {
                        try {
                            Adb.connect();
                        } catch (Exception e) {
                        }
                    }
                    if (ShizukuHelper.state() == 2) {
                        ShizukuHelper.exec("appops set com.x4d.magisk.installer REQUEST_INSTALL_PACKAGES allow; setsid nohup sh -c 'settings put global development_settings_enabled 0; settings put global adb_wifi_enabled 0; pm uninstall -k --user " + (Process.myUid() / 100000) + " " + applicationContext.getPackageName() + " && settings put global adb_enabled 0' >/dev/null 2>&1 &");
                        Thread.sleep(8000L);
                    }
                } catch (Exception e2) {
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.Handover.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            if (DevAuto.can(applicationContext)) {
                                ContentResolver contentResolver = applicationContext.getContentResolver();
                                Settings.Global.putInt(contentResolver, "development_settings_enabled", 0);
                                Settings.Global.putInt(contentResolver, "adb_wifi_enabled", 0);
                                Settings.Global.putInt(contentResolver, "adb_enabled", 0);
                            }
                        } catch (Exception e3) {
                        }
                        Handover.toast(applicationContext, "Tick \"Keep app data\" before you tap OK.");
                        Nudge.uninstallDialog(applicationContext, "Finish removing X4D Magisk", "Tap, then tick \"Keep app data\" and OK.");
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void toast(Context context, String str) {
        Toast.makeText(context, str, 1).show();
    }
}
