package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.ResolveInfo;
import android.hardware.display.DisplayManager;
import android.view.Display;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Iterator;

/* JADX INFO: loaded from: classes5.dex */
public final class Hz {
    private static final String STOP = "kill $(cat /data/local/tmp/x4dhz.pid 2>/dev/null) 2>/dev/null\n";
    private static final String[][] KEYS = {new String[]{"global", "low_power", "=0"}, new String[]{"secure", "user_refresh_rate", "i"}, new String[]{"secure", "miui_refresh_rate", "i"}, new String[]{"system", "min_frame_rate", "i"}, new String[]{"system", "max_frame_rate", "i"}, new String[]{"system", "tran_refresh_mode", "i"}, new String[]{"system", "last_tran_refresh_mode_in_refresh_setting", "i"}, new String[]{"global", "min_fps", "i"}, new String[]{"global", "max_fps", "i"}, new String[]{"system", "tran_need_recovery_refresh_mode", "i"}, new String[]{"system", "display_min_refresh_rate", "i"}, new String[]{"system", "min_refresh_rate", "i"}, new String[]{"system", "max_refresh_rate", "i"}, new String[]{"system", "peak_refresh_rate", "i"}, new String[]{"secure", "refresh_rate_mode", "i"}, new String[]{"system", "user_refresh_rate", "i"}, new String[]{"system", "thermal_limit_refresh_rate", "i"}, new String[]{"system", "NV_FPSLIMIT", "i"}, new String[]{"system", "fps.limit.is.now", "=locked"}, new String[]{"system", "power.dfps.level", "=0"}, new String[]{"system", "disable_idle_fps", "=true"}, new String[]{"system", "disable_idle_fps.threshold", "=1"}, new String[]{"system", "fps.idle_control", "=false"}, new String[]{"system", "metadata_dynfps.disabel", "=1"}, new String[]{"system", "enable_dpps_dynamic_fps", "=0"}, new String[]{"system", "display.disable_dynamic_fps", "=1"}, new String[]{"system", "display.disable_metadata_dynamic_fps", "=1"}, new String[]{"system", "display.low_framerate_limit", "i"}, new String[]{"system", "display.defer_fps_frame_count", "=2"}, new String[]{"system", "display.refresh_rate", "i"}, new String[]{"system", "display.large_comp_hint_fps", "i"}, new String[]{"system", "display.enable_pref_hint_for_low_fps", "=1"}, new String[]{"system", "display.enable_optimal_refresh_rate", "=1"}, new String[]{"system", "display.enable_idle_content_fps_hint", "=0"}, new String[]{"system", "display.refresh_rate_changeable", "=0"}, new String[]{"system", "display.disable_mitigated_fps", "=1"}, new String[]{"system", "display.idle_time", "=0"}, new String[]{"system", "display.idle_time_inactive", "=0"}, new String[]{"global", "dfps.enable", "=false"}, new String[]{"global", "smart_dfps.enable", "=false"}, new String[]{"global", "fps.switch.thermal", "=false"}, new String[]{"global", "fps.switch.default", "=false"}, new String[]{"global", "smart_dfps.idle_fps", "i"}, new String[]{"global", "display.idle_default_fps", "i"}, new String[]{"global", "smart_dfps.app_switch_fps", "i"}, new String[]{"global", "display.fod_monitor_default_fps", "i"}, new String[]{"global", "tran_refresh_rate_video_detector.support", "=0"}, new String[]{"global", "tran_default_auto_refresh.support", "=0"}, new String[]{"global", "tran_default_refresh_mode", "i"}, new String[]{"global", "tran_low_battery_60hz_refresh_rate.support", "=0"}, new String[]{"global", "tran_90hz_refresh_rate.not_support", "=0"}, new String[]{"system", "surfaceflinger.idle_reduce_framerate_enable", "=false"}, new String[]{"global", "tran_custom_refresh_rate_config.support", "=1"}, new String[]{"global", "transsion.frame_override.support", "=0"}, new String[]{"global", "transsion.tran_refresh_rate.support", "=0"}, new String[]{"global", "refresh_rate_mode", "=1"}, new String[]{"global", "refresh_rate_switching_type", "=1"}, new String[]{"global", "refresh_rate_force_high", "=1"}, new String[]{"global", "surface_flinger.use_content_detection_for_refresh_rate", "=false"}, new String[]{"global", "media.recorder-max-base-layer-fps", "i"}, new String[]{"global", "vendor.fps.switch.default", "=true"}, new String[]{"system", "vendor.disable_idle_fps", "=true"}, new String[]{"global", "vendor.display.default_fps", "i"}, new String[]{"system", "vendor.display.idle_default_fps", "i"}, new String[]{"system", "vendor.display.enable_optimize_refresh", "=1"}, new String[]{"system", "vendor.display.video_or_camera_fps.support", "=true"}, new String[]{"system", "game_driver_min_frame_rate", "i"}, new String[]{"system", "game_driver_max_frame_rate", "i"}, new String[]{"system", "game_driver_power_saving_mode", "=0"}, new String[]{"system", "game_driver_frame_skip_enable", "=0"}, new String[]{"system", "game_driver_vsync_enable", "=0"}, new String[]{"system", "game_driver_gpu_mode", "=1"}, new String[]{"system", "game_driver_fps_limit", "i"}, new String[]{"global", "refresh.active", "=1"}, new String[]{"system", "fps_limit", "i"}, new String[]{"system", "max_refresh_rate_for_ui", "i"}, new String[]{"system", "hwui_refresh_rate", "i"}, new String[]{"system", "display_refresh_rate", "i"}, new String[]{"system", "max_refresh_rate_for_gaming", "i"}, new String[]{"system", "fstb_target_fps_margin_high_fps", "=20"}, new String[]{"system", "fstb_target_fps_margin_low_fps", "=20"}, new String[]{"system", "gcc_fps_margin", "=10"}, new String[]{"system", "tran_low_battery_60hz_refresh_rate.support", "=0"}, new String[]{"system", "vendor.display.refresh_rate", "i"}};
    private static final String[][] PROPS = {new String[]{"debug.sf.frame_rate_multiple_threshold", "%N"}, new String[]{"debug.sf.log_expensive_rendering", "true"}, new String[]{"debug.sf.scroll_boost_refreshrate", "%N"}, new String[]{"debug.sf.touch_boost_refreshrate", "%N"}, new String[]{"debug.sf.high_speed_scroll_factor", "25"}, new String[]{"debug.sf.enable_refresh_rate_restriction_for_app_switch", "1"}, new String[]{"debug.mediatek_high_frame_rate_multiple_display_mode", "0"}, new String[]{"debug.mediatek_high_frame_rate_sf_set_big_core_fps_threshold", "%N"}, new String[]{"debug.sys.display.fps", "%N"}, new String[]{"debug.sys.display_refresh_rate", "%N"}, new String[]{"debug.sys.display.refresh_rate", "%N"}, new String[]{"debug.sys.game.minfps", "%N"}, new String[]{"debug.sys.game.maxfps", "%N"}, new String[]{"debug.sys.game.minframerate", "%N"}, new String[]{"debug.sys.game.maxframerate", "%N"}, new String[]{"debug.sys.min_refresh_rate", "%N"}, new String[]{"debug.sys.max_refresh_rate", "%N"}, new String[]{"debug.sys.peak_refresh_rate", "%N"}, new String[]{"debug.sys.sf.fps", "%N"}, new String[]{"debug.sys.smartfps", "1"}, new String[]{"debug.sys.display.min_refresh_rate", "%N"}, new String[]{"debug.sys.vsync_optimization_enable", "false"}, new String[]{"debug.sys.hwui.dyn_vsync", "0"}, new String[]{"debug.sys.vsync", "false"}, new String[]{"debug.sys.hwui.fps_mode", "1"}, new String[]{"debug.sys.first.frame.accelerates", "true"}, new String[]{"debug.sys.fps_unlock_allowed", "%N"}, new String[]{"debug.sys.display.max_fps", "%N"}, new String[]{"debug.sys.video.max.fps", "%N"}, new String[]{"debug.sys.surfaceflinger.idle_reduce_framerate_enable", "false"}, new String[]{"sys.display.fps", "%N"}, new String[]{"sys.display_refresh_rate", "%N"}, new String[]{"sys.display.refresh_rate", "%N"}, new String[]{"sys.game.minfps", "%N"}, new String[]{"sys.game.maxfps", "%N"}, new String[]{"sys.game.minframerate", "%N"}, new String[]{"sys.game.maxframerate", "%N"}, new String[]{"sys.min_refresh_rate", "%N"}, new String[]{"sys.max_refresh_rate", "%N"}, new String[]{"sys.peak_refresh_rate", "%N"}, new String[]{"sys.sf.fps", "%N"}, new String[]{"sys.smartfps", "1"}, new String[]{"sys.display.min_refresh_rate", "%N"}, new String[]{"sys.vsync_optimization_enable", "false"}, new String[]{"sys.hwui.dyn_vsync", "0"}, new String[]{"sys.vsync", "false"}, new String[]{"sys.hwui.fps_mode", "1"}, new String[]{"sys.first.frame.accelerates", "true"}, new String[]{"sys.fps_unlock_allowed", "%N"}, new String[]{"sys.display.max_fps", "%N"}, new String[]{"sys.video.max.fps", "%N"}, new String[]{"sys.surfaceflinger.idle_reduce_framerate_enable", "false"}, new String[]{"debug.hwui.refresh_rate", "%N"}, new String[]{"debug.sf.perf_mode", "1"}, new String[]{"debug.sf.set_idle_timer_ms", "500"}, new String[]{"debug.sf.latch_unsignaled", "1"}, new String[]{"debug.sf.high_fps_early_phase_offset_ns", "2000000"}, new String[]{"debug.sf.high_fps_late_app_phase_offset_ns", "500000"}, new String[]{"debug.graphics.game_default_frame_rate", "%N"}, new String[]{"debug.graphics.game_default_frame_rate.disabled", "true"}, new String[]{"persist.sys.gpu_perf_mode", "1"}, new String[]{"debug.mtk.powerhal.hint.bypass", "1"}, new String[]{"persist.sys.surfaceflinger.idle_reduce_framerate_enable", "false"}};
    private static final String[][] CORE = {new String[]{"system", "peak_refresh_rate"}, new String[]{"system", "min_refresh_rate"}, new String[]{"system", "max_refresh_rate"}, new String[]{"system", "user_refresh_rate"}, new String[]{"system", "thermal_limit_refresh_rate"}, new String[]{"secure", "user_refresh_rate"}, new String[]{"secure", "miui_refresh_rate"}, new String[]{"system", "min_frame_rate"}, new String[]{"system", "max_frame_rate"}};

    static String value(int i, int i2) {
        String str = KEYS[i][2];
        return str.startsWith("=") ? str.substring(1) : String.valueOf(i2);
    }

    public static void session(Context context, int i) {
        for (int i2 = 0; i2 < CORE.length; i2++) {
            Tweaks.put(context, CORE[i2][0], CORE[i2][1], String.valueOf(i));
        }
    }

    public static Display display(Context context) {
        return ((DisplayManager) context.getSystemService("display")).getDisplay(0);
    }

    static boolean forced(Context context) {
        return Prefs.num(context, "forceHz", 0) > 0;
    }

    static void force(Context context, int i) throws Exception {
        int iMin = Math.min(i, Boost.maxHz(context));
        ShizukuHelper.exec("kill $(cat /data/local/tmp/x4dhz.pid 2>/dev/null) 2>/dev/null\ncmd display clear-user-preferred-display-mode 2>/dev/null\nservice call SurfaceFlinger 1035 i32 -1 >/dev/null 2>&1\n");
        SharedPreferences sharedPreferences = context.getSharedPreferences("hz", 0);
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < KEYS.length; i2++) {
            if (!sharedPreferences.contains("hz_" + KEYS[i2][0] + KEYS[i2][1])) {
                sb.append("echo \"").append(i2).append("=$(settings get ").append(KEYS[i2][0]).append(' ').append(KEYS[i2][1]).append(")\"\n");
            }
        }
        if (sb.length() > 0) {
            String strExec = ShizukuHelper.exec(sb.toString());
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            String[] strArrSplit = strExec.split("\n");
            for (String str : strArrSplit) {
                int iIndexOf = str.indexOf(61);
                if (iIndexOf > 0) {
                    try {
                        int i3 = Integer.parseInt(str.substring(0, iIndexOf).trim());
                        if (i3 >= 0 && i3 < KEYS.length) {
                            editorEdit.putString("hz_" + KEYS[i3][0] + KEYS[i3][1], str.substring(iIndexOf + 1).trim());
                        }
                    } catch (NumberFormatException e) {
                    }
                }
            }
            editorEdit.commit();
        }
        Prefs.setNum(context, "forceHz", iMin);
        StringBuilder sb2 = new StringBuilder();
        sb2.append("cmd power set-mode 0\n");
        for (int i4 = 0; i4 < PROPS.length; i4++) {
            sb2.append("setprop ").append(PROPS[i4][0]).append(' ').append("%N".equals(PROPS[i4][1]) ? String.valueOf(iMin) : PROPS[i4][1]).append(" 2>/dev/null\n");
        }
        sb2.append("cmd device_config put system display_refresh_rate ").append(iMin).append(" 2>/dev/null\n");
        sb2.append("cmd display set-match-content-frame-rate-pref 1\n");
        for (int i5 = 0; i5 < KEYS.length; i5++) {
            sb2.append("settings put ").append(KEYS[i5][0]).append(' ').append(KEYS[i5][1]).append(' ').append(value(i5, iMin)).append(" 2>/dev/null\n");
        }
        ShizukuHelper.exec(sb2.toString());
        ShizukuHelper.exec("for g in " + games(context) + "; do { device_config put game_overlay $g " + ("mode=2,skiagl=1,downscaleFactor=1.0,fps=" + i + ":mode=3,skiagl=0,downscaleFactor=1.0,fps=" + i) + "; cmd game mode performance $g; } >/dev/null 2>&1; done\n");
        ShizukuHelper.exec(HzFix.cmd(context, i));
        GameHold.picked(context, i);
    }

    static String games(Context context) {
        StringBuilder sb = new StringBuilder("com.activision.callofduty.shooter com.garena.game.codm com.activision.callofduty.warzone");
        for (ApplicationInfo applicationInfo : context.getPackageManager().getInstalledApplications(0)) {
            if (applicationInfo.category == 0 && applicationInfo.packageName.matches("[A-Za-z0-9._]+") && sb.indexOf(applicationInfo.packageName) < 0) {
                sb.append(' ').append(applicationInfo.packageName);
            }
        }
        return sb.toString();
    }

    static String apps(Context context) {
        StringBuilder sb = new StringBuilder(games(context));
        Iterator<ResolveInfo> it = context.getPackageManager().queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), 0).iterator();
        while (it.hasNext()) {
            String str = it.next().activityInfo.packageName;
            if (str.matches("[A-Za-z0-9._]+")) {
                sb.append(' ').append(str);
            }
        }
        return sb.toString();
    }

    static void release(Context context) throws Exception {
        StringBuilder sb = new StringBuilder("cmd display clear-user-preferred-display-mode 2>/dev/null\nservice call SurfaceFlinger 1035 i32 -1 >/dev/null 2>&1\nsetprop debug.graphics.game_default_frame_rate.disabled false\n");
        sb.insert(0, STOP);
        sb.append("cmd display set-match-content-frame-rate-pref 1; settings delete secure match_content_frame_rate\n");
        sb.append("for g in " + apps(context) + "; do device_config delete game_overlay $g >/dev/null 2>&1; cmd game mode standard $g >/dev/null 2>&1; done\n");
        for (String[] strArr : KEYS) {
            String string = context.getSharedPreferences("hz", 0).getString("hz_" + strArr[0] + strArr[1], "null");
            if (string.matches("[A-Za-z0-9._-]+") && !string.equals("null")) {
                sb.append("settings put " + strArr[0] + " " + strArr[1] + " " + string + "\n");
            } else {
                sb.append("settings delete " + strArr[0] + " " + strArr[1] + "\n");
            }
        }
        ShizukuHelper.exec(sb.toString());
        Prefs.setNum(context, "forceHz", 0);
    }

    static String label(Context context) {
        int iNum = Prefs.num(context, "forceFps", 0);
        return ((!forced(context) || iNum <= 0) ? "OFF" : iNum + " FPS") + " · app frame rate and screen for every app. Uses more battery";
    }

    static void pick(final Activity activity, final TextView textView) {
        final int[] iArr = {0, 60, 90, 120, 144};
        new AlertDialog.Builder(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Lock frame rate").setItems(new String[]{"Off", "60", "90", "120", "144 (screen stays at its maximum)"}, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.Hz.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Hz.apply(activity, iArr[i], textView);
            }
        }).show();
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.x4d.magisk.Hz$2] */
    static void apply(final Activity activity, final int i, final TextView textView) {
        new Thread() { // from class: com.x4d.magisk.Hz.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String str;
                try {
                    if (ShizukuHelper.state() != 2) {
                        str = "Connect LADB or Shizuku first";
                    } else {
                        if (i > 0) {
                            Hz.force(activity, i);
                        } else {
                            Hz.release(activity);
                        }
                        Prefs.setNum(activity, "forceFps", i);
                        sleep(2000L);
                        str = "Screen now: " + Math.round(Hz.display(activity).getRefreshRate()) + " Hz. Applied once, no background task.";
                    }
                } catch (Throwable th) {
                    str = "Failed: " + th.getMessage();
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.Hz.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        textView.setText(Hz.label(activity));
                        Toast.makeText(activity, str, 1).show();
                    }
                });
            }
        }.start();
    }
}
