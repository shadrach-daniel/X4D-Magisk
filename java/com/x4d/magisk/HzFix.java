package com.x4d.magisk;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.view.Display;

/* JADX INFO: loaded from: classes11.dex */
public final class HzFix {
    static String cmd(Context context, int i) {
        if (Build.VERSION.SDK_INT < 23) {
            return ":";
        }
        Display display = ((DisplayManager) context.getSystemService("display")).getDisplay(0);
        Display.Mode mode = display.getMode();
        int physicalWidth = mode.getPhysicalWidth();
        int physicalHeight = mode.getPhysicalHeight();
        Display.Mode[] supportedModes = display.getSupportedModes();
        float fMax = 0.0f;
        for (Display.Mode mode2 : supportedModes) {
            if (mode2.getPhysicalWidth() == physicalWidth && mode2.getPhysicalHeight() == physicalHeight && mode2.getRefreshRate() <= i + 1) {
                fMax = Math.max(fMax, mode2.getRefreshRate());
            }
        }
        return fMax > 0.0f ? "cmd display set-user-preferred-display-mode " + physicalWidth + " " + physicalHeight + " " + fMax : ":";
    }
}
