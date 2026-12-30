package com.x4d.magisk;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class Saver {
    private static final String[][] VENDOR = {new String[]{"system", "POWER_SAVE_MODE_OPEN"}, new String[]{"system", "psm_switch"}, new String[]{"global", "psm_switch"}};

    private Saver() {
    }

    public static synchronized boolean apply(Context context) {
        boolean zRaw;
        synchronized (Saver.class) {
            synchronized (Saver.class) {
                int iNum = Prefs.num(context, "saverLvl", 0);
                if (iNum > 0) {
                    if (!Prefs.bool(context, "saverOrigSet", false)) {
                        String str = Tweaks.get(context, "global", "low_power_trigger_level");
                        if (str == null) {
                            str = "-";
                        }
                        Prefs.setStr(context, "saverOrig", str);
                        Prefs.setBool(context, "saverOrigSet", true);
                    }
                    zRaw = Tweaks.raw(context, "global", "automatic_power_save_mode", "0") | false | Tweaks.raw(context, "global", "low_power_trigger_level", String.valueOf(iNum));
                } else if (Prefs.bool(context, "saverOrigSet", false)) {
                    String str2 = Prefs.str(context, "saverOrig", "-");
                    if ("-".equals(str2)) {
                        str2 = null;
                    }
                    zRaw = Tweaks.raw(context, "global", "low_power_trigger_level", str2) | false;
                    Prefs.setBool(context, "saverOrigSet", false);
                } else {
                    zRaw = false;
                }
                if (Prefs.bool(context, "saverTouched", false)) {
                    boolean zBool = Prefs.bool(context, "saver", false);
                    boolean z = Boost.activePkg != null && Prefs.bool(context, "perf", true);
                    if (!zBool || !z) {
                        String str3 = zBool ? "1" : "0";
                        zRaw |= Tweaks.raw(context, "global", "low_power", str3);
                        for (String[] strArr : VENDOR) {
                            if (Tweaks.get(context, strArr[0], strArr[1]) != null) {
                                zRaw |= Tweaks.raw(context, strArr[0], strArr[1], str3);
                            }
                        }
                    }
                }
                if (Prefs.bool(context, "adaptiveTouched", false)) {
                    boolean zBool2 = Prefs.bool(context, "adaptive", false);
                    zRaw |= Tweaks.raw(context, "global", "adaptive_battery_management_enabled", zBool2 ? "1" : "0");
                    if (zBool2) {
                        zRaw |= Tweaks.raw(context, "global", "app_standby_enabled", "1");
                    }
                }
            }
            return zRaw;
        }
        return zRaw;
    }

    public static boolean gamingBlocksSaver(Context context) {
        return Boost.activePkg != null && Prefs.bool(context, "perf", true);
    }
}
