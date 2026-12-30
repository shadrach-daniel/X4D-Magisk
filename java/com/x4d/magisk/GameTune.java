package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes14.dex */
public final class GameTune {
    private static final int[] SCALE = {0, 50, 60, 70, 80, 90};
    private static final String[] SCALE_NAME = {"Off", "0.5", "0.6", "0.7", "0.8", "0.9"};
    private static final String[] RENDER_NAME = {"Default", "SkiaGL", "SkiaVK (Vulkan)", "ANGLE"};

    public static boolean tuned(Context context) {
        return Prefs.num(context, "downscale", 0) > 0;
    }

    private static String targets(Context context) {
        StringBuilder sb = new StringBuilder();
        Set<String> setGames = Prefs.games(context);
        if (setGames != null) {
            for (String str : setGames) {
                if (str.matches("[A-Za-z0-9._]+")) {
                    sb.append(str).append(' ');
                }
            }
        }
        return sb.length() > 0 ? sb.toString().trim() : Hz.games(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String scaleCmd(Context context) {
        int iNum = Prefs.num(context, "downscale", 0);
        if (iNum <= 0) {
            return ":";
        }
        String str = "0." + (iNum / 10);
        return "for g in " + targets(context) + "; do pm path $g >/dev/null 2>&1 || continue; device_config put game_overlay $g " + ("mode=2,downscaleFactor=" + str + ":mode=3,downscaleFactor=" + str) + " 2>&1; cmd game mode performance $g >/dev/null 2>&1; done";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String clearScaleCmd(Context context) {
        return "for g in " + Hz.games(context) + " " + targets(context) + "; do device_config delete game_overlay $g >/dev/null 2>&1; cmd game mode standard $g >/dev/null 2>&1; done";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String renderCmd(Context context, int i) {
        if (i == 1) {
            return "settings delete global angle_gl_driver_selection_pkgs >/dev/null 2>&1; settings delete global angle_gl_driver_selection_values >/dev/null 2>&1; setprop debug.hwui.renderer skiagl";
        }
        if (i == 2) {
            return "settings delete global angle_gl_driver_selection_pkgs >/dev/null 2>&1; settings delete global angle_gl_driver_selection_values >/dev/null 2>&1; setprop debug.hwui.renderer skiavk";
        }
        if (i != 3) {
            return "settings delete global angle_gl_driver_selection_pkgs >/dev/null 2>&1; settings delete global angle_gl_driver_selection_values >/dev/null 2>&1; setprop debug.hwui.renderer ''";
        }
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        for (String str : targets(context).split(" ")) {
            if (sb.length() > 0) {
                sb.append(',');
                sb2.append(',');
            }
            sb.append(str);
            sb2.append("angle");
        }
        return "setprop debug.hwui.renderer ''; settings put global angle_gl_driver_selection_pkgs " + ((Object) sb) + "; settings put global angle_gl_driver_selection_values " + ((Object) sb2);
    }

    private static abstract class Job {
        abstract String run() throws Exception;

        private Job() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v0, types: [com.x4d.magisk.GameTune$1] */
    public static void work(final Activity activity, final Job job) {
        new Thread() { // from class: com.x4d.magisk.GameTune.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String strRun;
                try {
                    strRun = ShizukuHelper.state() != 2 ? "Connect LADB or Shizuku first" : job.run();
                } catch (Throwable th) {
                    strRun = "Failed: " + th.getMessage();
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.GameTune.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Toast.makeText(activity, strRun, 1).show();
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void ask(Activity activity, String str, String[] strArr, DialogInterface.OnClickListener onClickListener) {
        new AlertDialog.Builder(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(str).setItems(strArr, onClickListener).show();
    }

    private static TextView row(Activity activity, LinearLayout linearLayout, String str, String str2, String str3, View.OnClickListener onClickListener) {
        try {
            TextView textView = new TextView(activity);
            textView.setTextColor(-4610305);
            textView.setTextSize(14.0f);
            textView.setText(str3 + "  ›");
            Method declaredMethod = activity.getClass().getDeclaredMethod("row", String.class, String.class, Integer.TYPE, View.class);
            declaredMethod.setAccessible(true);
            View view = (View) declaredMethod.invoke(activity, str, str2, -6587393, textView);
            view.setOnClickListener(onClickListener);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = Math.round(8.0f * activity.getResources().getDisplayMetrics().density);
            linearLayout.addView(view, layoutParams);
            return textView;
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    private static String scaleName(Context context) {
        int iNum = Prefs.num(context, "downscale", 0);
        for (int i = 0; i < SCALE.length; i++) {
            if (SCALE[i] == iNum) {
                return SCALE_NAME[i];
            }
        }
        return "Off";
    }

    /* JADX INFO: renamed from: com.x4d.magisk.GameTune$2, reason: invalid class name */
    class AnonymousClass2 implements View.OnClickListener {
        final /* synthetic */ Activity val$a;
        final /* synthetic */ TextView[] val$v;

        AnonymousClass2(Activity activity, TextView[] textViewArr) {
            this.val$a = activity;
            this.val$v = textViewArr;
        }

        /* JADX INFO: renamed from: com.x4d.magisk.GameTune$2$1, reason: invalid class name */
        class AnonymousClass1 implements DialogInterface.OnClickListener {
            AnonymousClass1() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, final int i) {
                if (Build.VERSION.SDK_INT >= 31) {
                    GameTune.work(AnonymousClass2.this.val$a, new Job() { // from class: com.x4d.magisk.GameTune.2.1.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super();
                        }

                        @Override // com.x4d.magisk.GameTune.Job
                        String run() throws Exception {
                            Prefs.setNum(AnonymousClass2.this.val$a, "downscale", GameTune.SCALE[i]);
                            AnonymousClass2.this.val$a.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.GameTune.2.1.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass2.this.val$v[0].setText(GameTune.SCALE_NAME[i] + "  ›");
                                }
                            });
                            String strExec = ShizukuHelper.exec(GameTune.SCALE[i] > 0 ? GameTune.scaleCmd(AnonymousClass2.this.val$a) : GameTune.clearScaleCmd(AnonymousClass2.this.val$a));
                            if (strExec == null || !(strExec.contains("Exception") || strExec.contains("Failed"))) {
                                return GameTune.SCALE[i] > 0 ? "Downscale " + GameTune.SCALE_NAME[i] + " sent. Close and reopen the game." : "Downscale off";
                            }
                            return "The phone refused the downscale setting";
                        }
                    });
                } else {
                    Toast.makeText(AnonymousClass2.this.val$a, "Needs Android 12 or newer", 1).show();
                }
            }
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GameTune.ask(this.val$a, "Downscale Factor", GameTune.SCALE_NAME, new AnonymousClass1());
        }
    }

    public static void downscaleRow(Activity activity, LinearLayout linearLayout) {
        TextView[] textViewArr = new TextView[1];
        textViewArr[0] = row(activity, linearLayout, "Downscale Factor", "Render games at a lower resolution (Android 12+). Reopen the game after changing", scaleName(activity), new AnonymousClass2(activity, textViewArr));
    }

    public static void renderRow(Activity activity, LinearLayout linearLayout) {
        TextView[] textViewArr = new TextView[1];
        textViewArr[0] = row(activity, linearLayout, "Rendering Type", "Graphics backend. Reopen apps after changing; resets on reboot", RENDER_NAME[Math.max(0, Math.min(3, Prefs.num(activity, "render", 0)))], new AnonymousClass3(activity, textViewArr));
    }

    /* JADX INFO: renamed from: com.x4d.magisk.GameTune$3, reason: invalid class name */
    class AnonymousClass3 implements View.OnClickListener {
        final /* synthetic */ Activity val$a;
        final /* synthetic */ TextView[] val$v;

        AnonymousClass3(Activity activity, TextView[] textViewArr) {
            this.val$a = activity;
            this.val$v = textViewArr;
        }

        /* JADX INFO: renamed from: com.x4d.magisk.GameTune$3$1, reason: invalid class name */
        class AnonymousClass1 implements DialogInterface.OnClickListener {
            AnonymousClass1() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, final int i) {
                GameTune.work(AnonymousClass3.this.val$a, new Job() { // from class: com.x4d.magisk.GameTune.3.1.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super();
                    }

                    @Override // com.x4d.magisk.GameTune.Job
                    String run() throws Exception {
                        ShizukuHelper.exec(GameTune.renderCmd(AnonymousClass3.this.val$a, i));
                        Prefs.setNum(AnonymousClass3.this.val$a, "render", i);
                        AnonymousClass3.this.val$a.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.GameTune.3.1.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                AnonymousClass3.this.val$v[0].setText(GameTune.RENDER_NAME[i] + "  ›");
                            }
                        });
                        return "Rendering: " + GameTune.RENDER_NAME[i] + ". Reopen the game.";
                    }
                });
            }
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GameTune.ask(this.val$a, "Rendering Type", GameTune.RENDER_NAME, new AnonymousClass1());
        }
    }

    public static void pickRefresh(final MainActivity mainActivity) {
        final List<Integer> listRates = Boost.rates(mainActivity);
        String[] strArr = new String[listRates.size() + 1];
        strArr[0] = "Auto (restore phone settings)";
        for (int i = 0; i < listRates.size(); i++) {
            strArr[i + 1] = listRates.get(i) + " Hz";
        }
        ask(mainActivity, "Adjust Refresh Rate", strArr, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.GameTune.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                final int iIntValue = i2 == 0 ? 0 : ((Integer) listRates.get(i2 - 1)).intValue();
                Prefs.setNum(mainActivity, "refresh", iIntValue);
                mainActivity.refreshConfig();
                GameTune.work(mainActivity, new Job() { // from class: com.x4d.magisk.GameTune.4.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super();
                    }

                    @Override // com.x4d.magisk.GameTune.Job
                    String run() throws Exception {
                        boolean z = Prefs.num(mainActivity, "forceFps", 0) > 0;
                        if (iIntValue > 0) {
                            Hz.force(mainActivity, iIntValue);
                        } else if (z) {
                            Hz.release(mainActivity);
                        }
                        Prefs.setNum(mainActivity, "forceFps", iIntValue);
                        ShizukuHelper.exec(GameTune.scaleCmd(mainActivity));
                        return iIntValue > 0 ? "Refresh rate set to " + iIntValue + " Hz" : "Refresh rate back to Auto";
                    }
                });
            }
        });
    }

    public static void launch(final Activity activity) {
        final int iNum = Prefs.num(activity, "forceFps", 0);
        final int iNum2 = Prefs.num(activity, "render", 0);
        if (iNum > 0 || iNum2 > 0 || tuned(activity)) {
            if (iNum > 0) {
                Prefs.setNum(activity, "refresh", iNum);
            }
            work(activity, new Job() { // from class: com.x4d.magisk.GameTune.5
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super();
                }

                @Override // com.x4d.magisk.GameTune.Job
                String run() throws Exception {
                    if (iNum > 0) {
                        Hz.force(activity, iNum);
                    }
                    if (iNum2 > 0) {
                        ShizukuHelper.exec(GameTune.renderCmd(activity, iNum2));
                    }
                    ShizukuHelper.exec(GameTune.scaleCmd(activity));
                    return "Game settings re-applied";
                }
            });
        }
    }
}
