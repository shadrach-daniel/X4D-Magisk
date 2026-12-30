package com.x4d.magisk;

import android.app.usage.UsageEvents;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.os.SystemClock;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class Detect {
    private static final long SEED_WINDOW = 7200000;
    private static String fg = null;
    private static long lastQuery = 0;
    private static final Pattern FOCUS = Pattern.compile("\\s([A-Za-z0-9_.]+)/");
    private static long shellAt = 0;
    private static String shellPkg = null;

    private Detect() {
    }

    public static synchronized void reset() {
        fg = null;
        lastQuery = 0L;
    }

    public static synchronized String foreground(Context context) {
        String strShellTop;
        strShellTop = ShizukuHelper.state() == 2 ? shellTop() : null;
        if (strShellTop == null) {
            strShellTop = usageTop(context);
        }
        return strShellTop;
    }

    private static String usageTop(Context context) {
        if (!Caps.usage(context)) {
            return null;
        }
        try {
            UsageStatsManager usageStatsManager = (UsageStatsManager) context.getSystemService("usagestats");
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (lastQuery == 0) {
                lastQuery = jCurrentTimeMillis - SEED_WINDOW;
            }
            UsageEvents usageEventsQueryEvents = usageStatsManager.queryEvents(lastQuery - 1500, jCurrentTimeMillis);
            UsageEvents.Event event = new UsageEvents.Event();
            while (usageEventsQueryEvents.hasNextEvent()) {
                usageEventsQueryEvents.getNextEvent(event);
                int eventType = event.getEventType();
                String packageName = event.getPackageName();
                if (eventType == 1) {
                    fg = packageName;
                } else if (eventType == 2 && packageName != null && packageName.equals(fg)) {
                    fg = null;
                }
            }
            lastQuery = jCurrentTimeMillis;
            return fg;
        } catch (Throwable th) {
            return null;
        }
    }

    private static String grepPkg(String str) {
        try {
            Matcher matcher = FOCUS.matcher(ShizukuHelper.exec(str));
            if (matcher.find()) {
                return matcher.group(1);
            }
        } catch (Throwable th) {
        }
        return null;
    }

    private static String shellTop() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime - shellAt < 800) {
            return shellPkg;
        }
        String strGrepPkg = grepPkg("dumpsys activity activities 2>/dev/null | grep -m 1 topResumedActivity");
        if (strGrepPkg == null) {
            strGrepPkg = grepPkg("dumpsys activity activities 2>/dev/null | grep -m 1 ResumedActivity");
        }
        if (strGrepPkg == null) {
            strGrepPkg = grepPkg("dumpsys window 2>/dev/null | grep -m 1 mCurrentFocus");
        }
        shellAt = jElapsedRealtime;
        shellPkg = strGrepPkg;
        return strGrepPkg;
    }
}
