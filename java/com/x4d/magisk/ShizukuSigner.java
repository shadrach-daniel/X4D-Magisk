package com.x4d.magisk;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class ShizukuSigner {
    private static final String SHIZUKU_PERM = "moe.shizuku.manager.permission.API_V23";
    private static final String SHIZUKU_PKG = "moe.shizuku.privileged.api";
    private static final String SHIZUKU_PROVIDER = "rikka.shizuku.ShizukuProvider";
    private static final String[] PM_PERMS = {"android.permission.WRITE_SECURE_SETTINGS", "android.permission.DUMP", "android.permission.READ_LOGS", "android.permission.GET_APP_OPS_STATS", "android.permission.BATTERY_STATS", "android.permission.CHANGE_CONFIGURATION", "android.permission.SET_ANIMATION_SCALE", "android.permission.SET_DEBUG_APP", "android.permission.INTERACT_ACROSS_USERS"};
    private static final String[][] OPS = {new String[]{"android.permission.PACKAGE_USAGE_STATS", "GET_USAGE_STATS", "android:get_usage_stats"}, new String[]{"android.permission.SYSTEM_ALERT_WINDOW", "SYSTEM_ALERT_WINDOW", "android:system_alert_window"}, new String[]{"android.permission.WRITE_SETTINGS", "WRITE_SETTINGS", "android:write_settings"}, new String[]{"android.permission.MANAGE_EXTERNAL_STORAGE", "MANAGE_EXTERNAL_STORAGE", "android:manage_external_storage"}, new String[]{"android.permission.REQUEST_INSTALL_PACKAGES", "REQUEST_INSTALL_PACKAGES", "android:request_install_packages"}};

    public static final class App {
        public String label;
        public final List<String> perms = new ArrayList();
        public String pkg;
        public boolean signed;
        public boolean system;
        public int uid;
        public boolean usesShizuku;

        public boolean canSign() {
            return !this.perms.isEmpty();
        }

        public String shortPerms() {
            StringBuilder sb = new StringBuilder();
            for (String str : this.perms) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append("moe.shizuku.manager.permission.API_V23".equals(str) ? "Shizuku access" : str.substring(str.lastIndexOf(46) + 1));
            }
            return sb.toString();
        }
    }

    private ShizukuSigner() {
    }

    private static boolean ok(String str) {
        return str != null && str.matches("[A-Za-z0-9._]+");
    }

    private static String[] opFor(String str) {
        for (String[] strArr : OPS) {
            if (strArr[0].equals(str)) {
                return strArr;
            }
        }
        return null;
    }

    private static boolean granted(Context context, App app, String str) {
        boolean z;
        try {
            String[] strArrOpFor = opFor(str);
            if (strArrOpFor != null) {
                z = ((AppOpsManager) context.getSystemService("appops")).checkOpNoThrow(strArrOpFor[2], app.uid, app.pkg) == 0;
            } else {
                z = context.getPackageManager().checkPermission(str, app.pkg) == 0;
            }
            return z;
        } catch (Throwable th) {
            return false;
        }
    }

    public static void refreshSigned(Context context, App app) {
        boolean z = false;
        boolean z2 = !app.perms.isEmpty();
        Iterator<String> it = app.perms.iterator();
        while (it.hasNext()) {
            if (!granted(context, app, it.next())) {
                app.signed = z;
            }
        }
        z = z2;
        app.signed = z;
    }

    public static List<App> scan(Context context, boolean z) {
        boolean z2;
        ArrayList arrayList = new ArrayList();
        PackageManager packageManager = context.getPackageManager();
        for (PackageInfo packageInfo : packageManager.getInstalledPackages(4104)) {
            if (!packageInfo.packageName.equals(context.getPackageName()) && !packageInfo.packageName.equals("moe.shizuku.privileged.api") && ok(packageInfo.packageName) && packageInfo.applicationInfo != null) {
                ArrayList arrayList2 = new ArrayList();
                if (packageInfo.requestedPermissions != null) {
                    z2 = false;
                    for (String str : packageInfo.requestedPermissions) {
                        arrayList2.add(str);
                        if ("moe.shizuku.manager.permission.API_V23".equals(str)) {
                            z2 = true;
                        }
                    }
                } else {
                    z2 = false;
                }
                if (packageInfo.providers != null) {
                    for (ProviderInfo providerInfo : packageInfo.providers) {
                        if (SHIZUKU_PROVIDER.equals(providerInfo.name)) {
                            z2 = true;
                        }
                    }
                }
                int i = packageInfo.applicationInfo.flags;
                boolean z3 = (i & 1) != 0 && (i & 128) == 0;
                if (z2 || (z && !z3)) {
                    App app = new App();
                    app.pkg = packageInfo.packageName;
                    app.uid = packageInfo.applicationInfo.uid;
                    app.usesShizuku = z2;
                    app.system = z3;
                    app.label = String.valueOf(packageManager.getApplicationLabel(packageInfo.applicationInfo));
                    if (arrayList2.contains("moe.shizuku.manager.permission.API_V23")) {
                        app.perms.add("moe.shizuku.manager.permission.API_V23");
                    }
                    for (String str2 : PM_PERMS) {
                        if (arrayList2.contains(str2)) {
                            app.perms.add(str2);
                        }
                    }
                    for (String[] strArr : OPS) {
                        if (arrayList2.contains(strArr[0])) {
                            app.perms.add(strArr[0]);
                        }
                    }
                    refreshSigned(context, app);
                    arrayList.add(app);
                }
            }
        }
        Collections.sort(arrayList, new Comparator<App>() { // from class: com.x4d.magisk.ShizukuSigner.1
            @Override // java.util.Comparator
            public int compare(App app2, App app3) {
                return app2.label.compareToIgnoreCase(app3.label);
            }
        });
        return arrayList;
    }

    public static String run(Context context, List<App> list, boolean z) {
        int i = 0;
        if (ShizukuHelper.state() != 2) {
            return "Start Shizuku (or use root) once, then sign. After that it works with Shizuku off.";
        }
        StringBuilder sb = new StringBuilder("{\n");
        int i2 = 0;
        for (App app : list) {
            if (ok(app.pkg)) {
                int i3 = i2;
                for (String str : app.perms) {
                    String[] strArrOpFor = opFor(str);
                    if (strArrOpFor != null) {
                        sb.append("appops set ").append(app.pkg).append(' ').append(strArrOpFor[1]).append(z ? " default" : " allow").append(" >/dev/null 2>&1\n");
                    } else {
                        sb.append("pm ").append(z ? "revoke " : "grant ").append(app.pkg).append(' ').append(str).append(" >/dev/null 2>&1\n");
                    }
                    i3++;
                }
                i2 = i3;
            }
        }
        sb.append("echo done\n} 2>/dev/null");
        try {
            ShizukuHelper.exec(sb.toString());
            for (App app2 : list) {
                refreshSigned(context, app2);
                if (app2.signed != z) {
                    i++;
                }
            }
            if (i == list.size()) {
                return (z ? "Revoked " : "Signed ") + list.size() + (list.size() == 1 ? " app" : " apps") + (z ? "." : ". It keeps its permissions with Shizuku off, even after a restart.");
            }
            return "The system refused some permissions (" + i + "/" + list.size() + " apps changed). Some permissions can't be granted from the shell on this Android version.";
        } catch (Throwable th) {
            return "Couldn't reach the shell. Check that Shizuku (or root) is running.";
        }
    }
}
