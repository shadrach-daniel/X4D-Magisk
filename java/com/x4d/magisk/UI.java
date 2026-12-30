package com.x4d.magisk;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes.dex */
public final class UI {
    public static final int AMBER = -14249;
    public static final int CYAN = -11672577;
    public static final int DARK_BG = -16054007;
    public static final int INK = -16447985;
    public static final int MINT = -11337776;
    public static final int ROSE = -37963;
    public static final int VIOLET = -7639809;
    public static final Interpolator SPRING = new Interpolator() { // from class: com.x4d.magisk.UI.1
        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            if (f >= 1.0f) {
                return 1.0f;
            }
            return (float) (1.0d - (Math.exp((-6.0d) * ((double) f)) * Math.cos(11.0d * ((double) f))));
        }
    };
    public static boolean dark = false;

    public static int bgColor() {
        return dark ? DARK_BG : INK;
    }

    private UI() {
    }

    public static GradientDrawable card(Context context, float f, int i) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{alpha(i, 48), alpha(i, 16)});
        gradientDrawable.setCornerRadius(dp(context, f));
        gradientDrawable.setStroke(Math.max(1, dp(context, 1.0f)), 721420287);
        return gradientDrawable;
    }

    public static int blend(int i, int i2, float f) {
        float fMax = Math.max(0.0f, Math.min(1.0f, f));
        return Color.argb((int) (Color.alpha(i) + ((Color.alpha(i2) - Color.alpha(i)) * fMax)), (int) (Color.red(i) + ((Color.red(i2) - Color.red(i)) * fMax)), (int) (Color.green(i) + ((Color.green(i2) - Color.green(i)) * fMax)), (int) ((fMax * (Color.blue(i2) - Color.blue(i))) + Color.blue(i)));
    }

    public static int dp(Context context, float f) {
        return Math.round(context.getResources().getDisplayMetrics().density * f);
    }

    public static int alpha(int i, int i2) {
        return Color.argb(i2, Color.red(i), Color.green(i), Color.blue(i));
    }

    public static String fmt(long j) {
        double d = j / 1.073741824E9d;
        return d >= 1.0d ? String.format("%.1f GB", Double.valueOf(d)) : (j / 1048576) + " MB";
    }
}
