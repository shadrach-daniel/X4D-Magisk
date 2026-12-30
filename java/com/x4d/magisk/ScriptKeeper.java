package com.x4d.magisk;

import android.content.Context;
import android.provider.Settings;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes3.dex */
public final class ScriptKeeper {
    static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final String FALLBACK_LOG = "/storage/emulated/0/Android/media/com.x4d.magisk";
    static final String PREFIX = "mf_on_";
    private static final String TMP = "/data/local/tmp/x4d_keeper";
    static volatile Context app;
    static volatile boolean pending;
    private static boolean phantomDone;
    private static boolean wroteKeeper;
    private static volatile Set<String> lastRunning = new HashSet();
    private static final Object LOCK = new Object();
    private static final Set<String> HIDDEN = new HashSet(Arrays.asList("customize.sh", "service.sh", "post-fs-data.sh", "uninstall.sh"));

    private ScriptKeeper() {
    }

    static boolean safeName(String str) {
        return str != null && str.length() > 3 && str.length() <= 80 && str.matches("[A-Za-z0-9._-]+") && !str.startsWith(".") && str.toLowerCase(Locale.US).endsWith(".sh");
    }

    static boolean visible(String str) {
        return safeName(str) && !HIDDEN.contains(str.toLowerCase(Locale.US));
    }

    static Set<String> enabled(Context context) {
        TreeSet treeSet = new TreeSet();
        for (Map.Entry<String, ?> entry : context.getSharedPreferences("x4d", 0).getAll().entrySet()) {
            String key = entry.getKey();
            if (key.startsWith(PREFIX) && Boolean.TRUE.equals(entry.getValue())) {
                String strSubstring = key.substring(PREFIX.length());
                if (visible(strSubstring)) {
                    treeSet.add(strSubstring);
                }
            }
        }
        return treeSet;
    }

    public static void onPref(Context context, String str) {
        if (str != null) {
            try {
                if (str.startsWith(PREFIX)) {
                    remember(context);
                    if (!enabled(app).isEmpty()) {
                        ScriptGuard.ensure(app);
                    }
                }
            } catch (Throwable th) {
            }
        }
    }

    public static void resume(Context context) {
        try {
            remember(context);
            if (!enabled(app).isEmpty() && !ScriptGuard.alive) {
                ScriptGuard.ensure(app);
            }
        } catch (Throwable th) {
        }
    }

    private static void remember(Context context) {
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        app = context;
    }

    static boolean shellReady() {
        int iState = ShizukuHelper.state();
        if (iState != 2) {
            try {
                RootShell.probeAsync();
            } catch (Throwable th) {
            }
        }
        return iState == 2;
    }

    static String q(String str) {
        return "'" + str.replace("'", "'\\''") + "'";
    }

    private static String bootId() {
        try {
            FileInputStream fileInputStream = new FileInputStream("/proc/sys/kernel/random/boot_id");
            try {
                byte[] bArr = new byte[64];
                int i = fileInputStream.read(bArr);
                String strTrim = i > 0 ? new String(bArr, 0, i, "UTF-8").trim() : "";
                if (strTrim.matches("[0-9a-fA-F-]+")) {
                    fileInputStream.close();
                    return strTrim;
                }
                fileInputStream.close();
                return "boot";
            } catch (Throwable th) {
                fileInputStream.close();
                throw th;
            }
        } catch (Throwable th2) {
        }
    }

    private static File mediaDir(Context context) {
        File file = null;
        try {
            File[] externalMediaDirs = context.getExternalMediaDirs();
            if (externalMediaDirs != null && externalMediaDirs.length > 0) {
                file = externalMediaDirs[0];
            }
        } catch (Throwable th) {
        }
        if (file == null) {
            file = new File(FALLBACK_LOG);
        }
        file.mkdirs();
        return file;
    }

    private static String logFile(Context context) {
        return new File(mediaDir(context), "keeper.log").getPath();
    }

    private static File keeperSrc(Context context) throws IOException {
        File file = new File(mediaDir(context), "keeper.sh");
        if (!wroteKeeper || !file.isFile()) {
            InputStream inputStreamOpen = context.getAssets().open("keeper.sh");
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[4096];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i <= 0) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                fileOutputStream.close();
                inputStreamOpen.close();
                file.setReadable(true, false);
                wroteKeeper = true;
            } catch (Throwable th) {
                fileOutputStream.close();
                inputStreamOpen.close();
                throw th;
            }
        }
        return file;
    }

    private static String prelude(Context context) throws IOException {
        String str = ShizukuHelper.viaRoot() ? "r" : "s";
        return "T=" + q(TMP) + "; K=\"$T/keeper-" + str + ".sh\"; S=\"$T/" + str + "-" + bootId() + "\"; D=" + q(DIR) + "; mkdir -p \"$S\" 2>/dev/null; chmod 777 \"$T\" \"$S\" 2>/dev/null; cp -f " + q(keeperSrc(context).getPath()) + " \"$K\" 2>/dev/null; chmod 755 \"$K\" 2>/dev/null; for o in \"$T\"/" + str + "-*; do [ -d \"$o\" ] && [ \"$o\" != \"$S\" ] && rm -rf \"$o\"; done; SS=; command -v setsid >/dev/null 2>&1 && SS=setsid; ";
    }

    private static String launchIfDown(String str, String str2, boolean z) {
        return "n=" + q(str) + "; P=\"$D/$n\"; if " + (z ? "" : "[ ! -f \"$S/" + str + ".off\" ] && [ ! -f \"$S/" + str + ".done\" ] && ") + "[ -f \"$P\" ] && ! pgrep -f \"[/]${P#/}\" >/dev/null 2>&1; then (nohup $SS sh \"$K\" \"$P\" \"$n\" \"$S\" " + q(str2) + " >/dev/null 2>&1 </dev/null &); fi; ";
    }

    private static String running(String str) {
        return "n=" + q(str) + "; P=\"$D/$n\"; pgrep -f \"[/]${P#/}\" >/dev/null 2>&1";
    }

    static String start(String str, String str2) throws Exception {
        String str3;
        Context context = app;
        if (context == null) {
            throw new Exception("Not ready yet. Open X4D and try again.");
        }
        if (!safeName(str2)) {
            throw new Exception("Bad script name.");
        }
        if (!shellReady()) {
            if (ShizukuHelper.state() == 1) {
                ShizukuHelper.requestPermission();
            }
            throw new Exception("Start Shizuku (or use root) first. Scripts need shell access to run properly.");
        }
        synchronized (LOCK) {
            str3 = ShizukuHelper.exec(new StringBuilder().append(prelude(context)).append("rm -f \"$S/").append(str2).append(".off\" \"$S/").append(str2).append(".done\"; ").append(launchIfDown(str2, logFile(context), true)).append("sleep 2; if ").append(running(str2)).append("; then echo UP; else echo DOWN; fi").toString()).contains("UP") ? str2 + " is running and will be restarted if it stops." : str2 + " ran and finished.";
            relaxPhantomKiller(context);
        }
        ScriptGuard.ensure(context);
        return str3;
    }

    static String stop(String str, String str2) throws Exception {
        Context context = app;
        if (context == null || !safeName(str2)) {
            throw new Exception("Not ready yet. Open X4D and try again.");
        }
        if (!shellReady()) {
            throw new Exception("Start Shizuku (or use root) to stop " + str2 + ". It may still be running.");
        }
        synchronized (LOCK) {
            ShizukuHelper.exec(prelude(context) + "n=" + q(str2) + "; touch \"$S/$n.off\"; rm -f \"$S/$n.done\"; P=\"$D/$n\"; pkill -f \"[/]${P#/}\" >/dev/null 2>&1; sleep 1; pgrep -f \"[/]${P#/}\" >/dev/null 2>&1 && pkill -9 -f \"[/]${P#/}\" >/dev/null 2>&1; echo ok");
            HashSet hashSet = new HashSet(lastRunning);
            hashSet.remove(new File(DIR, str2).getPath());
            lastRunning = hashSet;
        }
        return str2 + " stopped.";
    }

    static int sweep(Context context) throws IOException {
        boolean z;
        Set<String> setEnabled = enabled(context);
        if (setEnabled.isEmpty()) {
            pending = false;
            return 0;
        }
        synchronized (LOCK) {
            try {
                StringBuilder sb = new StringBuilder();
                String strLogFile = logFile(context);
                boolean z2 = false;
                for (String str : setEnabled) {
                    if (new File(DIR, str).isFile()) {
                        sb.append(launchIfDown(str, strLogFile, false));
                        z = z2;
                    } else {
                        z = true;
                    }
                    z2 = z;
                }
                if (sb.length() == 0) {
                    pending = z2;
                    return setEnabled.size();
                }
                if (!shellReady()) {
                    pending = true;
                    return setEnabled.size();
                }
                try {
                    ShizukuHelper.exec(prelude(context) + sb.toString() + "echo ok");
                    pending = z2;
                    relaxPhantomKiller(context);
                } catch (Throwable th) {
                    pending = true;
                }
                return setEnabled.size();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    static void sweepAsync(final Context context) {
        new Thread(new Runnable() { // from class: com.x4d.magisk.ScriptKeeper.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ScriptKeeper.sweep(context);
                } catch (Throwable th) {
                }
            }
        }).start();
    }

    static Set<String> runningSet() {
        if (app == null || !shellReady()) {
            return lastRunning;
        }
        try {
            String strExec = ShizukuHelper.exec("D=" + q(DIR) + "; for f in \"$D\"/*.sh; do [ -f \"$f\" ] || continue; if pgrep -f \"[/]${f#/}\" >/dev/null 2>&1; then echo \"$f\"; fi; done");
            HashSet hashSet = new HashSet();
            String[] strArrSplit = strExec.split("\n");
            for (String str : strArrSplit) {
                String strTrim = str.trim();
                if (strTrim.length() > 0) {
                    hashSet.add(strTrim);
                }
            }
            lastRunning = hashSet;
            return hashSet;
        } catch (Throwable th) {
            return lastRunning;
        }
    }

    static void relaxPhantomKiller(Context context) {
        if (!phantomDone) {
            try {
                if (context.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0) {
                    Settings.Global.putString(context.getContentResolver(), "settings_enable_monitor_phantom_procs", "false");
                }
            } catch (Throwable th) {
            }
            try {
                if (ShizukuHelper.state() == 2) {
                    ShizukuHelper.exec("settings put global settings_enable_monitor_phantom_procs false >/dev/null 2>&1; device_config set_sync_disabled_for_tests persistent >/dev/null 2>&1; device_config put activity_manager max_phantom_processes 2147483647 >/dev/null 2>&1; echo ok");
                    phantomDone = true;
                }
            } catch (Throwable th2) {
            }
        }
    }
}
