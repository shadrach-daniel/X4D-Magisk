package com.x4d.magisk;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class ModuleInstaller {
    public static final String DIR = "/data/adb/modules/x4d_watchdog";
    private static final String[] FILES = {"module.prop", "service.sh", "watchdog.sh", "uninstall.sh", "games.txt"};
    private static volatile int installedVer = -2;
    private static volatile long checkedAt = 0;

    private ModuleInstaller() {
    }

    private static int bundledVersion(Context context) {
        try {
            InputStream inputStreamOpen = context.getAssets().open("module/module.prop");
            byte[] bArr = new byte[2048];
            int i = inputStreamOpen.read(bArr);
            inputStreamOpen.close();
            for (String str : new String(bArr, 0, Math.max(i, 0), "UTF-8").split("\n")) {
                if (str.startsWith("versionCode=")) {
                    return Integer.parseInt(str.substring(12).trim());
                }
            }
            return 0;
        } catch (Throwable th) {
            return 0;
        }
    }

    public static String label(Context context) {
        if (ModuleLink.alive(context)) {
            return "Running";
        }
        if (!RootShell.ready()) {
            return "Root needed";
        }
        if (installedVer == -2) {
            return "Checking…";
        }
        if (installedVer == -1) {
            return "Not installed";
        }
        return installedVer < bundledVersion(context) ? "Update available" : "Installed";
    }

    public static boolean isInstalled() {
        return installedVer >= 0;
    }

    public static void refreshAsync(Context context, final Runnable runnable) {
        if (RootShell.ready() && System.currentTimeMillis() - checkedAt >= 8000) {
            checkedAt = System.currentTimeMillis();
            new Thread(new Runnable() { // from class: com.x4d.magisk.ModuleInstaller.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        String strTrim = RootShell.run("if [ -f /data/adb/modules/x4d_watchdog/module.prop ]; then grep -m1 '^versionCode=' /data/adb/modules/x4d_watchdog/module.prop || echo versionCode=0; else echo none; fi").trim();
                        if (strTrim.startsWith("versionCode=")) {
                            int unused = ModuleInstaller.installedVer = Integer.parseInt(strTrim.substring(12).trim());
                        } else {
                            int unused2 = ModuleInstaller.installedVer = -1;
                        }
                    } catch (Throwable th) {
                    }
                    if (runnable != null) {
                        new Handler(Looper.getMainLooper()).post(runnable);
                    }
                }
            }).start();
        }
    }

    private static File stage(Context context) throws Exception {
        File file = new File(context.getFilesDir(), "module");
        file.mkdirs();
        for (String str : FILES) {
            InputStream inputStreamOpen = context.getAssets().open("module/" + str);
            FileOutputStream fileOutputStream = new FileOutputStream(new File(file, str));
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
        }
        file.setReadable(true, false);
        file.setExecutable(true, false);
        for (File file2 : file.listFiles()) {
            file2.setReadable(true, false);
        }
        return file;
    }

    private static boolean ensureRoot() {
        if (RootShell.ready()) {
            return true;
        }
        return RootShell.probeBlocking();
    }

    public static String install(Context context) throws Exception {
        if (!ensureRoot()) {
            return "Root wasn't granted. Allow X4D Magisk in your root manager, then try again.";
        }
        String absolutePath = stage(context).getAbsolutePath();
        String strRun = RootShell.run("mkdir -p /data/adb/modules/x4d_watchdog\nfor f in module.prop service.sh watchdog.sh uninstall.sh; do cp -f " + absolutePath + "/$f " + DIR + "/$f; done\n[ -f " + DIR + "/games.txt ] || cp -f " + absolutePath + "/games.txt " + DIR + "/games.txt\nchmod 0755 " + DIR + "/service.sh " + DIR + "/watchdog.sh " + DIR + "/uninstall.sh\nchmod 0644 " + DIR + "/module.prop " + DIR + "/games.txt\necho debug.graphics.game_default_frame_rate.disabled=true > /data/adb/modules/x4d_watchdog/system.prop\nchmod 0644 /data/adb/modules/x4d_watchdog/system.prop\nchown -R 0:0 " + DIR + " 2>/dev/null\nrestorecon -R " + DIR + " 2>/dev/null\nrm -f " + DIR + "/disable " + DIR + "/remove\nOLD=$(cat /data/adb/x4d_state/pid 2>/dev/null); [ -n \"$OLD\" ] && kill $OLD 2>/dev/null\nnohup sh " + DIR + "/watchdog.sh >/dev/null 2>&1 &\nsleep 1\n[ -f " + DIR + "/module.prop ] && echo INSTALLED_OK\n");
        checkedAt = 0L;
        if (strRun.contains("INSTALLED_OK")) {
            installedVer = bundledVersion(context);
            ModuleLink.export(context);
            return "Boot module installed and running. It also starts on every boot.";
        }
        return "Install failed. Your root manager may be blocking /data/adb.";
    }

    public static String remove(Context context) throws Exception {
        if (!ensureRoot()) {
            return "Root wasn't granted. Allow X4D Magisk in your root manager, then try again.";
        }
        String strRun = RootShell.run("[ -f /data/adb/modules/x4d_watchdog/uninstall.sh ] && sh /data/adb/modules/x4d_watchdog/uninstall.sh\nrm -rf /data/adb/modules/x4d_watchdog /data/adb/x4d_state\n[ -d /data/adb/modules/x4d_watchdog ] || echo REMOVED_OK\n");
        checkedAt = 0L;
        if (strRun.contains("REMOVED_OK")) {
            installedVer = -1;
            return "Boot module removed. Everything was restored.";
        }
        return "Couldn't remove the module.";
    }
}
