package com.x4d.magisk;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ServiceInfo;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.accessibility.AccessibilityManager;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes8.dex */
public final class A11yGuard {
    private static final int BURST_MAX = 6;
    private static final long BURST_WINDOW = 60000;
    private static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final String LIST = "enabled_accessibility_services";
    private static final String NAME = "accessibility-watchdog.sh";
    private static final long PAUSE = 30000;
    private static final long TICK = 2000;
    private static Context app;
    private static Handler handler;
    private static String lastError = "";
    private static final HashMap<String, long[]> burst = new HashMap<>();

    private A11yGuard() {
    }

    public static synchronized void start(Context context) {
        if (handler == null) {
            app = context.getApplicationContext();
            HandlerThread handlerThread = new HandlerThread("x4d-a11y");
            handlerThread.start();
            handler = new Handler(handlerThread.getLooper());
            ContentObserver contentObserver = new ContentObserver(handler) { // from class: com.x4d.magisk.A11yGuard.1
                @Override // android.database.ContentObserver
                public void onChange(boolean z) {
                    A11yGuard.check();
                }
            };
            try {
                ContentResolver contentResolver = app.getContentResolver();
                contentResolver.registerContentObserver(Settings.Secure.getUriFor(LIST), false, contentObserver);
                contentResolver.registerContentObserver(Settings.Secure.getUriFor("accessibility_enabled"), false, contentObserver);
            } catch (Throwable th) {
                log("could not watch the setting: " + th.getMessage());
            }
            handler.post(new Runnable() { // from class: com.x4d.magisk.A11yGuard.2
                @Override // java.lang.Runnable
                public void run() {
                    A11yGuard.restartScriptAfterUpdate();
                }
            });
            handler.post(new Runnable() { // from class: com.x4d.magisk.A11yGuard.3
                @Override // java.lang.Runnable
                public void run() {
                    A11yGuard.check();
                    A11yGuard.handler.postDelayed(this, A11yGuard.TICK);
                }
            });
        }
    }

    private static boolean watchdogOn() {
        SharedPreferences sharedPreferences = app.getSharedPreferences("x4d", 0);
        return sharedPreferences.getBoolean("mf_on_accessibility-watchdog.sh", false) || sharedPreferences.getBoolean("mf_on_accessibility-watchdog-keep-on.sh", false);
    }

    private static Set<String> watched() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(new File(DIR, "a11y-watch.txt")), "UTF-8"));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    String strTrim = line.trim();
                    if (strTrim.length() != 0 && !strTrim.startsWith("#")) {
                        String str = strTrim.split("\\s+")[0];
                        if (str.indexOf(46) > 0 && str.matches("[A-Za-z0-9][A-Za-z0-9._$/]*")) {
                            linkedHashSet.add(str);
                        }
                    }
                } catch (Throwable th) {
                    bufferedReader.close();
                    throw th;
                }
            }
            bufferedReader.close();
        } catch (Throwable th2) {
        }
        return linkedHashSet;
    }

    static String full(String str) {
        int iIndexOf = str.indexOf(47);
        if (iIndexOf >= 0) {
            String strSubstring = str.substring(0, iIndexOf);
            String strSubstring2 = str.substring(iIndexOf + 1);
            StringBuilder sbAppend = new StringBuilder().append(strSubstring).append("/");
            if (strSubstring2.startsWith(".")) {
                strSubstring2 = strSubstring + strSubstring2;
            }
            return sbAppend.append(strSubstring2).toString();
        }
        return str;
    }

    private static List<String> installed() {
        ArrayList arrayList = new ArrayList();
        Iterator<AccessibilityServiceInfo> it = ((AccessibilityManager) app.getSystemService("accessibility")).getInstalledAccessibilityServiceList().iterator();
        while (it.hasNext()) {
            ServiceInfo serviceInfo = it.next().getResolveInfo().serviceInfo;
            arrayList.add(full(serviceInfo.packageName + "/" + serviceInfo.name));
        }
        return arrayList;
    }

    private static boolean repairRunning() {
        File file = new File(DIR, "a11y-busy");
        long jCurrentTimeMillis = System.currentTimeMillis() - file.lastModified();
        return file.isFile() && jCurrentTimeMillis >= -5000 && jCurrentTimeMillis < PAUSE;
    }

    static void check() {
        try {
            if (watchdogOn() && !repairRunning()) {
                Set<String> setWatched = watched();
                if (!setWatched.isEmpty()) {
                    ContentResolver contentResolver = app.getContentResolver();
                    String string = Settings.Secure.getString(contentResolver, LIST);
                    String str = string == null ? "" : string;
                    LinkedHashSet<String> linkedHashSet = new LinkedHashSet();
                    for (String str2 : str.split(":")) {
                        if (str2.length() > 0) {
                            linkedHashSet.add(full(str2));
                        }
                    }
                    SharedPreferences sharedPreferences = app.getSharedPreferences("a11y_guard", 0);
                    List<String> listInstalled = installed();
                    ArrayList<String> arrayList = new ArrayList();
                    for (String str3 : setWatched) {
                        if (str3.indexOf(47) > 0) {
                            String strFull = full(str3);
                            if (listInstalled.contains(strFull) && !linkedHashSet.contains(strFull)) {
                                arrayList.add(strFull);
                            }
                        } else {
                            LinkedHashSet<String> linkedHashSet2 = new LinkedHashSet();
                            String string2 = sharedPreferences.getString(str3, "");
                            for (String str4 : string2.split(":")) {
                                if (listInstalled.contains(str4)) {
                                    linkedHashSet2.add(str4);
                                }
                            }
                            for (String str5 : linkedHashSet) {
                                if (str5.startsWith(str3 + "/")) {
                                    linkedHashSet2.add(str5);
                                }
                            }
                            if (linkedHashSet2.isEmpty()) {
                                for (String str6 : listInstalled) {
                                    if (str6.startsWith(str3 + "/")) {
                                        linkedHashSet2.add(str6);
                                    }
                                }
                            }
                            String strJoin = join(linkedHashSet2);
                            if (!strJoin.equals(string2)) {
                                sharedPreferences.edit().putString(str3, strJoin).apply();
                            }
                            for (String str7 : linkedHashSet2) {
                                if (!linkedHashSet.contains(str7)) {
                                    arrayList.add(str7);
                                }
                            }
                        }
                    }
                    boolean zEquals = "0".equals(Settings.Secure.getString(contentResolver, "accessibility_enabled"));
                    if (!arrayList.isEmpty() || (zEquals && !linkedHashSet.isEmpty())) {
                        StringBuilder sb = new StringBuilder(str);
                        ArrayList arrayList2 = new ArrayList();
                        for (String str8 : arrayList) {
                            if (allowed(str8)) {
                                if (sb.length() > 0) {
                                    sb.append(':');
                                }
                                sb.append(str8);
                                arrayList2.add(str8);
                            }
                        }
                        if (!arrayList2.isEmpty() || zEquals) {
                            write(sb.toString());
                            Iterator it = arrayList2.iterator();
                            while (it.hasNext()) {
                                log(((String) it.next()) + " was OFF - switched back ON");
                            }
                            lastError = "";
                        }
                    }
                }
            }
        } catch (Throwable th) {
            String strValueOf = String.valueOf(th.getMessage());
            if (!strValueOf.equals(lastError)) {
                lastError = strValueOf;
                log("could not switch it on: " + strValueOf);
            }
        }
    }

    private static boolean allowed(String str) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long[] jArr = burst.get(str);
        if (jArr == null || jElapsedRealtime - jArr[0] > BURST_WINDOW) {
            jArr = new long[]{jElapsedRealtime, 0, 0};
            burst.put(str, jArr);
        }
        if (jElapsedRealtime < jArr[2]) {
            return false;
        }
        long j = jArr[1] + 1;
        jArr[1] = j;
        if (j <= 6) {
            return true;
        }
        jArr[2] = PAUSE + jElapsedRealtime;
        jArr[0] = jElapsedRealtime;
        jArr[1] = 0;
        log(str + " keeps being switched off - trying again in 30s");
        return false;
    }

    private static void write(String str) throws Exception {
        ContentResolver contentResolver = app.getContentResolver();
        if (app.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") != 0 && ShizukuHelper.state() == 2) {
            ShizukuHelper.exec("pm grant " + app.getPackageName() + " android.permission.WRITE_SECURE_SETTINGS");
        }
        try {
            Settings.Secure.putString(contentResolver, LIST, str);
            Settings.Secure.putString(contentResolver, "accessibility_enabled", "1");
        } catch (SecurityException e) {
            if (ShizukuHelper.state() != 2 || !str.matches("[A-Za-z0-9._$/:]*")) {
                throw e;
            }
            ShizukuHelper.exec("settings put secure enabled_accessibility_services '" + str + "'; settings put secure accessibility_enabled 1");
        }
        String string = Settings.Secure.getString(contentResolver, LIST);
        if (str.length() > 0 && !str.equals(string)) {
            throw new Exception("the phone did not accept the change. On Xiaomi, turn on USB debugging (Security settings), then restart Shizuku");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void restartScriptAfterUpdate() {
        try {
            SharedPreferences sharedPreferences = app.getSharedPreferences("a11y_guard", 0);
            long j = app.getPackageManager().getPackageInfo(app.getPackageName(), 0).versionCode;
            if (sharedPreferences.getLong("version", 0L) != j) {
                if (app.getSharedPreferences("x4d", 0).getBoolean("mf_on_accessibility-watchdog.sh", false)) {
                    if (ShizukuHelper.state() != 2) {
                        handler.postDelayed(new Runnable() { // from class: com.x4d.magisk.A11yGuard.4
                            @Override // java.lang.Runnable
                            public void run() {
                                A11yGuard.restartScriptAfterUpdate();
                            }
                        }, 10000L);
                        return;
                    }
                    A11yCard.seed(app);
                    ScriptRunner.stop("/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh", NAME);
                    ScriptRunner.start("/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh", NAME);
                    log("watchdog script restarted with the new version");
                }
                sharedPreferences.edit().putLong("version", j).apply();
            }
        } catch (Throwable th) {
            log("could not restart the script, switch it off and on once: " + th.getMessage());
        }
    }

    private static String join(Set<String> set) {
        StringBuilder sb = new StringBuilder();
        for (String str : set) {
            if (sb.length() > 0) {
                sb.append(':');
            }
            sb.append(str);
        }
        return sb.toString();
    }

    private static void log(String str) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(new File(DIR, "a11y-watchdog.log"), true);
            try {
                fileOutputStream.write((new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date()) + " [app] " + str + "\n").getBytes("UTF-8"));
            } finally {
                fileOutputStream.close();
            }
        } catch (Throwable th) {
        }
    }
}
