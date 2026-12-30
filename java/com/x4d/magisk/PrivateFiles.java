package com.x4d.magisk;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;

/* JADX INFO: loaded from: classes10.dex */
public final class PrivateFiles {
    public static void saveProbe(Context context, String str) {
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = context.openFileOutput("x4d-probe.txt", 0);
            try {
                fileOutputStreamOpenFileOutput.write(str.getBytes("UTF-8"));
                fileOutputStreamOpenFileOutput.close();
                try {
                    File file = new File("/storage/emulated/0/Download/x4d-probe.txt");
                    if (file.exists() && !file.delete()) {
                        ShizukuHelper.exec("rm -f /sdcard/Download/x4d-probe.txt");
                    }
                } catch (Throwable th) {
                }
            } catch (Throwable th2) {
                fileOutputStreamOpenFileOutput.close();
                throw th2;
            }
        } catch (Throwable th3) {
        }
    }
}
