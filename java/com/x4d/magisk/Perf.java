package com.x4d.magisk;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class Perf {
    private static final String DUMP = "x4d-probe.txt";
    private static final String PROBE = "{\necho '##power'; cmd power help 2>&1 | head -80\necho '##game'; cmd game help 2>&1 | head -80\necho '##settings'\nfor ns in system secure global; do settings list $ns 2>/dev/null | grep -iE 'perf|game|turbo|boost|cpu_resp|sustain|sport' | sed \"s/^/$ns./\"; done\necho '##props'; getprop 2>/dev/null | grep -iE 'perf|gamemode|turbo|boost' | head -40\necho '##end'\n} 2>&1";
    private static boolean probed = false;
    private static boolean hasFixed = false;
    private static boolean hasSetMode = false;
    private static boolean hasGame = false;
    private static String settingsDump = "";
    private static boolean modesOn = false;

    private Perf() {
    }

    private static String section(String str, String str2, String str3) {
        int iIndexOf = str.indexOf(str2);
        if (iIndexOf < 0) {
            return "";
        }
        int length = iIndexOf + str2.length();
        int iIndexOf2 = str.indexOf(str3, length);
        return iIndexOf2 < 0 ? str.substring(length) : str.substring(length, iIndexOf2);
    }

    private static String firstLine(String str) {
        for (String str2 : str.split("\n")) {
            String strTrim = str2.trim();
            if (strTrim.length() > 0) {
                return strTrim.length() > 80 ? strTrim.substring(0, 80) : strTrim;
            }
        }
        return "";
    }

    private static boolean bad(String str) {
        String lowerCase = str.toLowerCase();
        return lowerCase.contains("error") || lowerCase.contains("exception") || lowerCase.contains("unknown") || lowerCase.contains("invalid") || lowerCase.contains("not found") || lowerCase.contains("usage");
    }

    public static synchronized void probe(Context context) {
        if (!probed && ShizukuHelper.state() == 2) {
            try {
                String strSafeExec = safeExec(PROBE);
                String strSection = section(strSafeExec, "##power", "##game");
                String strSection2 = section(strSafeExec, "##game", "##settings");
                settingsDump = section(strSafeExec, "##settings", "##props");
                hasFixed = strSection.contains("set-fixed-performance-mode-enabled");
                hasSetMode = strSection.contains("set-mode");
                hasGame = strSection2.contains("mode");
                probed = true;
                try {
                    PrivateFiles.saveProbe(context, strSafeExec);
                } catch (Throwable th) {
                }
                int i = 0;
                for (String str : settingsDump.split("\n")) {
                    if (str.trim().length() > 0) {
                        i++;
                    }
                }
                Boost.log("Probe · " + (hasGame ? "game-mode " : "") + (hasFixed ? "fixed-perf " : "") + (hasSetMode ? "power-modes " : "") + i + " vendor keys");
            } catch (Throwable th2) {
                Boost.log("Probe failed");
            }
        }
    }

    private static String safeExec(String str) {
        try {
            return ShizukuHelper.exec(str);
        } catch (Throwable th) {
            return "";
        }
    }

    public static synchronized String apply(Context context, int i, String str, boolean z) {
        String string;
        StringBuilder sb = new StringBuilder();
        if (ShizukuHelper.state() != 2) {
            string = "";
        } else {
            probe(context);
            if (!z && str != null) {
                try {
                    if (str.matches("[A-Za-z0-9._]+")) {
                        String strFirstLine = firstLine(ShizukuHelper.exec("cmd game list-modes " + str + " 2>&1"));
                        if (strFirstLine.length() > 0) {
                            Boost.log("Game mode · " + strFirstLine);
                        }
                    }
                } catch (Throwable th) {
                    Boost.log("Performance step failed");
                }
            }
            if (!z && str != null && str.matches("[A-Za-z0-9._]+") && !Prefs.bool(context, "frameCtl", false) && !GameTune.tuned(context)) {
                int iNum = Prefs.num(context, "refresh", 0);
                if (iNum == 0) {
                    iNum = Boost.maxHz(context);
                }
                if (iNum > 0) {
                    String strSafeExec = safeExec("device_config put game_overlay " + str + " mode=2,fps=" + iNum + ",downscaleFactor=1.0 2>&1");
                    if (bad(strSafeExec)) {
                        Boost.log("Game profile refused · " + firstLine(strSafeExec));
                    } else {
                        sb.append("device_config delete game_overlay " + str + "; ");
                        Boost.log("Game profile · " + iNum + " FPS, no downscale");
                    }
                }
            }
            if (hasSetMode) {
                String strSafeExec2 = safeExec("{ cmd power set-mode 2 true; cmd power set-mode 11 true; } 2>&1");
                if (bad(strSafeExec2)) {
                    Boost.log("Power modes refused · " + firstLine(strSafeExec2));
                } else {
                    modesOn = true;
                    sb.append("cmd power set-mode 2 false; cmd power set-mode 11 false; ");
                    Boost.log("Power modes on · sustained + game");
                }
            }
            if (settingsDump.contains("global.sem_enhanced_cpu_responsiveness=") && Tweaks.put(context, "global", "sem_enhanced_cpu_responsiveness", "1")) {
                Boost.log("Enhanced CPU responsiveness on");
            }
            string = sb.toString();
        }
        return string;
    }

    public static synchronized void ease(boolean z) {
        if (modesOn && ShizukuHelper.state() == 2) {
            String str = z ? "false" : "true";
            try {
                ShizukuHelper.exec("{ cmd power set-mode 2 " + str + "; cmd power set-mode 11 " + str + "; } 2>/dev/null");
            } catch (Throwable th) {
            }
        }
    }

    public static synchronized void clear() {
        modesOn = false;
    }
}
