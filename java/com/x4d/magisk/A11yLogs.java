package com.x4d.magisk;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.provider.Settings;
import android.view.accessibility.AccessibilityManager;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;

/* JADX INFO: loaded from: classes10.dex */
public final class A11yLogs {
    private static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final int THEME = 16974545;

    private static List<String> read(String str) {
        ArrayList arrayList = new ArrayList();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(new File(DIR, str)), "UTF-8"));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    arrayList.add(line);
                } catch (Throwable th) {
                    bufferedReader.close();
                    throw th;
                }
            }
            bufferedReader.close();
        } catch (Throwable th2) {
        }
        return arrayList;
    }

    private static List<String> watched() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator<String> it = read("a11y-watch.txt").iterator();
        while (it.hasNext()) {
            String strTrim = it.next().trim();
            if (strTrim.length() != 0 && !strTrim.startsWith("#")) {
                String strSubstring = strTrim.split("\\s+")[0];
                if (strSubstring.indexOf(61) < 0 && strSubstring.indexOf(46) > 0) {
                    int iIndexOf = strSubstring.indexOf(47);
                    if (iIndexOf > 0) {
                        strSubstring = strSubstring.substring(0, iIndexOf);
                    }
                    linkedHashSet.add(strSubstring);
                }
            }
        }
        return new ArrayList(linkedHashSet);
    }

    private static String label(Activity activity, String str) {
        try {
            PackageManager packageManager = activity.getPackageManager();
            return packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0)).toString();
        } catch (Throwable th) {
            return str;
        }
    }

    private static boolean mentions(String str, String str2) {
        int iIndexOf = str.indexOf(str2);
        while (iIndexOf >= 0) {
            int length = iIndexOf + str2.length();
            boolean z = iIndexOf == 0 || " :".indexOf(str.charAt(iIndexOf + (-1))) >= 0;
            boolean z2 = length == str.length() || "/ :,".indexOf(str.charAt(length)) >= 0;
            if (z && z2) {
                return true;
            }
            iIndexOf = str.indexOf(str2, iIndexOf + 1);
        }
        return false;
    }

    public static void open(final Activity activity) {
        try {
            final List<String> listWatched = watched();
            String[] strArr = new String[listWatched.size() + 1];
            strArr[0] = "All apps (full log)";
            for (int i = 0; i < listWatched.size(); i++) {
                strArr[i + 1] = label(activity, listWatched.get(i)) + "\n" + listWatched.get(i);
            }
            new AlertDialog.Builder(activity, 16974545).setTitle("Logs").setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.A11yLogs.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    A11yLogs.show(activity, i2 == 0 ? null : (String) listWatched.get(i2 - 1));
                }
            }).setNegativeButton("Close", (DialogInterface.OnClickListener) null).show();
        } catch (Throwable th) {
            show(activity, null);
        }
    }

    private static String status(Activity activity, String str) {
        boolean z;
        try {
            Iterator<AccessibilityServiceInfo> it = ((AccessibilityManager) activity.getSystemService("accessibility")).getInstalledAccessibilityServiceList().iterator();
            z = false;
            while (it.hasNext()) {
                try {
                    z = it.next().getResolveInfo().serviceInfo.packageName.equals(str) ? true : z;
                } catch (Throwable th) {
                }
            }
        } catch (Throwable th2) {
            z = false;
        }
        if (!z) {
            return "No accessibility service found for this app, so there is nothing to repair.";
        }
        String string = Settings.Secure.getString(activity.getContentResolver(), "enabled_accessibility_services");
        return "Accessibility now: " + (string != null && new StringBuilder().append(":").append(string).toString().contains(new StringBuilder().append(":").append(str).append("/").toString()) ? "ON" : "OFF");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void show(final Activity activity, final String str) {
        try {
            ArrayList arrayList = new ArrayList();
            for (String str2 : read("a11y-watchdog.log")) {
                if (str == null || mentions(str2, str)) {
                    arrayList.add(str2);
                }
            }
            StringBuilder sb = new StringBuilder();
            if (str != null) {
                sb.append(status(activity, str)).append("\n\n");
            }
            if (arrayList.isEmpty()) {
                sb.append("No log entries yet. They appear while the watchdog is switched on.");
            }
            for (int size = arrayList.size() - 1; size >= Math.max(0, arrayList.size() - 100); size--) {
                sb.append((String) arrayList.get(size)).append("\n\n");
            }
            float f = activity.getResources().getDisplayMetrics().density;
            TextView textView = new TextView(activity);
            textView.setText(sb.toString());
            textView.setTextSize(11.0f);
            textView.setTypeface(Typeface.MONOSPACE);
            textView.setTextIsSelectable(true);
            textView.setPadding((int) (16.0f * f), (int) (8.0f * f), (int) (16.0f * f), (int) (f * 8.0f));
            ScrollView scrollView = new ScrollView(activity);
            scrollView.addView(textView);
            new AlertDialog.Builder(activity, 16974545).setTitle(str == null ? "All apps" : label(activity, str)).setView(scrollView).setPositiveButton("Close", (DialogInterface.OnClickListener) null).setNeutralButton("Refresh", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.A11yLogs.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    A11yLogs.show(activity, str);
                }
            }).setNegativeButton("Back", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.A11yLogs.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    A11yLogs.open(activity);
                }
            }).show();
        } catch (Throwable th) {
        }
    }
}
