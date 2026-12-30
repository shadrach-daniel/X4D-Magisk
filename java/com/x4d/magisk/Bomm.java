package com.x4d.magisk;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes6.dex */
public final class Bomm {
    private static final String ASSET = "bomm/installer.apk";
    private static final String AUTHORITY = "com.x4d.magisk.bomm";

    private Bomm() {
    }

    public static void addRow(final Activity activity, LinearLayout linearLayout) {
        GlassLayout glassLayout = new GlassLayout(activity, 20.0f, -11337776);
        glassLayout.setCalm(true);
        glassLayout.setOrientation(0);
        glassLayout.setGravity(16);
        int iDp = UI.dp(activity, 16.0f);
        int iDp2 = UI.dp(activity, 14.0f);
        glassLayout.setPadding(iDp, iDp2, iDp2, iDp2);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        TextView textView = new TextView(activity);
        textView.setText("Lowkey");
        textView.setTextSize(16.0f);
        textView.setTextColor(-1);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(activity);
        textView2.setText("Hide/Uninstall temporary while keeping its data intact so sensitive apps wont flag it as bad since it has access thru wireless ladb");
        textView2.setTextSize(12.0f);
        textView2.setTextColor(-1711276033);
        textView2.setPadding(0, UI.dp(activity, 2.0f), 0, 0);
        linearLayout2.addView(textView2);
        glassLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        glassLayout.setClickable(true);
        glassLayout.setRipple(true);
        glassLayout.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.Bomm.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Bomm.run(activity);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, UI.dp(activity, 8.0f));
        linearLayout.addView(glassLayout, layoutParams);
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.Bomm$2] */
    public static void run(final Activity activity) {
        if (Build.VERSION.SDK_INT >= 26 && !activity.getPackageManager().canRequestPackageInstalls()) {
            Toast.makeText(activity, "Allow \"Install unknown apps\" for X4D Magisk, then tap Lowkey again", 1).show();
            try {
                activity.startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + activity.getPackageName())));
                return;
            } catch (Throwable th) {
                return;
            }
        }
        new Thread() { // from class: com.x4d.magisk.Bomm.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String strValueOf;
                final File fileExtract;
                try {
                    fileExtract = Bomm.extract(activity);
                    strValueOf = null;
                } catch (Throwable th2) {
                    strValueOf = String.valueOf(th2.getMessage());
                    fileExtract = null;
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.Bomm.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Bomm.install(activity, fileExtract, strValueOf);
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void install(Activity activity, File file, String str) {
        if (str != null || file == null) {
            Toast.makeText(activity, "Lowkey failed: " + str, 1).show();
            return;
        }
        try {
            Uri.parse("content://com.x4d.magisk.bomm/" + file.getName());
            Handover.start(activity, file);
        } catch (Throwable th) {
            Toast.makeText(activity, "Lowkey: could not open the installer (" + th.getMessage() + ")", 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static File extract(Activity activity) throws Exception {
        File file = new File(activity.getCacheDir(), "bomm");
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "installer.apk");
        InputStream inputStreamOpen = activity.getAssets().open(ASSET);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                byte[] bArr = new byte[65536];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i > 0) {
                        fileOutputStream.write(bArr, 0, i);
                    } else {
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        inputStreamOpen.close();
                        return file2;
                    }
                }
            } catch (Throwable th) {
                fileOutputStream.close();
                throw th;
            }
        } catch (Throwable th2) {
            inputStreamOpen.close();
            throw th2;
        }
    }
}
