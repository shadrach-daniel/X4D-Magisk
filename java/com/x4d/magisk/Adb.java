package com.x4d.magisk;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.provider.Settings;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.NetworkInterface;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes5.dex */
public final class Adb {
    private static final String LOCAL = "localhost:5555";
    private static volatile long checkedAt;
    public static volatile String last = "";
    private static volatile boolean ok;
    private static volatile boolean probing;

    public static Context ctx() {
        try {
            return (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication", new Class[0]).invoke(null, new Object[0]);
        } catch (Throwable th) {
            return null;
        }
    }

    static SharedPreferences sp(Context context) {
        return context.getSharedPreferences("ladb", 0);
    }

    static String run(final int i, String... strArr) throws Exception {
        Context contextCtx = ctx();
        String[] strArr2 = new String[strArr.length + 1];
        strArr2[0] = contextCtx.getApplicationInfo().nativeLibraryDir + "/libadb.so";
        System.arraycopy(strArr, 0, strArr2, 1, strArr.length);
        ProcessBuilder processBuilderRedirectErrorStream = new ProcessBuilder(strArr2).redirectErrorStream(true);
        processBuilderRedirectErrorStream.directory(contextCtx.getFilesDir());
        processBuilderRedirectErrorStream.environment().put("HOME", contextCtx.getFilesDir().getPath());
        processBuilderRedirectErrorStream.environment().put("LOGNAME", "X4D");
        processBuilderRedirectErrorStream.environment().put("HOSTNAME", "Magisk");
        processBuilderRedirectErrorStream.environment().put("TMPDIR", contextCtx.getCacheDir().getPath());
        final Process processStart = processBuilderRedirectErrorStream.start();
        Thread thread = new Thread() { // from class: com.x4d.magisk.Adb.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                try {
                    sleep(((long) i) * 1000);
                    processStart.destroy();
                } catch (InterruptedException e) {
                }
            }
        };
        thread.start();
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processStart.getInputStream()));
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null || sb.length() >= 2000000) {
                    break;
                }
                sb.append(line).append('\n');
            } catch (Throwable th) {
                thread.interrupt();
                throw th;
            }
        }
        processStart.waitFor();
        thread.interrupt();
        String string = sb.toString();
        PersistAdb.cmd(strArr, string);
        return string;
    }

    static int findPort(String str) {
        final NsdManager nsdManager = (NsdManager) ctx().getSystemService("servicediscovery");
        final CountDownLatch countDownLatch = new CountDownLatch(1);
        final int[] iArr = {0};
        NsdManager.DiscoveryListener discoveryListener = new NsdManager.DiscoveryListener() { // from class: com.x4d.magisk.Adb.2
            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onServiceFound(NsdServiceInfo nsdServiceInfo) {
                nsdManager.resolveService(nsdServiceInfo, new NsdManager.ResolveListener() { // from class: com.x4d.magisk.Adb.2.1
                    @Override // android.net.nsd.NsdManager.ResolveListener
                    public void onServiceResolved(NsdServiceInfo nsdServiceInfo2) {
                        if (Adb.local(nsdServiceInfo2)) {
                            iArr[0] = nsdServiceInfo2.getPort();
                            countDownLatch.countDown();
                        }
                    }

                    @Override // android.net.nsd.NsdManager.ResolveListener
                    public void onResolveFailed(NsdServiceInfo nsdServiceInfo2, int i) {
                    }
                });
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onDiscoveryStarted(String str2) {
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onDiscoveryStopped(String str2) {
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onServiceLost(NsdServiceInfo nsdServiceInfo) {
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onStartDiscoveryFailed(String str2, int i) {
                countDownLatch.countDown();
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onStopDiscoveryFailed(String str2, int i) {
            }
        };
        try {
            nsdManager.discoverServices(str, 1, discoveryListener);
            countDownLatch.await(6L, TimeUnit.SECONDS);
            nsdManager.stopServiceDiscovery(discoveryListener);
        } catch (Throwable th) {
        }
        return iArr[0];
    }

    static boolean local(NsdServiceInfo nsdServiceInfo) {
        try {
            return NetworkInterface.getByInetAddress(nsdServiceInfo.getHost()) != null;
        } catch (Throwable th) {
            return false;
        }
    }

    public static synchronized boolean pair(String str) {
        ConnCard.allowLadb();
        boolean zConnect = false;
        synchronized (Adb.class) {
            synchronized (Adb.class) {
                try {
                    int iFindPort = findPort("_adb-tls-pairing._tcp");
                    if (iFindPort == 0) {
                        last = "Pairing popup not found. Keep it open and try again.";
                    } else {
                        String strRun = run(20, "pair", "localhost:" + iFindPort, str.trim());
                        if (strRun.contains("Successfully paired")) {
                            sp(ctx()).edit().putBoolean("paired", true).commit();
                            zConnect = connect();
                        } else {
                            last = "Pairing failed: " + strRun.trim();
                        }
                    }
                } catch (Throwable th) {
                    last = "Error: " + th.getMessage();
                }
            }
            return zConnect;
        }
        return zConnect;
    }

    private static boolean tcpUp() {
        run(8, "connect", LOCAL);
        if (run(8, "-s", LOCAL, "shell", "id").contains("uid=2000")) {
            ok = true;
            sp(ctx()).edit().putString("serial", LOCAL).commit();
            ConnCard.markPaired();
            last = "Connected over local ADB. No Wi-Fi needed.";
            startShizuku(LOCAL);
            return true;
        }
        return false;
    }

    private static void enableTcp(String str) {
        try {
            run(15, "-s", str, "tcpip", "5555");
            Thread.sleep(5000L);
            if (!tcpUp()) {
                run(15, "connect", str);
            }
        } catch (Throwable th) {
        }
    }

    public static synchronized boolean connect() {
        X4dShz.grant(ctx());
        X4dBridge.keepUsbDebugging();
        boolean z = true;
        synchronized (Adb.class) {
            synchronized (Adb.class) {
                try {
                    try {
                        Context contextCtx = ctx();
                        if (tcpUp()) {
                            checkedAt = System.currentTimeMillis();
                        } else {
                            if (contextCtx.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0 && Settings.Global.getInt(contextCtx.getContentResolver(), "adb_wifi_enabled", 0) == 0) {
                                Settings.Global.putInt(contextCtx.getContentResolver(), "adb_wifi_enabled", 1);
                                Thread.sleep(1500L);
                            }
                            int iFindPort = findPort("_adb-tls-connect._tcp");
                            if (iFindPort == 0) {
                                ok = false;
                                last = "Turn on Wireless debugging (Wi-Fi needed).";
                                z = false;
                            } else {
                                String str = "localhost:" + iFindPort;
                                run(15, "connect", str);
                                ok = run(10, "-s", str, "shell", "id").contains("uid=2000");
                                if (ok) {
                                    sp(contextCtx).edit().putString("serial", str).commit();
                                }
                                last = ok ? "Connected. LADB is ready." : "Not connected. Pair again.";
                                if (ok) {
                                    startShizuku(str);
                                    enableTcp(str);
                                }
                                z = ok;
                            }
                            checkedAt = System.currentTimeMillis();
                        }
                    } catch (Throwable th) {
                        ok = false;
                        last = "Error: " + th.getMessage();
                        checkedAt = System.currentTimeMillis();
                        z = false;
                    }
                } catch (Throwable th2) {
                    checkedAt = System.currentTimeMillis();
                    throw th2;
                }
            }
            return z;
        }
        return z;
    }

    private static void startShizuku(String str) {
        if (ConnCard.shizukuOff()) {
            return;
        }
        try {
            last += (run(30, "-s", str, "shell", "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )").contains("X4DRUN") ? "\nShizuku is running." : "\nShizuku not started.");
        } catch (Throwable th) {
            last += "\nCould not start Shizuku.";
        }
    }

    /* JADX WARN: Type inference failed for: r0v8, types: [com.x4d.magisk.Adb$3] */
    public static boolean ready() {
        Context contextCtx = ctx();
        if (contextCtx == null || !sp(contextCtx).getBoolean("paired", false)) {
            return false;
        }
        if (!ConnCard.ladbOff() && !probing && System.currentTimeMillis() - checkedAt > 30000) {
            probing = true;
            new Thread() { // from class: com.x4d.magisk.Adb.3
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    Adb.connect();
                    boolean unused = Adb.probing = false;
                }
            }.start();
        }
        return ok;
    }

    public static String shell(String str) throws Exception {
        String strRun = run(180, "-s", sp(ctx()).getString("serial", ""), "shell", str);
        if (strRun.startsWith("error:") || strRun.startsWith("adb:")) {
            ok = false;
            if (connect()) {
                return run(180, "-s", sp(ctx()).getString("serial", ""), "shell", str);
            }
            throw new IOException(last);
        }
        return strRun;
    }
}
