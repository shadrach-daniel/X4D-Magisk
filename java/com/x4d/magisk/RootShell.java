package com.x4d.magisk;

import java.io.BufferedReader;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes.dex */
public final class RootShell {
    private static volatile int state = 0;
    private static volatile long checkedAt = 0;
    private static volatile boolean probing = false;

    private RootShell() {
    }

    public static boolean ready() {
        return state == 1;
    }

    public static void probeAsync() {
        if (state != 1 && !probing) {
            if (state != -1 || System.currentTimeMillis() - checkedAt >= 120000) {
                probing = true;
                new Thread(new Runnable() { // from class: com.x4d.magisk.RootShell.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            int unused = RootShell.state = RootShell.run("id").contains("uid=0") ? 1 : -1;
                        } catch (Throwable th) {
                            int unused2 = RootShell.state = -1;
                        }
                        long unused3 = RootShell.checkedAt = System.currentTimeMillis();
                        boolean unused4 = RootShell.probing = false;
                    }
                }).start();
            }
        }
    }

    public static boolean probeBlocking() {
        try {
            state = run("id").contains("uid=0") ? 1 : -1;
        } catch (Throwable th) {
            state = -1;
        }
        checkedAt = System.currentTimeMillis();
        return state == 1;
    }

    public static String run(String str) throws Exception {
        Process processStart = new ProcessBuilder("su", "-c", str).redirectErrorStream(false).start();
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processStart.getInputStream()));
        while (true) {
            String line = bufferedReader.readLine();
            if (line != null) {
                sb.append(line).append('\n');
            } else {
                processStart.waitFor();
                return sb.toString();
            }
        }
    }
}
