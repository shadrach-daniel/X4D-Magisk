package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes7.dex */
public final class PermsModal {
    private static final int AMBER = -14249;
    private static final int DIM = -1711276033;
    private static final int GREEN = -11337776;

    private PermsModal() {
    }

    private static final class Item {
        final String key;
        final boolean ok;
        final boolean optional;
        final String sub;
        final String title;

        Item(String str, String str2, String str3, boolean z, boolean z2) {
            this.key = str;
            this.title = str2;
            this.sub = str3;
            this.ok = z;
            this.optional = z2;
        }
    }

    private static Set<String> requested(Context context) {
        HashSet hashSet = new HashSet();
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 4096);
            if (packageInfo.requestedPermissions != null) {
                for (int i = 0; i < packageInfo.requestedPermissions.length; i++) {
                    hashSet.add(packageInfo.requestedPermissions[i]);
                }
            }
        } catch (Throwable th) {
        }
        return hashSet;
    }

    private static boolean files(Context context) {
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

    private static boolean notifs(Context context) {
        try {
            return ((NotificationManager) context.getSystemService("notification")).areNotificationsEnabled();
        } catch (Throwable th) {
            return false;
        }
    }

    private static List<Item> items(Context context) {
        boolean zCanRequestPackageInstalls;
        String str;
        ArrayList arrayList = new ArrayList();
        Set<String> setRequested = requested(context);
        arrayList.add(new Item("usage", "Usage access", "Sees which app is on screen so the watchdog knows your game", Caps.usage(context), false));
        if (setRequested.contains("android.permission.SYSTEM_ALERT_WINDOW")) {
            arrayList.add(new Item("overlay", "Display over other apps", "Needed for the Stats overlay", Settings.canDrawOverlays(context), false));
        }
        if (setRequested.contains("android.permission.WRITE_SETTINGS")) {
            arrayList.add(new Item("write", "Modify system settings", "Lets tweaks and refresh rate change system values", Settings.System.canWrite(context), false));
        }
        arrayList.add(new Item("notif", "Notifications", "Shows the watchdog notification", notifs(context), false));
        arrayList.add(new Item("battery", "Battery: unrestricted", "Stops Android from putting the watchdog to sleep", Caps.battery(context), false));
        if (setRequested.contains("android.permission.WRITE_SECURE_SETTINGS")) {
            arrayList.add(new Item("secure", "Secure settings", "Granted once through Shizuku, root or LADB. No phone screen for this one", Caps.secure(context), false));
        }
        if (setRequested.contains("android.permission.DUMP")) {
            arrayList.add(new Item("dump", "System info (DUMP)", "Reads FPS and system state. Granted through Shizuku, root or LADB", context.checkSelfPermission("android.permission.DUMP") == 0, false));
        }
        if (setRequested.contains("android.permission.MANAGE_EXTERNAL_STORAGE")) {
            arrayList.add(new Item("files", "All files access", "Needed to clean junk files", files(context), false));
        }
        if (setRequested.contains("android.permission.REQUEST_INSTALL_PACKAGES")) {
            try {
                zCanRequestPackageInstalls = context.getPackageManager().canRequestPackageInstalls();
            } catch (Throwable th) {
                zCanRequestPackageInstalls = false;
            }
            arrayList.add(new Item("install", "Install unknown apps", "Needed to install modules and updates", zCanRequestPackageInstalls, false));
        }
        int iState = ShizukuHelper.state();
        if (iState == 2) {
            str = "Connected";
        } else {
            str = iState == 1 ? "Shizuku is running, tap to allow this app" : "Not connected. Optional once everything above is granted";
        }
        arrayList.add(new Item("shizuku", "Shizuku, root or LADB", str, iState == 2, true));
        return arrayList;
    }

    public static int missing(Context context) {
        int i;
        int i2 = 0;
        try {
            List<Item> listItems = items(context);
            int i3 = 0;
            while (true) {
                try {
                    i = i2;
                    if (i3 >= listItems.size()) {
                        return i;
                    }
                    i2 = (listItems.get(i3).ok || listItems.get(i3).optional) ? i : i + 1;
                    i3++;
                } catch (Throwable th) {
                    return i;
                }
            }
        } catch (Throwable th2) {
            return 0;
        }
    }

    public static String label(Context context) {
        int iMissing = missing(context);
        return iMissing == 0 ? "Permissions ready" : "Review permissions · " + iMissing + " to allow";
    }

    private static TextView tv(Context context, String str, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        }
        return textView;
    }

    private static void go(Activity activity, Intent intent, Intent intent2) {
        try {
            activity.startActivity(intent);
        } catch (Throwable th) {
            try {
                activity.startActivity(intent2);
            } catch (Throwable th2) {
                Toast.makeText(activity, "Could not open that setting.", 0).show();
            }
        }
    }

    private static Intent pkgIntent(Activity activity, String str) {
        return new Intent(str, Uri.parse("package:" + activity.getPackageName()));
    }

    private static Intent details(Activity activity) {
        return pkgIntent(activity, "android.settings.APPLICATION_DETAILS_SETTINGS");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void open(Activity activity, Item item, Runnable runnable) {
        String str = item.key;
        if (str.equals("usage")) {
            go(activity, pkgIntent(activity, "android.settings.USAGE_ACCESS_SETTINGS"), new Intent("android.settings.USAGE_ACCESS_SETTINGS"));
            return;
        }
        if (str.equals("overlay")) {
            go(activity, pkgIntent(activity, "android.settings.action.MANAGE_OVERLAY_PERMISSION"), details(activity));
            return;
        }
        if (str.equals("write")) {
            go(activity, pkgIntent(activity, "android.settings.action.MANAGE_WRITE_SETTINGS"), details(activity));
            return;
        }
        if (str.equals("notif")) {
            Intent intent = new Intent("android.settings.APP_NOTIFICATION_SETTINGS");
            intent.putExtra("android.provider.extra.APP_PACKAGE", activity.getPackageName());
            go(activity, intent, details(activity));
            return;
        }
        if (str.equals("battery")) {
            go(activity, pkgIntent(activity, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"), new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"));
            return;
        }
        if (str.equals("files")) {
            go(activity, pkgIntent(activity, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"), new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
            return;
        }
        if (str.equals("install")) {
            go(activity, pkgIntent(activity, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"), details(activity));
            return;
        }
        if (str.equals("shizuku")) {
            if (ShizukuHelper.state() == 1) {
                ShizukuHelper.requestPermission();
                return;
            } else {
                ShizukuHelper.openShizuku(activity);
                return;
            }
        }
        if (!item.ok && ShizukuHelper.state() == 2) {
            autoGrant(activity, runnable);
        } else {
            go(activity, details(activity), details(activity));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v2, types: [com.x4d.magisk.PermsModal$1] */
    public static void autoGrant(final Activity activity, final Runnable runnable) {
        Toast.makeText(activity, "Granting what the shell can grant…", 0).show();
        new Thread() { // from class: com.x4d.magisk.PermsModal.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final boolean z;
                final boolean upVar = false;
                try {
                    if (ShizukuHelper.state() != 2) {
                        try {
                            Adb.connect();
                        } catch (Throwable th) {
                        }
                    }
                    z = ShizukuHelper.state() == 2;
                    if (z) {
                        try {
                            upVar = Caps.setup(activity.getApplicationContext());
                        } catch (Throwable th2) {
                        }
                    }
                } catch (Throwable th3) {
                    z = false;
                }
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.PermsModal.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (z) {
                            Toast.makeText(activity, upVar ? "Done. Anything still marked needs you: tap it." : "The shell refused some of it. Tap the rows still marked.", 1).show();
                        } else {
                            Toast.makeText(activity, "No shell yet. Turn on Wireless debugging and tap Reconnect, or start Shizuku.", 1).show();
                            try {
                                ShizukuHelper.openShizuku(activity);
                            } catch (Throwable th4) {
                            }
                        }
                        runnable.run();
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void fill(final Activity activity, final LinearLayout linearLayout) {
        int i;
        String str;
        linearLayout.removeAllViews();
        final Runnable runnable = new Runnable() { // from class: com.x4d.magisk.PermsModal.2
            @Override // java.lang.Runnable
            public void run() {
                PermsModal.fill(activity, linearLayout);
            }
        };
        int iMissing = missing(activity);
        linearLayout.addView(tv(activity, iMissing == 0 ? "All permissions allowed" : iMissing + (iMissing == 1 ? " permission needs you" : " permissions need you"), 19.0f, iMissing == 0 ? GREEN : -14249, true));
        TextView textViewTv = tv(activity, "Tap a row to open its setting on your phone. This list updates when you come back.", 13.0f, DIM, false);
        textViewTv.setPadding(0, UI.dp(activity, 4.0f), 0, UI.dp(activity, 12.0f));
        linearLayout.addView(textViewTv);
        List<Item> listItems = items(activity);
        for (int i2 = 0; i2 < listItems.size(); i2++) {
            final Item item = listItems.get(i2);
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(UI.dp(activity, 12.0f), UI.dp(activity, 10.0f), UI.dp(activity, 12.0f), UI.dp(activity, 10.0f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(UI.dp(activity, 14.0f));
            if (item.ok) {
                i = 441768112;
            } else {
                i = item.optional ? 352321535 : 654297175;
            }
            gradientDrawable.setColor(i);
            linearLayout2.setBackground(gradientDrawable);
            if (item.ok) {
                str = "✓";
            } else {
                str = item.optional ? "–" : "!";
            }
            TextView textViewTv2 = tv(activity, str, 18.0f, item.ok ? GREEN : item.optional ? DIM : -14249, true);
            textViewTv2.setGravity(17);
            linearLayout2.addView(textViewTv2, new LinearLayout.LayoutParams(UI.dp(activity, 28.0f), -2));
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(1);
            linearLayout3.addView(tv(activity, item.title, 15.0f, -1, true));
            linearLayout3.addView(tv(activity, item.sub, 12.0f, DIM, false));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMargins(UI.dp(activity, 8.0f), 0, UI.dp(activity, 8.0f), 0);
            linearLayout2.addView(linearLayout3, layoutParams);
            linearLayout2.addView(tv(activity, "›", 22.0f, DIM, false));
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.PermsModal.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PermsModal.open(activity, item, runnable);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.setMargins(0, 0, 0, UI.dp(activity, 8.0f));
            linearLayout.addView(linearLayout2, layoutParams2);
        }
        TextView textViewTv3 = tv(activity, "Grant automatically (Shizuku, root or LADB)", 14.0f, -1, true);
        textViewTv3.setGravity(17);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(UI.dp(activity, 16.0f));
        gradientDrawable2.setColor(UI.alpha(UI.CYAN, 90));
        textViewTv3.setBackground(gradientDrawable2);
        textViewTv3.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.PermsModal.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PermsModal.autoGrant(activity, runnable);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, UI.dp(activity, 48.0f));
        layoutParams3.setMargins(0, UI.dp(activity, 6.0f), 0, 0);
        linearLayout.addView(textViewTv3, layoutParams3);
    }

    public static void show(final Activity activity) {
        try {
            final LinearLayout linearLayout = new LinearLayout(activity);
            linearLayout.setOrientation(1);
            int iDp = UI.dp(activity, 20.0f);
            linearLayout.setPadding(iDp, UI.dp(activity, 18.0f), iDp, UI.dp(activity, 8.0f));
            fill(activity, linearLayout);
            ScrollView scrollView = new ScrollView(activity);
            scrollView.addView(linearLayout);
            AlertDialog alertDialogCreate = new AlertDialog.Builder(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setView(scrollView).setNegativeButton("Close", (DialogInterface.OnClickListener) null).create();
            alertDialogCreate.show();
            alertDialogCreate.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(new ViewTreeObserver.OnWindowFocusChangeListener() { // from class: com.x4d.magisk.PermsModal.5
                @Override // android.view.ViewTreeObserver.OnWindowFocusChangeListener
                public void onWindowFocusChanged(boolean z) {
                    if (z) {
                        PermsModal.fill(activity, linearLayout);
                    }
                }
            });
        } catch (Throwable th) {
            Toast.makeText(activity, "Could not open the permissions list.", 0).show();
        }
    }
}
