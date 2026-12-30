package com.x4d.magisk;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.SystemClock;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes5.dex */
public final class Adaptive {
    private static String fgPkg;
    private static long fgSince;
    private static long lastSweep;
    private static final String[] HEAVY = {"com.zhiliaoapp.musically", "com.ss.android.ugc.trill", "com.ss.android.ugc.aweme", "com.zhiliaoapp.musically.go", "com.instagram.android", "com.instagram.barcelona", "com.facebook.katana", "com.facebook.lite", "com.google.android.youtube", "com.twitter.android", "com.snapchat.android", "com.reddit.frontpage", "com.pinterest", "tv.twitch.android.app", "com.netflix.mediaclient", "com.android.chrome", "org.mozilla.firefox", "com.brave.browser", "com.microsoft.emmx", "com.opera.browser", "com.sec.android.app.sbrowser", "com.mi.globalbrowser", "com.kwai.video", "com.lemon.lvoverseas", "com.facebook.orca"};
    private static final Set<String> KNOWN = new HashSet();
    private static final Map<String, Integer> CAT = new HashMap();
    private static int backoff = 1;

    static {
        for (int i = 0; i < HEAVY.length; i++) {
            KNOWN.add(HEAVY[i]);
        }
    }

    private Adaptive() {
    }

    static int level(Context context, String str, long j) {
        int i;
        if (KNOWN.contains(str)) {
            return 2;
        }
        Integer numValueOf = CAT.get(str);
        if (numValueOf == null) {
            try {
                int i2 = context.getPackageManager().getApplicationInfo(str, 0).category;
                i = (i2 == 2 || i2 == 4 || i2 == 3 || i2 == 0) ? 2 : 0;
            } catch (PackageManager.NameNotFoundException e) {
                i = 0;
            } catch (Throwable th) {
                i = 0;
            }
            numValueOf = Integer.valueOf(i);
            CAT.put(str, numValueOf);
        }
        if (numValueOf.intValue() != 2) {
            return j > 120000 ? 1 : 0;
        }
        return 2;
    }

    public static boolean tick(Context context) {
        String strForeground;
        int i;
        long j;
        String str;
        try {
            if (!Prefs.bool(context, "ramAdaptive", true) || !Prefs.bool(context, "ram", true)) {
                return false;
            }
            if (Prefs.num(context, "ramWatch", Prefs.bool(context, "ramAlways", false) ? 2 : 1) != 1 || (strForeground = Detect.foreground(context)) == null) {
                return false;
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (!strForeground.equals(fgPkg)) {
                fgPkg = strForeground;
                fgSince = jElapsedRealtime;
            }
            int iLevel = level(context, strForeground, jElapsedRealtime - fgSince);
            int iRamFreePct = Boost.ramFreePct(context);
            if (iRamFreePct < 12) {
                i = 100;
                j = 25000;
            } else if (iLevel == 2) {
                i = 35;
                j = 60000;
            } else if (iLevel == 1) {
                i = 28;
                j = 75000;
            } else {
                i = 20;
                j = 90000;
            }
            long j2 = j * ((long) backoff);
            if (iRamFreePct < i && jElapsedRealtime - lastSweep > j2) {
                lastSweep = jElapsedRealtime;
                long j3 = Boost.freedBytes;
                Boost.sweep(context, strForeground);
                long j4 = Boost.freedBytes - j3;
                if (j4 < 20971520) {
                    backoff = Math.min(4, backoff * 2);
                } else {
                    backoff = 1;
                }
                StringBuilder sbAppend = new StringBuilder().append("Adaptive clean · ");
                if (iLevel == 2) {
                    str = "heavy app";
                } else {
                    str = iLevel == 1 ? "long session" : "app";
                }
                Boost.log(sbAppend.append(str).append(" · ").append(strForeground).append(" · free ").append(iRamFreePct).append("% · freed ").append(UI.fmt(j4)).toString());
            }
            return true;
        } catch (Throwable th) {
            return false;
        }
    }
}
