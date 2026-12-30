package com.x4d.magisk;

import android.content.Context;
import android.os.SystemClock;
import java.io.InputStream;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class LocalShell {
    private static volatile int ok = 0;
    private static volatile long checkedAt = 0;

    private LocalShell() {
    }

    public static String exec(String str) throws Exception {
        Process processStart = new ProcessBuilder("sh", "-c", str).redirectErrorStream(true).start();
        InputStream inputStream = processStart.getInputStream();
        StringBuilder sb = new StringBuilder();
        byte[] bArr = new byte[8192];
        while (true) {
            int i = inputStream.read(bArr);
            if (i <= 0 || sb.length() >= 2000000) {
                break;
            }
            sb.append(new String(bArr, 0, i, "UTF-8"));
        }
        if (!processStart.waitFor(5L, TimeUnit.SECONDS)) {
            processStart.destroy();
        }
        return sb.toString();
    }

    public static boolean dumpGranted(Context context) {
        try {
            return context.checkSelfPermission("android.permission.DUMP") == 0;
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean canRead(Context context) {
        if (!dumpGranted(context)) {
            return false;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (ok != 0 && jElapsedRealtime - checkedAt < 60000) {
            return ok == 1;
        }
        try {
            String strTrim = exec("dumpsys SurfaceFlinger --list 2>&1 | head -5").trim();
            String lowerCase = strTrim.toLowerCase();
            ok = (strTrim.length() <= 0 || lowerCase.contains("denial") || lowerCase.contains("denied") || lowerCase.contains("can't find service") || lowerCase.contains("permission")) ? -1 : 1;
        } catch (Throwable th) {
            ok = -1;
        }
        checkedAt = jElapsedRealtime;
        return ok == 1;
    }

    public static void grantDump(Context context) {
        if (!dumpGranted(context) && ShizukuHelper.state() == 2) {
            try {
                ShizukuHelper.exec("pm grant " + context.getPackageName() + " android.permission.DUMP 2>/dev/null");
            } catch (Throwable th) {
            }
        }
    }
}
