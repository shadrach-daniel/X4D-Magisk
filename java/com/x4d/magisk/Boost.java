package com.x4d.magisk;

import android.app.ActivityManager;
import android.app.usage.UsageEvents;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.provider.Settings;
import android.provider.Telephony;
import android.telecom.TelecomManager;
import android.view.Display;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TreeSet;
import rikka.shizuku.ShizukuProvider;

/* JADX INFO: loaded from: classes.dex */
public final class Boost {
    public static volatile String activePkg = null;
    public static volatile String activeLabel = "";
    public static volatile boolean cooling = false;
    public static volatile long freedBytes = 0;
    public static volatile int stopped = 0;
    public static final String[] DNS_LABEL = {"Open", "Open", "Open", "Open", "Open", "Open", "Open"};
    public static final String[] DNS_HOST = {"", "", "", "dns.google", "one.one.one.one", "dns.quad9.net", "dns.adguard-dns.com"};
    public static final int[] THERMAL_LIMIT = {41, 43, 45};
    private static final ArrayList<String> LOG = new ArrayList<>();
    private static final SimpleDateFormat HM = new SimpleDateFormat("HH:mm", Locale.US);
    private static final String[] KEEP = {ShizukuProvider.MANAGER_APPLICATION_ID, "com.discord", "com.whatsapp", "com.whatsapp.w4b", "org.telegram.messenger", "org.thoughtcrime.securesms", "com.google.android.apps.messaging", "com.google.android.dialer", "com.google.android.gm", "com.samsung.android.messaging", "com.samsung.android.incallui"};

    private static void applyRefresh(Context context, int i) {
        if (Auto.capped(context)) {
            return;
        }
        Hz.session(context, i);
        GameHold.apply(context, i);
    }

    private Boost() {
    }

    static void log(String str) {
        synchronized (LOG) {
            LOG.add(0, HM.format(new Date()) + "  " + str);
            while (LOG.size() > 40) {
                LOG.remove(LOG.size() - 1);
            }
        }
    }

    public static List<String> recent(int i) {
        ArrayList arrayList;
        synchronized (LOG) {
            arrayList = new ArrayList(LOG.subList(0, Math.min(i, LOG.size())));
        }
        return arrayList;
    }

    private static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException e) {
        }
    }

    public static float temperature(Context context) {
        int intExtra;
        Intent intentRegisterReceiver = context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
        if (intentRegisterReceiver == null || (intExtra = intentRegisterReceiver.getIntExtra("temperature", -1)) < 0) {
            return -1.0f;
        }
        return intExtra / 10.0f;
    }

    private static long avail(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        return memoryInfo.availMem;
    }

    public static List<Integer> rates(Context context) {
        TreeSet treeSet = new TreeSet();
        try {
            for (Display.Mode mode : ((DisplayManager) context.getSystemService("display")).getDisplay(0).getSupportedModes()) {
                treeSet.add(Integer.valueOf(Math.round(mode.getRefreshRate())));
            }
        } catch (Throwable th) {
        }
        return new ArrayList(treeSet);
    }

    public static int maxHz(Context context) {
        return maxRefresh(context);
    }

    private static int maxRefresh(Context context) {
        List<Integer> listRates = rates(context);
        if (listRates.isEmpty()) {
            return 0;
        }
        return listRates.get(listRates.size() - 1).intValue();
    }

    static Set<String> protectedPkgs(Context context) {
        HashSet hashSet = new HashSet();
        for (String str : KEEP) {
            hashSet.add(str);
        }
        hashSet.add(context.getPackageName());
        Iterator<ResolveInfo> it = context.getPackageManager().queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME"), 0).iterator();
        while (it.hasNext()) {
            hashSet.add(it.next().activityInfo.packageName);
        }
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), "default_input_method");
            if (string != null && string.indexOf(47) > 0) {
                hashSet.add(string.substring(0, string.indexOf(47)));
            }
        } catch (Throwable th) {
        }
        try {
            String defaultDialerPackage = ((TelecomManager) context.getSystemService("telecom")).getDefaultDialerPackage();
            if (defaultDialerPackage != null) {
                hashSet.add(defaultDialerPackage);
            }
        } catch (Throwable th2) {
        }
        try {
            String defaultSmsPackage = Telephony.Sms.getDefaultSmsPackage(context);
            if (defaultSmsPackage != null) {
                hashSet.add(defaultSmsPackage);
            }
        } catch (Throwable th3) {
        }
        try {
            String strForeground = Detect.foreground(context);
            if (strForeground != null) {
                hashSet.add(strForeground);
            }
        } catch (Throwable th4) {
        }
        hashSet.addAll(recentPkgs(context, Prefs.num(context, "keepMin", 15)));
        return hashSet;
    }

    static Set<String> recentPkgs(Context context, int i) {
        HashSet hashSet = new HashSet();
        if (i <= 0 || !Caps.usage(context)) {
            return hashSet;
        }
        UsageStatsManager usageStatsManager = (UsageStatsManager) context.getSystemService("usagestats");
        long jCurrentTimeMillis = System.currentTimeMillis();
        UsageEvents usageEventsQueryEvents = usageStatsManager.queryEvents(jCurrentTimeMillis - (((long) i) * 60000), jCurrentTimeMillis);
        UsageEvents.Event event = new UsageEvents.Event();
        while (usageEventsQueryEvents.hasNextEvent()) {
            usageEventsQueryEvents.getNextEvent(event);
            if (event.getEventType() == 1 && event.getPackageName() != null) {
                hashSet.add(event.getPackageName());
            }
        }
        return hashSet;
    }

    public static int ramFreePct(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        if (memoryInfo.totalMem <= 0) {
            return 100;
        }
        return (int) ((memoryInfo.availMem * 100) / memoryInfo.totalMem);
    }

    private static List<String> targets(Context context, Set<String> set) {
        PackageManager packageManager = context.getPackageManager();
        ArrayList arrayList = new ArrayList();
        for (ApplicationInfo applicationInfo : packageManager.getInstalledApplications(0)) {
            String str = applicationInfo.packageName;
            if (!set.contains(str)) {
                boolean z = (applicationInfo.flags & 1) != 0;
                boolean z2 = (applicationInfo.flags & 128) != 0;
                if (!z || (z2 && packageManager.getLaunchIntentForPackage(str) != null)) {
                    if (str.matches("[A-Za-z0-9._]+")) {
                        arrayList.add(str);
                    }
                }
            }
        }
        return arrayList;
    }

    private static void isolate(Context context, String str) {
        isolate(context, str, false);
    }

    private static void isolate(Context context, String str, boolean z) {
        Set<String> setProtectedPkgs = protectedPkgs(context);
        if (str != null) {
            setProtectedPkgs.add(str);
        }
        List<String> listTargets = targets(context, setProtectedPkgs);
        boolean z2 = Prefs.num(context, "ramMode", 1) == 1;
        long jAvail = avail(context);
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        int i = z2 ? 2 : 1;
        for (int i2 = 0; i2 < i; i2++) {
            Iterator<String> it = listTargets.iterator();
            while (it.hasNext()) {
                activityManager.killBackgroundProcesses(it.next());
            }
            if (i2 + 1 < i) {
                sleep(1200L);
            }
        }
        sleep(1100L);
        long jMax = Math.max(0L, avail(context) - jAvail);
        freedBytes += jMax;
        if (!z || jMax >= 26214400) {
            log((z2 ? "Strong clean" : "Standard clean") + " · freed " + UI.fmt(jMax));
        }
    }

    public static List<String> cleanTargets(Context context) {
        return targets(context, protectedPkgs(context));
    }

    public static long killNow(Context context, int i) {
        List<String> listTargets = targets(context, protectedPkgs(context));
        long jAvail = avail(context);
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        for (int i2 = 0; i2 < i; i2++) {
            Iterator<String> it = listTargets.iterator();
            while (it.hasNext()) {
                activityManager.killBackgroundProcesses(it.next());
            }
            sleep(1100L);
        }
        return Math.max(0L, avail(context) - jAvail);
    }

    public static synchronized void sweep(Context context, String str) {
        if (activePkg == null) {
            isolate(context, str, true);
        }
    }

    public static synchronized void begin(Context context, String str, String str2, boolean z) {
        int iIndexOf;
        if (activePkg != null) {
            end(context);
        }
        activePkg = str;
        activeLabel = str2;
        freedBytes = 0L;
        stopped = 0;
        cooling = false;
        Prefs.setNum(context, "sessions", Prefs.num(context, "sessions", 0) + 1);
        int iNum = Prefs.num(context, "thermal", 1);
        boolean z2 = Prefs.bool(context, "perf", true) && iNum >= 1;
        boolean z3 = ShizukuHelper.state() == 2;
        int i = Build.VERSION.SDK_INT;
        if (iNum == 0) {
            log("Daily mode · no forced performance");
        }
        log("Boost on · " + str2 + (z3 ? "" : " · standalone"));
        XiaomiPerf.begin(context, str, str2);
        int iNum2 = Prefs.num(context, "refresh", 0);
        if (iNum2 == 0 && z2) {
            iNum2 = maxRefresh(context);
        }
        if (iNum2 > 0) {
            applyRefresh(context, iNum2);
        }
        if (z2 && "1".equals(Tweaks.get(context, "global", "low_power"))) {
            Tweaks.put(context, "global", "low_power", "0");
            log("Battery saver switched off");
        }
        int iNum3 = Prefs.num(context, "dns", 0);
        if (iNum3 == 1) {
            Tweaks.put(context, "global", "private_dns_mode", "opportunistic");
        } else if (iNum3 == 2) {
            Tweaks.put(context, "global", "private_dns_mode", "off");
        } else if (iNum3 > 2 && iNum3 < DNS_HOST.length) {
            Tweaks.put(context, "global", "private_dns_specifier", DNS_HOST[iNum3]);
            Tweaks.put(context, "global", "private_dns_mode", "hostname");
        }
        int iNum4 = Prefs.num(context, "driver", 0);
        if (!z && iNum4 > 0 && str.matches("[A-Za-z0-9._]+")) {
            Tweaks.put(context, "global", iNum4 == 1 ? "game_driver_opt_in_apps" : "game_driver_opt_out_apps", str);
        }
        int iNum5 = Prefs.num(context, "touch", 0);
        if (iNum5 == 1) {
            Tweaks.put(context, "secure", "long_press_timeout", "300");
            Tweaks.put(context, "secure", "multi_press_timeout", "220");
        } else if (iNum5 == 2) {
            Tweaks.put(context, "secure", "long_press_timeout", "250");
            Tweaks.put(context, "secure", "multi_press_timeout", "180");
        }
        Set<String> setProtectedPkgs = protectedPkgs(context);
        if (!z) {
            setProtectedPkgs.add(str);
        }
        StringBuilder sb = new StringBuilder();
        if (z3) {
            boolean zBool = Prefs.bool(context, "frameCtl", false);
            int iNum6 = Prefs.num(context, "fps", 60);
            boolean z4 = !z && str.matches("[A-Za-z0-9._]+");
            StringBuilder sb2 = new StringBuilder("{\n");
            if (z4) {
                if (z2 && iNum >= 1) {
                    if (i >= 33 && zBool && iNum6 > 0) {
                        sb2.append("cmd game set --mode performance --fps ").append(iNum6).append(' ').append(str).append('\n');
                    } else {
                        sb2.append("cmd game mode performance ").append(str).append('\n');
                    }
                    sb.append("cmd game reset ").append(str).append("; cmd game mode standard ").append(str).append("; ");
                } else if (i >= 33 && zBool && iNum6 > 0) {
                    sb2.append("cmd game set --mode standard --fps ").append(iNum6).append(' ').append(str).append('\n');
                    sb.append("cmd game reset ").append(str).append("; ");
                }
                sb2.append("am set-standby-bucket ").append(str).append(" active\n");
            }
            if (z2 && iNum == 2) {
                sb2.append("cmd power set-fixed-performance-mode-enabled true\n");
                sb.append("cmd power set-fixed-performance-mode-enabled false; ");
            }
            if (Prefs.bool(context, "batt", true)) {
                for (String str3 : targets(context, setProtectedPkgs)) {
                    sb2.append("echo \"B:").append(str3).append("=$(am get-standby-bucket ").append(str3).append(")\"; am set-standby-bucket ").append(str3).append(" restricted\n");
                }
            }
            sb2.append("} 2>/dev/null");
            int i2 = 0;
            try {
                for (String str4 : ShizukuHelper.exec(sb2.toString()).split("\n")) {
                    String strTrim = str4.trim();
                    if (strTrim.startsWith("B:") && (iIndexOf = strTrim.indexOf(61)) >= 3) {
                        String strTrim2 = strTrim.substring(iIndexOf + 1).trim();
                        if (strTrim2.matches("[0-9]+")) {
                            sb.append("am set-standby-bucket ").append(strTrim.substring(2, iIndexOf)).append(' ').append(strTrim2).append("; ");
                            i2++;
                        }
                    }
                }
                if (i2 > 0) {
                    log("Battery optimization · " + i2 + " apps limited");
                }
                if (z2 && iNum >= 1) {
                    log("Performance game mode on");
                }
                if (z2 && iNum == 2) {
                    log("Fixed performance mode on");
                }
            } catch (Throwable th) {
                log("Shizuku step failed");
            }
            if (z2) {
                sb.append(Perf.apply(context, iNum, str, z));
            }
            Prefs.setStr(context, "pending", sb.toString());
            if (Prefs.bool(context, "ram", true)) {
                if (z) {
                    str = null;
                }
                isolate(context, str);
            }
        } else {
            Prefs.setStr(context, "pending", sb.toString());
            if (Prefs.bool(context, "ram", true)) {
                if (z) {
                    str = null;
                }
                isolate(context, str);
            }
        }
    }

    public static synchronized void end(Context context) {
        XiaomiPerf.revert(context);
        if (activePkg == null) {
            retry(context);
        } else {
            String str = activeLabel;
            long j = freedBytes;
            Tweaks.restoreAll(context);
            runPending(context);
            GameHold.release(context);
            Perf.clear();
            Prefs.setStr(context, "lastGame", str);
            Prefs.setNum(context, "lastFreedMb", (int) (j / 1048576));
            activePkg = null;
            cooling = false;
            log("Boost off · " + str + " · settings restored");
            final Context applicationContext = context.getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.Boost.1
                @Override // java.lang.Runnable
                public void run() {
                    Saver.apply(applicationContext);
                }
            }).start();
        }
    }

    private static void runPending(Context context) {
        String str = Prefs.str(context, "pending", "");
        if (str.length() != 0 && ShizukuHelper.state() == 2) {
            try {
                ShizukuHelper.exec("{ " + str + " } 2>/dev/null");
                Prefs.setStr(context, "pending", "");
            } catch (Throwable th) {
            }
        }
    }

    public static synchronized void retry(Context context) {
        if (activePkg == null) {
            if (Tweaks.pendingRestore(context)) {
                Tweaks.restoreAll(context);
            }
            runPending(context);
            GameHold.release(context);
        }
    }

    public static synchronized void maintain(Context context) {
        if (activePkg != null) {
            reassert(context);
            XiaomiPerf.tick(context);
            if (Prefs.bool(context, "ram", true)) {
                isolate(context, "manual".equals(activePkg) ? null : activePkg);
            }
        }
    }

    private static void reassert(Context context) {
        if (Auto.capped(context)) {
            return;
        }
        if (!cooling) {
            boolean z = Prefs.bool(context, "perf", true) && Prefs.num(context, "thermal", 1) >= 1;
            int iNum = Prefs.num(context, "refresh", 0);
            if (iNum == 0 && z) {
                iNum = maxRefresh(context);
            }
            if (iNum > 0) {
                String str = iNum + ".0";
                if (!str.equals(Tweaks.get(context, "system", "peak_refresh_rate")) || !str.equals(Tweaks.get(context, "system", "min_refresh_rate"))) {
                    applyRefresh(context, iNum);
                    log("Refresh rate re-applied · " + iNum + " Hz");
                }
            }
            if (z && "1".equals(Tweaks.get(context, "global", "low_power"))) {
                Tweaks.put(context, "global", "low_power", "0");
                log("Battery saver switched off again");
            }
        }
    }

    public static synchronized void setCooling(Context context, boolean z, float f) {
        boolean z2 = false;
        synchronized (Boost.class) {
            synchronized (Boost.class) {
                synchronized (Boost.class) {
                    if (activePkg != null && z != cooling) {
                        cooling = z;
                        Perf.ease(z);
                        int iNum = Prefs.num(context, "thermal", 1);
                        if (Prefs.bool(context, "perf", true) && iNum >= 1) {
                            z2 = true;
                        }
                        if (z) {
                            applyRefresh(context, 60);
                            if (ShizukuHelper.state() == 2 && z2 && iNum == 2) {
                                try {
                                    ShizukuHelper.exec("cmd power set-fixed-performance-mode-enabled false 2>/dev/null");
                                } catch (Throwable th) {
                                }
                            }
                            log("Phone is warm (" + Math.round(f) + "°C) · easing off");
                        } else {
                            int iNum2 = Prefs.num(context, "refresh", 0);
                            if (iNum2 == 0 && z2) {
                                iNum2 = maxRefresh(context);
                            }
                            if (iNum2 > 0) {
                                applyRefresh(context, iNum2);
                            }
                            if (ShizukuHelper.state() == 2 && z2 && iNum == 2) {
                                try {
                                    ShizukuHelper.exec("cmd power set-fixed-performance-mode-enabled true 2>/dev/null");
                                } catch (Throwable th2) {
                                }
                            }
                            log("Cooled down (" + Math.round(f) + "°C) · full speed");
                        }
                    }
                }
            }
        }
    }
}
