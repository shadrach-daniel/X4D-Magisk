package com.x4d.magisk;

import android.app.Activity;
import android.provider.Settings;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/* JADX INFO: loaded from: classes7.dex */
public final class WirelessRow {
    private WirelessRow() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isOn(Activity activity) {
        return Settings.Global.getInt(activity.getContentResolver(), "adb_wifi_enabled", 0) == 1;
    }

    public static void add(final Activity activity, ViewGroup viewGroup) {
        float f = activity.getResources().getDisplayMetrics().density;
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, (int) (f * 14.0f), 0, 0);
        TextView textView = new TextView(activity);
        textView.setText("Wireless debugging");
        textView.setTextSize(15.0f);
        textView.setTextColor(-1);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final Toggle toggle = new Toggle(activity, UI.AMBER);
        linearLayout.addView(toggle, new LinearLayout.LayoutParams(-2, -2));
        viewGroup.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        final Runnable runnable = new Runnable() { // from class: com.x4d.magisk.WirelessRow.1
            @Override // java.lang.Runnable
            public void run() {
                toggle.setChecked(WirelessRow.isOn(activity), false);
            }
        };
        runnable.run();
        toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.WirelessRow.2
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                if (!DevAuto.can(activity)) {
                    Toast.makeText(activity, "Permission needed first. Tap Set up permissions.", 1).show();
                } else {
                    try {
                        DevAuto.manualOff = !z;
                        Settings.Global.putInt(activity.getContentResolver(), "adb_wifi_enabled", z ? 1 : 0);
                        if (z) {
                            Toast.makeText(activity, "Stays on only while connected to Wi-Fi.", 0).show();
                        }
                    } catch (Exception e) {
                        Toast.makeText(activity, "Failed: " + e.getMessage(), 1).show();
                    }
                }
                toggle.postDelayed(runnable, 1500L);
            }
        });
    }
}
