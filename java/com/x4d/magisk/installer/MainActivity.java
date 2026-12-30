package com.x4d.magisk.installer;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes2.dex */
public class MainActivity extends Activity {
    private static final String AUTHORITY = "com.x4d.magisk.installer.files";
    private static final String MAIN = "com.x4d.magisk";
    private static final int REQ_INSTALL = 7201;
    private TextView status;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String strInstall = CrashReporter.install(this);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setBackgroundColor(-16447985);
        linearLayout.setPadding(60, 60, 60, 60);
        TextView textView = new TextView(this);
        textView.setText("X4D Installer");
        textView.setTextColor(-1);
        textView.setTextSize(24.0f);
        textView.setGravity(17);
        linearLayout.addView(textView);
        this.status = new TextView(this);
        this.status.setText(strInstall != null ? "Crashed last time. Screenshot this:\n\n" + strInstall : "Holds a backup of X4D Magisk. Tap Install to restore or update it.");
        this.status.setTextColor(-838860801);
        this.status.setTextSize(14.0f);
        this.status.setGravity(17);
        this.status.setPadding(0, 24, 0, 48);
        linearLayout.addView(this.status);
        Button button = new Button(this);
        button.setText("Install X4D Magisk");
        button.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.installer.MainActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.startInstall();
            }
        });
        linearLayout.addView(button);
        setContentView(linearLayout);
        Pin.once(this);
        if ("com.x4d.magisk.installer.HANDOFF".equals(getIntent().getAction())) {
            receiveBackup();
        }
    }

    private void receiveBackup() {
        boolean z;
        try {
            Uri data = getIntent().getData();
            if (MAIN.equals(getCallingPackage()) && data != null && getPackageManager().checkSignatures(getPackageName(), MAIN) == 0) {
                File file = new File(getFilesDir(), "backup.tmp");
                copy(getContentResolver().openInputStream(data), file);
                PackageInfo packageArchiveInfo = getPackageManager().getPackageArchiveInfo(file.getPath(), 0);
                z = packageArchiveInfo != null && MAIN.equals(packageArchiveInfo.packageName) && file.renameTo(backup());
            } else {
                z = false;
            }
        } catch (Exception e) {
            this.status.setText("Could not save the backup: " + e.getMessage());
        }
        setResult(z ? -1 : 0);
        if (z) {
            finish();
        }
    }

    private boolean mayInstall() {
        try {
            return ((Boolean) PackageManager.class.getMethod("canRequestPackageInstalls", new Class[0]).invoke(getPackageManager(), new Object[0])).booleanValue();
        } catch (Exception e) {
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File backup() {
        return new File(getFilesDir(), "backup.apk");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.installer.MainActivity$2] */
    public void startInstall() {
        if (Build.VERSION.SDK_INT >= 26 && !mayInstall()) {
            Toast.makeText(this, "Allow \"Install unknown apps\" for X4D Installer, then tap Install again", 1).show();
            startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + getPackageName())));
        } else {
            new Thread() { // from class: com.x4d.magisk.installer.MainActivity.2
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    try {
                        File file = new File(MainActivity.this.getCacheDir(), "carry");
                        file.mkdirs();
                        final File file2 = new File(file, "main.apk");
                        file2.delete();
                        try {
                            MainActivity.copy(MainActivity.this.getAssets().open("main.apk"), file2);
                        } catch (FileNotFoundException e) {
                        }
                        if (MainActivity.this.backup().isFile() && (!file2.isFile() || MainActivity.this.versionOf(MainActivity.this.backup()) >= MainActivity.this.versionOf(file2))) {
                            MainActivity.copy(new FileInputStream(MainActivity.this.backup()), file2);
                        }
                        if (!file2.isFile()) {
                            throw new IOException("no backup yet. Run Lowkey in X4D Magisk first.");
                        }
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.installer.MainActivity.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                Intent intent = new Intent("android.intent.action.INSTALL_PACKAGE");
                                intent.setData(Uri.parse("content://com.x4d.magisk.installer.files/" + file2.getName()));
                                intent.addFlags(1);
                                intent.putExtra("android.intent.extra.RETURN_RESULT", true);
                                MainActivity.this.startActivityForResult(intent, MainActivity.REQ_INSTALL);
                            }
                        });
                    } catch (Exception e2) {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.installer.MainActivity.2.2
                            @Override // java.lang.Runnable
                            public void run() {
                                MainActivity.this.status.setText("Failed to prepare the installer: " + e2.getMessage());
                            }
                        });
                    }
                }
            }.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long versionOf(File file) {
        PackageInfo packageArchiveInfo = getPackageManager().getPackageArchiveInfo(file.getPath(), 0);
        if (packageArchiveInfo == null) {
            return -1L;
        }
        return packageArchiveInfo.versionCode;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:25:0x001c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static void copy(InputStream inputStream, File file) throws IOException {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[65536];
                while (true) {
                    int i = inputStream.read(bArr);
                    if (i <= 0) {
                        break;
                    } else {
                        fileOutputStream.write(bArr, 0, i);
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th) {
                            th.addSuppressed(th);
                        }
                    }
                    throw th;
                }
                fileOutputStream.close();
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Throwable th2) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Throwable th4) {
            if (inputStream != null) {
                inputStream.close();
            }
            throw th4;
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i == REQ_INSTALL) {
            if (i2 != -1) {
                this.status.setText("X4D Magisk was not installed. The backup is still here.");
            } else {
                removeSelf();
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.x4d.magisk.installer.MainActivity$3] */
    private void removeSelf() {
        new Thread() { // from class: com.x4d.magisk.installer.MainActivity.3
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                boolean z = true;
                try {
                    if (new ProcessBuilder("su", "-c", "pm uninstall -k --user " + (Process.myUid() / 100000) + " " + MainActivity.this.getPackageName()).start().waitFor() != 0) {
                        z = false;
                    }
                } catch (Exception e) {
                    z = false;
                }
                if (!z) {
                    MainActivity.this.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.installer.MainActivity.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            Nudge.uninstallDialog(MainActivity.this, "Finish installing X4D Magisk", "Tap, then tick \"Keep app data\" and OK.");
                        }
                    });
                }
            }
        }.start();
    }
}
