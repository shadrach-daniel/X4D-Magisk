package com.x4d.magisk;

import android.app.Activity;
import android.provider.Settings;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/* JADX INFO: loaded from: classes7.dex */
public final class DevCard {
    private static final String START_SHIZUKU = "p=$(pm path moe.shizuku.privileged.api | head -n1 | cut -d: -f2); [ -n \"$p\" ] || exit 0; f=$(ls ${p%/*}/lib/*/libshizuku.so 2>/dev/null | head -n1); if [ -n \"$f\" ]; then $f; else sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh; fi";

    private DevCard() {
    }

    public static void add(final Activity activity, LinearLayout linearLayout) {
        final TextView textView = new TextView(activity);
        textView.setTextColor(-1);
        textView.setTextSize(14.0f);
        textView.setPadding(0, 24, 0, 24);
        linearLayout.addView(textView);
        show(activity, textView);
        String[] strArr = {"On Developer", "Off Developer", "On Wireless", "Off Wireless", "On LADB & SHIZUKU", "Off LADB & SHIZUKU"};
        for (final int i = 0; i < strArr.length; i++) {
            Glass.button(activity, linearLayout, strArr[i], new View.OnClickListener() { // from class: com.x4d.magisk.DevCard.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    DevCard.run(activity, i, textView);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean get(Activity activity, String str) {
        return Settings.Global.getInt(activity.getContentResolver(), str, 0) == 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void put(Activity activity, String str, int i) {
        Settings.Global.putInt(activity.getContentResolver(), str, i);
    }

    private static String word(boolean z) {
        return z ? "ON" : "OFF";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void show(Activity activity, TextView textView) {
        textView.setText("Developer: " + word(get(activity, "development_settings_enabled")) + "   USB debugging: " + word(get(activity, "adb_enabled")) + "   Wireless: " + word(get(activity, "adb_wifi_enabled")));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v0, types: [com.x4d.magisk.DevCard$2] */
    public static void run(final Activity activity, final int i, final TextView textView) {
        ConnCard.devCardAction(i);
        new Thread() { // from class: com.x4d.magisk.DevCard.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String str;
                try {
                    if (!DevAuto.can(activity) && ShizukuHelper.state() == 2) {
                        ShizukuHelper.exec("pm grant " + activity.getPackageName() + " android.permission.WRITE_SECURE_SETTINGS");
                    }
                    if (!DevAuto.can(activity)) {
                        str = "Permission needed once: turn on Wireless debugging and tap Reconnect, then try again.";
                    } else if (i == 0) {
                        DevCard.put(activity, "development_settings_enabled", 1);
                        str = "Developer on.";
                    } else if (i == 1) {
                        DevCard.put(activity, "development_settings_enabled", 0);
                        str = "Developer off.";
                    } else if (i == 2 || i == 3) {
                        DevAuto.manualOff = i == 3;
                        DevCard.put(activity, "adb_wifi_enabled", i != 2 ? 0 : 1);
                        Thread.sleep(1500L);
                        if (i == 3) {
                            str = "Wireless debugging off.";
                        } else {
                            str = DevCard.get(activity, "adb_wifi_enabled") ? "Wireless debugging on." : "Join Wi-Fi first.";
                        }
                    } else if (i == 4) {
                        DevAuto.manualOff = false;
                        DevCard.put(activity, "development_settings_enabled", 1);
                        DevCard.put(activity, "adb_enabled", 1);
                        DevCard.put(activity, "adb_wifi_enabled", 1);
                        Thread.sleep(4000L);
                        boolean z = Adb.ready() || Adb.connect();
                        if (z || ShizukuHelper.state() == 2) {
                            ShizukuHelper.exec("( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )");
                        }
                        str = z ? "LADB connected, Shizuku started if installed." : "Debugging on. Join Wi-Fi and tap Reconnect.";
                    } else {
                        DevAuto.manualOff = true;
                        DevCard.put(activity, "adb_wifi_enabled", 0);
                        DevCard.put(activity, "adb_enabled", 0);
                        str = "LADB and Shizuku off.";
                    }
                } catch (Exception e) {
                    str = "Failed: " + e.getMessage();
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.DevCard.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        DevCard.show(activity, textView);
                        Toast.makeText(activity, str, 1).show();
                    }
                });
            }
        }.start();
    }
}
