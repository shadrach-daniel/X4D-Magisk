package com.x4d.magisk;

import android.content.Context;
import android.content.Intent;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes5.dex */
public final class ShizukuHelper {
    public static final int NOT_RUNNING = 0;
    public static final int NO_PERMISSION = 1;
    public static final int READY = 2;

    private static int shizukuState() {
        try {
            if (Shizuku.pingBinder()) {
                return Shizuku.checkSelfPermission() == 0 ? 2 : 1;
            }
        } catch (Throwable th) {
        }
        return 0;
    }

    public static int state() {
        int iShizukuState = shizukuState();
        if (iShizukuState == 2 || RootShell.ready() || Adb.ready()) {
            return 2;
        }
        return iShizukuState;
    }

    public static boolean viaRoot() {
        return shizukuState() != 2 && RootShell.ready();
    }

    public static void requestPermission() {
        try {
            Shizuku.requestPermission(1001);
        } catch (Throwable th) {
        }
    }

    public static boolean openShizuku(Context context) {
        context.startActivity(new Intent(context, (Class<?>) AdbActivity.class).addFlags(268435456));
        return true;
    }

    public static String exec(String str) throws Exception {
        if (viaRoot()) {
            return RootShell.run(str);
        }
        if (shizukuState() != 2 && Adb.ready()) {
            return Adb.shell(str);
        }
        Method declaredMethod = Shizuku.class.getDeclaredMethod("newProcess", String[].class, String[].class, String.class);
        declaredMethod.setAccessible(true);
        Process process = (Process) declaredMethod.invoke(null, new String[]{"sh", "-c", str}, null, null);
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(process.getInputStream()));
        while (true) {
            String line = bufferedReader.readLine();
            if (line == null) {
                process.waitFor();
                return sb.toString();
            }
            sb.append(line).append('\n');
        }
    }

    public static int execCount(String str) throws Exception {
        int i = 0;
        for (String str2 : exec(str).split("\n")) {
            if (str2.length() > 0) {
                i++;
            }
        }
        return i;
    }
}
