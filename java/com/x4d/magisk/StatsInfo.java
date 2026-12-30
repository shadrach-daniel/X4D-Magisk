package com.x4d.magisk;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.view.ContextThemeWrapper;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import java.util.Locale;

/* JADX INFO: loaded from: classes18.dex */
public final class StatsInfo {
    private static final String[] KEYS = {"hz", "fps", "temp", "pwr", "ramp", "rams"};
    private static final String[] NAMES = {"Display refresh rate (Hz)", "App FPS", "Temperature", "Power (watts)", "RAM percentage", "RAM size (GB)"};

    private static boolean on(Context context, String str) {
        return context.getSharedPreferences("stats", 0).getBoolean(str, true);
    }

    public static int mode(Context context) {
        if (on(context, "fps")) {
            return on(context, "hz") ? 0 : 2;
        }
        return 1;
    }

    public static void pick(final Activity activity) {
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert);
        LinearLayout linearLayout = new LinearLayout(contextThemeWrapper);
        linearLayout.setOrientation(1);
        float f = activity.getResources().getDisplayMetrics().density;
        linearLayout.setPadding((int) (24.0f * f), (int) (8.0f * f), (int) (24.0f * f), 0);
        for (int i = 0; i < KEYS.length; i++) {
            final String str = KEYS[i];
            Switch r5 = new Switch(contextThemeWrapper);
            r5.setText(NAMES[i]);
            r5.setTextSize(16.0f);
            r5.setMinHeight((int) (48.0f * f));
            r5.setChecked(on(activity, str));
            r5.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.x4d.magisk.StatsInfo.1
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    activity.getSharedPreferences("stats", 0).edit().putBoolean(str, z).apply();
                }
            });
            linearLayout.addView(r5, new LinearLayout.LayoutParams(-1, -2));
        }
        ScrollView scrollView = new ScrollView(contextThemeWrapper);
        scrollView.addView(linearLayout);
        new AlertDialog.Builder(contextThemeWrapper).setTitle("Show in overlay").setView(scrollView).setPositiveButton("Done", (DialogInterface.OnClickListener) null).show();
    }

    private static void line(SpannableStringBuilder spannableStringBuilder, String str, String str2) {
        if (spannableStringBuilder.length() > 0) {
            spannableStringBuilder.append("\n");
        }
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) str);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-1275068417), length, spannableStringBuilder.length(), 33);
        int length2 = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) str2);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-1), length2, spannableStringBuilder.length(), 33);
        spannableStringBuilder.setSpan(new StyleSpan(1), length2, spannableStringBuilder.length(), 33);
    }

    public static void append(Context context, SpannableStringBuilder spannableStringBuilder) {
        if (!on(context, "hz") && !on(context, "fps")) {
            spannableStringBuilder.clear();
        }
        try {
            Intent intentRegisterReceiver = context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
            int intExtra = intentRegisterReceiver.getIntExtra("temperature", 0);
            int intExtra2 = intentRegisterReceiver.getIntExtra("voltage", 0);
            int intExtra3 = intentRegisterReceiver.getIntExtra("status", 1);
            if (on(context, "temp")) {
                line(spannableStringBuilder, "TEMP ", intExtra > 0 ? String.format(Locale.US, "%.1f°C", Float.valueOf(intExtra / 10.0f)) : "—");
            }
            long longProperty = ((BatteryManager) context.getSystemService("batterymanager")).getLongProperty(2);
            String str = "—";
            if (longProperty != Long.MIN_VALUE && longProperty != 0 && intExtra2 > 0) {
                double dAbs = Math.abs(longProperty);
                str = String.format(Locale.US, "%.1f W", Double.valueOf(((dAbs / (dAbs < 20000.0d ? 1000.0d : 1000000.0d)) * ((double) intExtra2)) / 1000.0d));
            }
            if (on(context, "pwr")) {
                if (intExtra3 == 2) {
                    line(spannableStringBuilder, "CHG ", "+" + str);
                } else if (intExtra3 == 5) {
                    line(spannableStringBuilder, "PWR ", str + " (full)");
                } else {
                    line(spannableStringBuilder, "PWR ", str);
                }
            }
        } catch (Throwable th) {
        }
        try {
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            ((ActivityManager) context.getSystemService("activity")).getMemoryInfo(memoryInfo);
            long j = memoryInfo.totalMem - memoryInfo.availMem;
            String str2 = on(context, "rams") ? String.format(Locale.US, "%.1f/%.1f GB", Double.valueOf(j / 1.073741824E9d), Double.valueOf(memoryInfo.totalMem / 1.073741824E9d)) : "";
            if (on(context, "ramp")) {
                str2 = str2 + (str2.length() > 0 ? " " : "") + Math.round((j * 100.0d) / memoryInfo.totalMem) + "%";
            }
            if (str2.length() > 0) {
                line(spannableStringBuilder, "RAM ", str2);
            }
        } catch (Throwable th2) {
        }
        if (spannableStringBuilder.length() == 0) {
            spannableStringBuilder.append("Stats off");
        }
    }
}
