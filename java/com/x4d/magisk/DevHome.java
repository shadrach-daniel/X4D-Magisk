package com.x4d.magisk;

import android.app.Activity;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/* JADX INFO: loaded from: classes5.dex */
public final class DevHome {
    private static final int AMBER = -14249;
    private static final int DIM = -1711276033;
    private static final int GREEN = -11337776;
    private static final int LABEL = -855638017;

    private DevHome() {
    }

    private static TextView tv(Activity activity, String str, float f, int i, boolean z) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        }
        return textView;
    }

    private static LinearLayout line(Activity activity, String str, TextView textView) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setGravity(16);
        linearLayout.addView(tv(activity, str, 14.0f, LABEL, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(textView);
        return linearLayout;
    }

    public static void addTo(final Activity activity, LinearLayout linearLayout) {
        try {
            final Handler handler = new Handler(Looper.getMainLooper());
            int iDp = UI.dp(activity, 18.0f);
            GlassLayout glassLayout = new GlassLayout(activity, 24.0f, -14249);
            glassLayout.setCalm(true);
            glassLayout.setOrientation(1);
            glassLayout.setPadding(iDp, UI.dp(activity, 16.0f), iDp, UI.dp(activity, 16.0f));
            glassLayout.addView(tv(activity, "Developer options", 18.0f, -14249, true));
            final TextView textViewTv = tv(activity, "", 14.0f, -1, true);
            final TextView textViewTv2 = tv(activity, "", 14.0f, -1, true);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(0, UI.dp(activity, 10.0f), 0, UI.dp(activity, 8.0f));
            glassLayout.addView(line(activity, "Developer options", textViewTv), layoutParams);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.setMargins(0, 0, 0, UI.dp(activity, 12.0f));
            glassLayout.addView(line(activity, "Wireless debugging", textViewTv2), layoutParams2);
            TextView textViewTv3 = tv(activity, "Local ADB and Shizuku keep working with Developer options off, as long as they are already connected. A restart ends that: turn it back on and open the app on Wi-Fi once.", 12.0f, DIM, false);
            textViewTv3.setPadding(0, 0, 0, UI.dp(activity, 12.0f));
            glassLayout.addView(textViewTv3);
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setGravity(16);
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(1);
            linearLayout3.addView(tv(activity, "Developer options", 15.0f, -1, true));
            final TextView textViewTv4 = tv(activity, "", 12.0f, DIM, false);
            textViewTv4.setPadding(0, UI.dp(activity, 2.0f), 0, 0);
            linearLayout3.addView(textViewTv4);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            final Toggle toggle = new Toggle(activity, -14249);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.setMargins(UI.dp(activity, 10.0f), 0, 0, 0);
            linearLayout2.addView(toggle, layoutParams3);
            glassLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
            WirelessRow.add(activity, glassLayout);
            TextView textViewTv5 = tv(activity, "Open Developer options", 14.0f, -1, true);
            textViewTv5.setGravity(17);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(UI.dp(activity, 16.0f));
            gradientDrawable.setColor(UI.alpha(-14249, 70));
            textViewTv5.setBackground(gradientDrawable);
            textViewTv5.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.DevHome.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    DevAuto.openSettings(activity);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, UI.dp(activity, 48.0f));
            layoutParams4.setMargins(0, UI.dp(activity, 14.0f), 0, 0);
            glassLayout.addView(textViewTv5, layoutParams4);
            final Runnable[] runnableArr = {runnable};
            final Runnable runnable = new Runnable() { // from class: com.x4d.magisk.DevHome.2
                @Override // java.lang.Runnable
                public void run() {
                    boolean zWifiOn;
                    int i = DevHome.GREEN;
                    try {
                        boolean zCan = DevAuto.can(activity);
                        boolean zDevOn = DevAuto.devOn(activity);
                        boolean zUsbOn = DevAuto.usbOn(activity);
                        boolean zWifiOn2 = DevAuto.wifiOn(activity);
                        boolean yVar = Adb.ready();
                        if (!zCan || zDevOn || DevAuto.manualOff || !Prefs.bool(activity, "devAuto", false)) {
                            zWifiOn = zWifiOn2;
                        } else {
                            DevAuto.enable(activity);
                            zDevOn = DevAuto.devOn(activity);
                            zUsbOn = DevAuto.usbOn(activity);
                            zWifiOn = DevAuto.wifiOn(activity);
                        }
                        textViewTv.setText(zDevOn ? "ON" : "OFF");
                        TextView textView = textViewTv;
                        if (!zDevOn) {
                            i = -14249;
                        }
                        textView.setTextColor(i);
                        if (yVar) {
                            textViewTv2.setText("Connected");
                            textViewTv2.setTextColor(DevHome.GREEN);
                        } else if (zWifiOn) {
                            textViewTv2.setText("On, not connected");
                            textViewTv2.setTextColor(-14249);
                        } else {
                            textViewTv2.setText("Off");
                            textViewTv2.setTextColor(DevHome.DIM);
                        }
                        toggle.setChecked(zDevOn, false);
                        if (!zCan) {
                            textViewTv4.setText("Needs a one-time permission. Flip the switch to grant it.");
                        } else if (!zDevOn) {
                            textViewTv4.setText("Detected off. Flip to turn it on.");
                        } else if (zUsbOn) {
                            textViewTv4.setText("Flip off to hide Developer options. ADB and Shizuku keep running.");
                        } else {
                            textViewTv4.setText("Developer options is on, but USB debugging is off.");
                        }
                    } catch (Throwable th) {
                    }
                    handler.postDelayed(runnableArr[0], 2500L);
                }
            };
            toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.DevHome.3
                @Override // com.x4d.magisk.Toggle.Listener
                public void onChanged(boolean z) {
                    if (!DevAuto.can(activity)) {
                        if (z) {
                            DevAuto.grant(activity, new DevAuto.Done() { // from class: com.x4d.magisk.DevHome.3.1
                                @Override // com.x4d.magisk.DevAuto.Done
                                public void done(boolean z2, String str) {
                                    if (z2) {
                                        DevAuto.manualOff = false;
                                        DevAuto.enable(activity);
                                        Toast.makeText(activity, "Developer options switched on.", 0).show();
                                    } else {
                                        toggle.setChecked(false, true);
                                        Toast.makeText(activity, "Could not grant the permission. Connect LADB or start Shizuku first.", 1).show();
                                    }
                                }
                            });
                        }
                    } else if (z) {
                        DevAuto.manualOff = false;
                        DevAuto.enable(activity);
                    } else {
                        DevAuto.manualOff = true;
                        DevAuto.disableMaster(activity);
                        Toast.makeText(activity, "Developer options off. Local ADB and Shizuku keep running.", 1).show();
                    }
                }
            });
            glassLayout.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.x4d.magisk.DevHome.4
                @Override // android.view.View.OnAttachStateChangeListener
                public void onViewAttachedToWindow(View view) {
                    handler.removeCallbacks(runnable);
                    handler.post(runnable);
                }

                @Override // android.view.View.OnAttachStateChangeListener
                public void onViewDetachedFromWindow(View view) {
                    handler.removeCallbacks(runnable);
                }
            });
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.setMargins(0, 0, 0, UI.dp(activity, 12.0f));
            linearLayout.addView(glassLayout, layoutParams5);
        } catch (Throwable th) {
        }
    }
}
