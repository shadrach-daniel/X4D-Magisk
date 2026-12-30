package com.x4d.magisk;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

/* JADX INFO: loaded from: classes4.dex */
public final class QuickActions {
    public static final String[] KEYS = {"master", "manual", "ovl", "saver", "ram", "deep", "junk"};
    private static final String[] LABEL = {"Watchdog", "Boost", "Stats overlay", "Battery saver", "Clean RAM", "Deep clean", "Clean junk"};
    private static final String[] ICON = {"q_ic_shield", "q_ic_bolt", "q_ic_gauge", "q_ic_battery", "q_ic_chip", "q_ic_spark", "q_ic_trash"};
    private static final Object LOCK = new Object();
    private static volatile String busyKey = null;

    private QuickActions() {
    }

    private static int idx(String str) {
        for (int i = 0; i < KEYS.length; i++) {
            if (KEYS[i].equals(str)) {
                return i;
            }
        }
        return -1;
    }

    public static String label(String str) {
        int iIdx = idx(str);
        return iIdx < 0 ? str : LABEL[iIdx];
    }

    public static String icon(String str) {
        int iIdx = idx(str);
        return iIdx < 0 ? ICON[0] : ICON[iIdx];
    }

    public static boolean isToggle(String str) {
        int iIdx = idx(str);
        return iIdx >= 0 && iIdx <= 3;
    }

    public static boolean state(Context context, String str) {
        if ("master".equals(str)) {
            return Prefs.bool(context, "master", false);
        }
        if ("manual".equals(str)) {
            return Prefs.bool(context, "manual", false);
        }
        if ("ovl".equals(str)) {
            return Prefs.bool(context, "ovl", false);
        }
        if ("saver".equals(str)) {
            return Prefs.bool(context, "saver", false);
        }
        return false;
    }

    public static boolean busy(String str) {
        return str != null && str.equals(busyKey);
    }

    public static boolean anyBusy() {
        return busyKey != null;
    }

    public static String last(Context context, String str) {
        return Prefs.str(context, "q_last_" + str, "");
    }

    static void toast(final Context context, final String str) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.QuickActions.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Toast.makeText(context.getApplicationContext(), str, 1).show();
                } catch (Throwable th) {
                }
            }
        });
    }

    public static void runAsync(final Context context, final String str, final Runnable runnable) {
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        new Thread(new Runnable() { // from class: com.x4d.magisk.QuickActions.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    QuickActions.run(context, str);
                } finally {
                    if (runnable != null) {
                        runnable.run();
                    }
                }
            }
        }).start();
    }

    public static void run(Context context, String str) {
        String strExec;
        if (idx(str) >= 0) {
            synchronized (LOCK) {
                if (busyKey != null) {
                    toast(context, "Still working on " + label(busyKey) + "…");
                } else {
                    busyKey = str;
                    QuickWidgets.refreshAll(context);
                    try {
                        strExec = exec(context, str);
                    } catch (Throwable th) {
                        strExec = label(str) + ": " + (th.getMessage() != null ? th.getMessage() : "something went wrong.");
                    }
                    busyKey = null;
                    if (!isToggle(str)) {
                        Prefs.setStr(context, "q_last_" + str, strExec);
                    }
                    toast(context, strExec);
                    QuickWidgets.refreshAll(context);
                }
            }
        }
    }

    private static String exec(Context context, String str) throws Exception {
        long jCleanCaches;
        boolean z;
        if ("master".equals(str)) {
            z = Prefs.bool(context, "master", false) ? false : true;
            Prefs.setBool(context, "master", z);
            if (z) {
                GuardService.start(context);
                if (!Caps.usage(context) && ShizukuHelper.state() != 2) {
                    return "Watchdog on. Auto-detect needs Usage access or Shizuku: open X4D and tap Set up permissions.";
                }
                return "Watchdog on. Open a selected game and it boosts automatically.";
            }
            if (XiaomiPerf.keep(context, "ovl", false)) {
                GuardService.start(context);
            } else {
                GuardService.stop(context);
            }
            return "Watchdog off. Everything was restored.";
        }
        if ("manual".equals(str)) {
            z = Prefs.bool(context, "manual", false) ? false : true;
            Prefs.setBool(context, "manual", z);
            GuardService.start(context);
            return z ? "Manual boost on until you switch it off." : "Manual boost off.";
        }
        if ("ovl".equals(str)) {
            if (!(!Prefs.bool(context, "ovl", false))) {
                Prefs.setBool(context, "ovl", false);
                GuardService.start(context);
                return "Stats overlay off.";
            }
            boolean zOverlay = Caps.overlay(context);
            if (!zOverlay && ShizukuHelper.state() == 2) {
                try {
                    zOverlay = Caps.grantOverlay(context);
                } catch (Throwable th) {
                }
            }
            if (!zOverlay) {
                Prefs.setBool(context, "ovl", false);
                return "Allow \"Display over other apps\" for X4D first: open X4D, Stats overlay, switch it on once.";
            }
            Prefs.setBool(context, "ovl", true);
            GuardService.start(context);
            if (ShizukuHelper.state() == 2) {
                LocalShell.grantDump(context);
            }
            return "Stats overlay on.";
        }
        if ("saver".equals(str)) {
            boolean z2 = Prefs.bool(context, "saver", false) ? false : true;
            Prefs.setBool(context, "saver", z2);
            Prefs.setBool(context, "saverTouched", true);
            if (z2 && Saver.gamingBlocksSaver(context)) {
                return "Battery saver will turn on when the game ends.";
            }
            if (Saver.apply(context)) {
                return z2 ? "Battery saver on." : "Battery saver off.";
            }
            return "Couldn't change battery saver. Run Set up permissions in X4D first.";
        }
        if ("ram".equals(str)) {
            long jCleanRam = Cleaner.cleanRam(context);
            Boost.log("Clean RAM · freed " + UI.fmt(jCleanRam));
            return "RAM cleaned · freed " + UI.fmt(jCleanRam);
        }
        if ("deep".equals(str)) {
            Cleaner.Deep deepDeepClean = Cleaner.deepClean(context);
            StringBuilder sb = new StringBuilder("Deep clean done · RAM +" + UI.fmt(deepDeepClean.ram) + " · storage +" + UI.fmt(deepDeepClean.disk));
            if (!deepDeepClean.junk) {
                sb.append(". Allow All files access in X4D to also clean junk files.");
            }
            Boost.log("Deep clean · RAM +" + UI.fmt(deepDeepClean.ram) + " · storage +" + UI.fmt(deepDeepClean.disk));
            return sb.toString();
        }
        if ("junk".equals(str)) {
            if (!Cleaner.hasStorage(context) && (ShizukuHelper.state() != 2 || !Cleaner.grantStorage(context))) {
                return "Allow All files access for X4D first (open X4D, tap Clean junk files once).";
            }
            long jDeleteJunk = Cleaner.deleteJunk(Cleaner.scanJunk(), new boolean[]{true, true, true, true, false});
            boolean z3 = ShizukuHelper.state() == 2;
            if (!z3) {
                jCleanCaches = 0;
            } else {
                jCleanCaches = Cleaner.cleanCaches(context);
            }
            Boost.log("Junk clean · freed " + UI.fmt(jDeleteJunk + jCleanCaches));
            return "Junk cleaned · freed " + UI.fmt(jDeleteJunk) + (z3 ? " + " + UI.fmt(jCleanCaches) + " of app caches" : ". App caches need Shizuku or root.");
        }
        return "";
    }
}
