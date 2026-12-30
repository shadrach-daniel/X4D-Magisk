package com.x4d.magisk;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes15.dex */
public final class GameHold {
    private static long last;
    private static int target;

    public static synchronized void apply(Context context, int i) {
        if (Auto.capped(context)) {
            return;
        }
        boolean z = false;
        synchronized (GameHold.class) {
            BrightGuard.sync(context, true);
            target = i;
            last = SystemClock.elapsedRealtime();
            if (ShizukuHelper.state() == 2) {
                if ((i > 60) && Prefs.num(context, "thermal", 1) == 2) {
                    z = true;
                }
                Prefs.setNum(context, "holdOn", 1);
                try {
                    StringBuilder sb = new StringBuilder("{\n");
                    sb.append(HzFix.cmd(context, i)).append('\n');
                    sb.append("setprop debug.graphics.game_default_frame_rate.disabled ").append(false).append('\n');
                    sb.append(match(i));
                    if (z) {
                        sb.append("cmd thermalservice override-status 0\n");
                        Prefs.setNum(context, "holdThermal", 1);
                    } else if (Prefs.num(context, "holdThermal", 0) == 1) {
                        sb.append("cmd thermalservice reset\n");
                        Prefs.setNum(context, "holdThermal", 0);
                    }
                    sb.append("} >/dev/null 2>&1");
                    ShizukuHelper.exec(sb.toString());
                } catch (Throwable th) {
                }
            }
        }
    }

    public static synchronized void tick(Context context) {
        if (Auto.capped(context)) {
            return;
        }
        synchronized (GameHold.class) {
            if (target > 0 && SystemClock.elapsedRealtime() - last >= 10000) {
                last = SystemClock.elapsedRealtime();
                if (((DisplayManager) context.getSystemService("display")).getDisplay(0).getRefreshRate() < target - 1) {
                    apply(context, target);
                }
            }
        }
    }

    private static String match(int i) {
        return i < 120 ? "" : "settings put system user_refresh_rate 1\nsettings put secure user_refresh_rate 1\nsettings put system surfaceflinger.idle_reduce_framerate_enable no\nsetprop debug.graphics.game_default_frame_rate.disabled false\nsetprop debug.hwui.disable_vsync true\nsetprop debug.performance.profile 1\nsetprop debug.perf.tuning 1\n";
    }

    public static void picked(Context context, int i) {
        if (i >= 120 && ShizukuHelper.state() == 2) {
            try {
                ShizukuHelper.exec("{\n" + match(i) + "} >/dev/null 2>&1");
            } catch (Throwable th) {
            }
        }
    }

    public static synchronized void release(Context context) {
        target = 0;
        BrightGuard.sync(context, false);
        if (Prefs.num(context, "holdOn", 0) == 1 && ShizukuHelper.state() == 2) {
            try {
                StringBuilder sb = new StringBuilder("{\n");
                if (Prefs.num(context, "holdThermal", 0) == 1) {
                    sb.append("cmd thermalservice reset\n");
                }
                if (Prefs.num(context, "forceHz", 0) > 0) {
                    sb.append(HzFix.cmd(context, Prefs.num(context, "forceFps", 0))).append('\n');
                } else {
                    sb.append("cmd display clear-user-preferred-display-mode\n");
                    sb.append("setprop debug.graphics.game_default_frame_rate.disabled false\n");
                }
                sb.append("} >/dev/null 2>&1");
                ShizukuHelper.exec(sb.toString());
                Prefs.setNum(context, "holdOn", 0);
                Prefs.setNum(context, "holdThermal", 0);
            } catch (Throwable th) {
            }
        }
    }
}
