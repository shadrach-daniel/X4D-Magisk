package com.x4d.magisk;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class XiaomiPerf {
    private static final String KEY = "POWER_PERFORMANCE_MODE_OPEN";
    private static final String OLDKEY = "power_mode_performance";
    private static final String SAVE = "POWER_SAVE_MODE_OPEN";
    private static final String[] BLOCKERS = {"com.xiaomi.joyose", "com.miui.powerkeeper"};
    private static final Map<String, String> NAMES = new HashMap();
    private static volatile String status = "";
    private static int resets = 0;
    private static boolean escalated = false;
    private static long lastTick = 0;

    private XiaomiPerf() {
    }

    public static boolean on(Context context, String str, boolean z) {
        return Prefs.bool(context, "master", z) || Prefs.bool(context, "manual", false);
    }

    public static boolean keep(Context context, String str, boolean z) {
        return Prefs.bool(context, "ovl", z) || Prefs.bool(context, "manual", false);
    }

    private static SharedPreferences sp(Context context) {
        return context.getApplicationContext().getSharedPreferences("x4d_xperf2", 0);
    }

    private static boolean xiaomi() {
        String lowerCase = (Build.MANUFACTURER + " " + Build.BRAND).toLowerCase();
        return lowerCase.contains("xiaomi") || lowerCase.contains("redmi") || lowerCase.contains("poco");
    }

    private static String run(String str) {
        try {
            return ShizukuHelper.exec(str);
        } catch (Throwable th) {
            return "";
        }
    }

    private static String read() {
        return run("settings get system POWER_PERFORMANCE_MODE_OPEN 2>/dev/null").trim();
    }

    private static String readSave() {
        return run("settings get system POWER_SAVE_MODE_OPEN 2>/dev/null").trim();
    }

    public static void begin(Context context, String str, String str2) {
        try {
            resets = 0;
            escalated = false;
            lastTick = 0L;
            logSelected(context, str);
            if (ShizukuHelper.state() != 2) {
                status = "needs Shizuku";
                return;
            }
            SharedPreferences sharedPreferencesSp = sp(context);
            if (!sharedPreferencesSp.getBoolean("pending", false)) {
                sharedPreferencesSp.edit().putBoolean("pending", true).putString("old", read()).putString("oldsave", readSave()).putString("dis", "").commit();
            }
            run("{ settings put system POWER_PERFORMANCE_MODE_OPEN 1; " + ("1".equals(readSave()) ? "settings put system POWER_SAVE_MODE_OPEN 0; " : "") + "cmd power set-fixed-performance-mode-enabled true; } 2>&1");
            String str3 = read();
            if ("1".equals(str3)) {
                status = "ON ✓";
                Boost.log("Performance mode on · confirmed" + (xiaomi() ? " (Xiaomi)" : ""));
            } else {
                status = "not confirmed";
                Boost.log("Performance mode set, but system reports '" + str3 + "'");
            }
        } catch (Throwable th) {
            status = "failed";
        }
    }

    public static void tick(Context context) {
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - lastTick >= 6000 && Boost.activePkg != null && ShizukuHelper.state() == 2) {
                lastTick = jCurrentTimeMillis;
                if ("1".equals(read())) {
                    status = "ON ✓";
                    return;
                }
                resets++;
                run("settings put system POWER_PERFORMANCE_MODE_OPEN 1 2>&1");
                boolean zEquals = "1".equals(read());
                status = zEquals ? "ON ✓ (re-applied " + resets + "x)" : "keeps resetting";
                Boost.log("System reset performance mode · " + (zEquals ? "turned back on" : "could not turn back on") + " (" + resets + ")");
                if (resets >= 3 && !escalated && xiaomi()) {
                    escalated = true;
                    StringBuilder sb = new StringBuilder();
                    StringBuilder sb2 = new StringBuilder();
                    for (String str : BLOCKERS) {
                        sb.append("pm disable-user --user 0 ").append(str).append(" 2>&1; ");
                        sb2.append(str).append(' ');
                    }
                    sp(context).edit().putString("dis", sb2.toString().trim()).commit();
                    run("{ " + ((Object) sb) + " } 2>&1");
                    run("settings put system POWER_PERFORMANCE_MODE_OPEN 1 2>&1");
                    Boost.log("Xiaomi kept resetting it · paused Joyose + PowerKeeper until the boost ends");
                }
            }
        } catch (Throwable th) {
        }
    }

    public static void revert(Context context) {
        try {
            SharedPreferences sharedPreferences = context.getApplicationContext().getSharedPreferences("x4d_xperf", 0);
            if (sharedPreferences.getBoolean("pending", false) && ShizukuHelper.state() == 2) {
                String string = sharedPreferences.getString("old", "");
                StringBuilder sb = new StringBuilder("{ ");
                sb.append(string.matches("[0-9]+") ? "settings put global power_mode_performance " + string + "; " : "settings delete global power_mode_performance; ");
                for (String str : sharedPreferences.getString("dis", "").split(" ")) {
                    if (str.matches("[A-Za-z0-9._]+")) {
                        sb.append("pm enable --user 0 ").append(str).append("; ");
                    }
                }
                sb.append("} 2>&1");
                run(sb.toString());
                sharedPreferences.edit().clear().commit();
            }
            SharedPreferences sharedPreferencesSp = sp(context);
            if (sharedPreferencesSp.getBoolean("pending", false) && ShizukuHelper.state() == 2) {
                String string2 = sharedPreferencesSp.getString("old", "");
                String string3 = sharedPreferencesSp.getString("dis", "");
                String string4 = sharedPreferencesSp.getString("oldsave", "");
                StringBuilder sb2 = new StringBuilder("{ cmd power set-fixed-performance-mode-enabled false; ");
                if (string2.matches("[0-9]+")) {
                    sb2.append("settings put system ").append(KEY).append(' ').append(string2).append("; ");
                } else {
                    sb2.append("settings delete system ").append(KEY).append("; ");
                }
                if ("1".equals(string4)) {
                    sb2.append("settings put system ").append(SAVE).append(" 1; ");
                }
                for (String str2 : string3.split(" ")) {
                    if (str2.matches("[A-Za-z0-9._]+")) {
                        sb2.append("pm enable --user 0 ").append(str2).append("; ");
                    }
                }
                sb2.append("} 2>&1");
                run(sb2.toString());
                sharedPreferencesSp.edit().clear().commit();
                status = "";
                Boost.log("Performance mode restored");
            }
        } catch (Throwable th) {
        }
    }

    private static String nameOf(Context context, String str) {
        String strValueOf = NAMES.get(str);
        if (strValueOf == null) {
            try {
                PackageManager packageManager = context.getPackageManager();
                strValueOf = String.valueOf(packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0)));
            } catch (Throwable th) {
                strValueOf = str;
            }
            NAMES.put(str, strValueOf);
        }
        return strValueOf;
    }

    private static List<String> selectedNames(Context context, String str) {
        Set<String> setGames = Prefs.games(context);
        ArrayList arrayList = new ArrayList();
        for (String str2 : setGames) {
            String strNameOf = nameOf(context, str2);
            arrayList.add(str2.equals(str) ? "▶ " + strNameOf : strNameOf);
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    private static void logSelected(Context context, String str) {
        try {
            List<String> listSelectedNames = selectedNames(context, str);
            if (!listSelectedNames.isEmpty()) {
                StringBuilder sb = new StringBuilder("Boost apps · ");
                for (int i = 0; i < listSelectedNames.size(); i++) {
                    if (i > 0) {
                        sb.append(", ");
                    }
                    sb.append(listSelectedNames.get(i));
                }
                Boost.log(sb.toString());
            }
        } catch (Throwable th) {
        }
    }

    public static String sub(Context context, String str) {
        try {
            String str2 = Boost.activePkg;
            StringBuilder sb = new StringBuilder(str == null ? "" : str);
            if (str2 != null && status.length() > 0) {
                sb.append("\nPerformance mode: ").append(status);
            }
            List<String> listSelectedNames = selectedNames(context, str2);
            if (!listSelectedNames.isEmpty()) {
                sb.append("\nBoost apps: ");
                for (int i = 0; i < listSelectedNames.size() && i < 6; i++) {
                    if (i > 0) {
                        sb.append(", ");
                    }
                    sb.append(listSelectedNames.get(i));
                }
                if (listSelectedNames.size() > 6) {
                    sb.append(" +").append(listSelectedNames.size() - 6).append(" more");
                }
            }
            return sb.toString();
        } catch (Throwable th) {
            return str;
        }
    }
}
