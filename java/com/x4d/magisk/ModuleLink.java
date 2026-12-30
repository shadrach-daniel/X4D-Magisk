package com.x4d.magisk;

import android.content.Context;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class ModuleLink {
    private static String last = "";
    private static int cachedMax = -1;
    private static long lastBeat = 0;

    private ModuleLink() {
    }

    public static boolean watches(String str) {
        return "master".equals(str) || "perf".equals(str) || "thermal".equals(str) || "refresh".equals(str) || "games".equals(str);
    }

    private static File dir(Context context) {
        try {
            File[] externalMediaDirs = context.getApplicationContext().getExternalMediaDirs();
            if (externalMediaDirs != null && externalMediaDirs.length > 0 && externalMediaDirs[0] != null) {
                externalMediaDirs[0].mkdirs();
                return externalMediaDirs[0];
            }
        } catch (Throwable th) {
        }
        return null;
    }

    private static void write(File file, String str) throws Exception {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        fileOutputStream.write(str.getBytes("UTF-8"));
        fileOutputStream.close();
    }

    public static synchronized void export(Context context) {
        synchronized (ModuleLink.class) {
            synchronized (ModuleLink.class) {
                try {
                    File fileDir = dir(context);
                    if (fileDir != null) {
                        if (cachedMax < 0) {
                            cachedMax = Boost.maxHz(context);
                        }
                        StringBuilder sb = new StringBuilder();
                        sb.append("enabled=").append(Prefs.bool(context, "master", false) ? 1 : 0).append('\n');
                        sb.append("perf=").append(Prefs.bool(context, "perf", true) ? 1 : 0).append('\n');
                        sb.append("thermal=").append(Prefs.num(context, "thermal", 1)).append('\n');
                        sb.append("refresh=").append(Prefs.num(context, "refresh", 0)).append('\n');
                        sb.append("maxhz=").append(Math.max(0, cachedMax)).append('\n');
                        StringBuilder sb2 = new StringBuilder();
                        for (String str : Prefs.games(context)) {
                            if (str.matches("[A-Za-z0-9._]+")) {
                                sb2.append(str).append('\n');
                            }
                        }
                        String str2 = sb.toString() + "--\n" + sb2.toString();
                        if (!str2.equals(last)) {
                            write(new File(fileDir, "x4d.conf"), sb.toString());
                            write(new File(fileDir, "games.txt"), sb2.toString());
                            last = str2;
                        }
                    }
                } catch (Throwable th) {
                }
            }
        }
    }

    public static void beat(Context context) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - lastBeat >= 5000) {
            lastBeat = jCurrentTimeMillis;
            try {
                File fileDir = dir(context);
                if (fileDir != null) {
                    write(new File(fileDir, "app.alive"), String.valueOf(jCurrentTimeMillis / 1000));
                }
            } catch (Throwable th) {
            }
        }
    }

    public static boolean moduleBoosting(Context context) {
        try {
            File fileDir = dir(context);
            return fileDir != null && alive(context) && new File(fileDir, "module.active").exists();
        } catch (Throwable th) {
            return false;
        }
    }

    public static boolean alive(Context context) {
        try {
            File fileDir = dir(context);
            if (fileDir == null) {
                return false;
            }
            File file = new File(fileDir, "module.alive");
            if (!file.exists()) {
                return false;
            }
            byte[] bArr = new byte[32];
            FileInputStream fileInputStream = new FileInputStream(file);
            int i = fileInputStream.read(bArr);
            fileInputStream.close();
            return i > 0 && Math.abs((System.currentTimeMillis() / 1000) - Long.parseLong(new String(bArr, 0, i, "UTF-8").trim())) < 40;
        } catch (Throwable th) {
            return false;
        }
    }
}
