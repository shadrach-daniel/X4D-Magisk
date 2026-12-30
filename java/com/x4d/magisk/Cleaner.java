package com.x4d.magisk;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import java.io.File;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class Cleaner {
    private static final long DAY = 86400000;
    private static final long HOUR = 3600000;
    private static int visited;
    public static final String[] CATS = {"Temp & log files", "Thumbnails", "Trash (7+ days)", "Empty folders", "Old installers (.apk)"};
    private static final String[] TMP_EXT = {".tmp", ".temp", ".log", ".cache", ".chk", ".dmp"};
    private static final String[] KEEP_TOP = {"Android", "DCIM", "Pictures", "Movies", "Music", "Download", "Documents", "Podcasts", "Alarms", "Notifications", "Ringtones", "Audiobooks", "Recordings"};

    public static final class Deep {
        public long disk;
        public boolean junk;
        public long ram;
        public boolean shell;
        public int stopped;
    }

    public static final class Scan {
        public long apkB;
        public int emptyDirs;
        public long thumbB;
        public long tmpB;
        public long trashB;
        public final List<File> tmp = new ArrayList();
        public final List<File> thumbs = new ArrayList();
        public final List<File> trash = new ArrayList();
        public final List<File> apks = new ArrayList();

        public long bytes(int i) {
            switch (i) {
                case 0:
                    return this.tmpB;
                case 1:
                    return this.thumbB;
                case 2:
                    return this.trashB;
                case 3:
                default:
                    return 0L;
                case 4:
                    return this.apkB;
            }
        }

        public String describe(int i) {
            return i == 3 ? this.emptyDirs + " found" : UI.fmt(bytes(i));
        }
    }

    private Cleaner() {
    }

    private static long freeDisk() {
        return new StatFs(Environment.getDataDirectory().getPath()).getAvailableBytes();
    }

    private static long availRam(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        return memoryInfo.availMem;
    }

    private static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException e) {
        }
    }

    public static boolean hasStorage(Context context) {
        boolean zIsExternalStorageManager = false;
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                zIsExternalStorageManager = Environment.isExternalStorageManager();
            } else if (context.checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
                zIsExternalStorageManager = true;
            }
        } catch (Throwable th) {
        }
        return zIsExternalStorageManager;
    }

    public static boolean grantStorage(Context context) {
        try {
            String packageName = context.getPackageName();
            ShizukuHelper.exec("{ appops set " + packageName + " MANAGE_EXTERNAL_STORAGE allow; pm grant " + packageName + " android.permission.WRITE_EXTERNAL_STORAGE; pm grant " + packageName + " android.permission.READ_EXTERNAL_STORAGE; } 2>/dev/null");
        } catch (Throwable th) {
        }
        return hasStorage(context);
    }

    public static Intent systemCacheIntent(Context context) {
        Intent intent = new Intent("android.os.storage.action.CLEAR_APP_CACHE");
        if (intent.resolveActivity(context.getPackageManager()) != null) {
            return intent;
        }
        return null;
    }

    public static long cleanRam(Context context) {
        return Boost.killNow(context, 2);
    }

    public static long cleanCaches(Context context) {
        long jFreeDisk = freeDisk();
        if (ShizukuHelper.state() == 2) {
            try {
                ShizukuHelper.exec("pm trim-caches 999G 2>/dev/null");
            } catch (Throwable th) {
            }
        }
        deleteTree(context.getCacheDir(), false);
        deleteTree(context.getExternalCacheDir(), false);
        sleep(900L);
        return Math.max(0L, freeDisk() - jFreeDisk);
    }

    private static void deleteTree(File file, boolean z) {
        if (file != null && file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null) {
                for (File file2 : fileArrListFiles) {
                    deleteTree(file2, true);
                }
            }
            if (z) {
                file.delete();
            }
        }
    }

    private static boolean isLink(File file) {
        try {
            return Files.isSymbolicLink(file.toPath());
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean protectedTop(String str) {
        for (String str2 : KEEP_TOP) {
            if (str2.equalsIgnoreCase(str)) {
                return true;
            }
        }
        return false;
    }

    private static boolean ext(String str, String[] strArr) {
        for (String str2 : strArr) {
            if (str.endsWith(str2)) {
                return true;
            }
        }
        return false;
    }

    public static Scan scanJunk() {
        Scan scan = new Scan();
        visited = 0;
        File externalStorageDirectory = Environment.getExternalStorageDirectory();
        walk(externalStorageDirectory, 0, scan, "", System.currentTimeMillis());
        int[] iArr = new int[1];
        prune(externalStorageDirectory, true, true, iArr, System.currentTimeMillis());
        scan.emptyDirs = iArr[0];
        return scan;
    }

    private static void collect(File file, List<File> list, long[] jArr, boolean z, long j, int i) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null && i <= 10) {
            int i2 = visited;
            visited = i2 + 1;
            if (i2 <= 400000) {
                for (File file2 : fileArrListFiles) {
                    if (!isLink(file2)) {
                        if (file2.isDirectory()) {
                            collect(file2, list, jArr, z, j, i + 1);
                        } else if (!z || j - file2.lastModified() > 604800000) {
                            list.add(file2);
                            jArr[0] = jArr[0] + file2.length();
                        }
                    }
                }
            }
        }
    }

    private static void walk(File file, int i, Scan scan, String str, long j) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null && i <= 14) {
            int i2 = visited;
            visited = i2 + 1;
            if (i2 <= 400000) {
                for (File file2 : fileArrListFiles) {
                    if (!isLink(file2)) {
                        String name = file2.getName();
                        String lowerCase = name.toLowerCase(Locale.ROOT);
                        if (file2.isDirectory()) {
                            if (i != 0 || !name.equals("Android")) {
                                if (lowerCase.equals(".thumbnails") || lowerCase.equals("lost.dir")) {
                                    long[] jArr = new long[1];
                                    collect(file2, scan.thumbs, jArr, false, j, 0);
                                    scan.thumbB += jArr[0];
                                } else if (lowerCase.startsWith(".trash") || lowerCase.equals(".recycle") || lowerCase.equals("recyclebin")) {
                                    long[] jArr2 = new long[1];
                                    collect(file2, scan.trash, jArr2, true, j, 0);
                                    scan.trashB += jArr2[0];
                                } else {
                                    int i3 = i + 1;
                                    if (i != 0) {
                                        name = str;
                                    }
                                    walk(file2, i3, scan, name, j);
                                }
                            }
                        } else {
                            long length = file2.length();
                            long jLastModified = j - file2.lastModified();
                            if (lowerCase.startsWith(".trashed-") && jLastModified > 604800000) {
                                scan.trash.add(file2);
                                scan.trashB += length;
                            } else if (lowerCase.startsWith("thumbdata")) {
                                scan.thumbs.add(file2);
                                scan.thumbB += length;
                            } else if (ext(lowerCase, TMP_EXT) && jLastModified > DAY) {
                                scan.tmp.add(file2);
                                scan.tmpB += length;
                            } else if (lowerCase.endsWith(".apk") && (str.equalsIgnoreCase("Download") || str.equalsIgnoreCase("Bluetooth"))) {
                                scan.apks.add(file2);
                                scan.apkB += length;
                            }
                        }
                    }
                }
            }
        }
    }

    private static boolean prune(File file, boolean z, boolean z2, int[] iArr, long j) {
        boolean z3;
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            return false;
        }
        boolean z4 = true;
        int length = fileArrListFiles.length;
        int i = 0;
        while (i < length) {
            File file2 = fileArrListFiles[i];
            if (file2.isDirectory() && !isLink(file2)) {
                if (z && protectedTop(file2.getName())) {
                    z3 = false;
                } else {
                    long jLastModified = file2.lastModified();
                    if (prune(file2, false, z2, iArr, j) && j - jLastModified > HOUR) {
                        if (!z2) {
                            file2.delete();
                        }
                        iArr[0] = iArr[0] + 1;
                        z3 = z4;
                    } else {
                        z3 = false;
                    }
                }
            } else {
                z3 = false;
            }
            i++;
            z4 = z3;
        }
        return z4;
    }

    private static long deleteAll(List<File> list) {
        long length = 0;
        Iterator<File> it = list.iterator();
        while (true) {
            long j = length;
            if (it.hasNext()) {
                File next = it.next();
                length = next.delete() ? next.length() + j : j;
            } else {
                return j;
            }
        }
    }

    public static long deleteJunk(Scan scan, boolean[] zArr) {
        long jDeleteAll = zArr[0] ? 0 + deleteAll(scan.tmp) : 0L;
        if (zArr[1]) {
            jDeleteAll += deleteAll(scan.thumbs);
        }
        if (zArr[2]) {
            jDeleteAll += deleteAll(scan.trash);
        }
        long jDeleteAll2 = zArr[4] ? jDeleteAll + deleteAll(scan.apks) : jDeleteAll;
        if (zArr[3]) {
            prune(Environment.getExternalStorageDirectory(), true, false, new int[1], System.currentTimeMillis());
        }
        return jDeleteAll2;
    }

    private static Set<String> runningPkgs() {
        HashSet hashSet = new HashSet();
        try {
            for (String str : ShizukuHelper.exec("ps -A -o NAME 2>/dev/null").split("\n")) {
                String strTrim = str.trim();
                if (strTrim.length() != 0 && !strTrim.equals("NAME")) {
                    int iIndexOf = strTrim.indexOf(58);
                    if (iIndexOf > 0) {
                        strTrim = strTrim.substring(0, iIndexOf);
                    }
                    hashSet.add(strTrim);
                }
            }
        } catch (Throwable th) {
        }
        return hashSet;
    }

    private static int forceStopRunning(Context context) {
        int i;
        try {
            Set<String> setRunningPkgs = runningPkgs();
            StringBuilder sb = new StringBuilder("{ ");
            int i2 = 0;
            for (String str : Boost.cleanTargets(context)) {
                if (setRunningPkgs.isEmpty() || setRunningPkgs.contains(str)) {
                    sb.append("am force-stop ").append(str).append("; ");
                    i = i2 + 1;
                } else {
                    i = i2;
                }
                i2 = i;
            }
            sb.append("am kill-all; } 2>/dev/null");
            ShizukuHelper.exec(sb.toString());
            return i2;
        } catch (Throwable th) {
            return 0;
        }
    }

    public static Deep deepClean(Context context) {
        Deep deep = new Deep();
        deep.shell = ShizukuHelper.state() == 2;
        long jAvailRam = availRam(context);
        if (deep.shell) {
            deep.stopped = forceStopRunning(context);
        }
        Boost.killNow(context, 3);
        deep.ram = Math.max(0L, availRam(context) - jAvailRam);
        long jFreeDisk = freeDisk();
        cleanCaches(context);
        if (hasStorage(context)) {
            deleteJunk(scanJunk(), new boolean[]{true, true, true, true, false});
            deep.junk = true;
        }
        deep.disk = Math.max(0L, freeDisk() - jFreeDisk);
        return deep;
    }
}
