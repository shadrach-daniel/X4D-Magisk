package com.x4d.magisk;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.io.File;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes5.dex */
public final class Theme {
    static final String[] NAMES = {"Glass", "Dark", "Light", "Custom Light", "Custom Dark"};

    static int mode(Context context) {
        return Prefs.num(context, "theme", 0);
    }

    static boolean light(Context context) {
        int iMode = mode(context);
        return iMode == 2 || iMode == 3;
    }

    static boolean custom(Context context) {
        return mode(context) >= 3;
    }

    static boolean adapt(Context context) {
        return custom(context) && Prefs.num(context, "adapt", 1) == 1;
    }

    static File wall(Context context) {
        return new File(context.getFilesDir(), "loopy_wall");
    }

    public static void pick(Activity activity) {
        activity.startActivity(new Intent(activity, (Class<?>) ThemeActivity.class));
    }

    static int accent(Context context) {
        Bitmap bitmapLoad = load(context, 64);
        if (bitmapLoad == null) {
            return -7358209;
        }
        float[] fArr = new float[24];
        float[] fArr2 = new float[3];
        for (int i = 0; i < bitmapLoad.getHeight(); i++) {
            for (int i2 = 0; i2 < bitmapLoad.getWidth(); i2++) {
                Color.colorToHSV(bitmapLoad.getPixel(i2, i), fArr2);
                int i3 = ((int) (fArr2[0] / 15.0f)) % 24;
                fArr[i3] = fArr[i3] + (fArr2[1] * fArr2[2]);
            }
        }
        int i4 = 0;
        for (int i5 = 1; i5 < 24; i5++) {
            if (fArr[i5] > fArr[i4]) {
                i4 = i5;
            }
        }
        return Color.HSVToColor(new float[]{(i4 * 15) + 7, fArr[i4] < 4.0f ? 0.08f : 0.6f, 1.0f});
    }

    static Bitmap load(Context context, int i) {
        File fileWall = wall(context);
        if (!fileWall.exists()) {
            return null;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(fileWall.getPath(), options);
        options.inSampleSize = 1;
        while (Math.max(options.outWidth, options.outHeight) / options.inSampleSize > i) {
            options.inSampleSize *= 2;
        }
        options.inJustDecodeBounds = false;
        return BitmapFactory.decodeFile(fileWall.getPath(), options);
    }

    static float[] tint(int i, boolean z) {
        float f;
        float f2;
        int[] iArr = {Color.red(i), Color.green(i), Color.blue(i)};
        float[] fArr = new float[20];
        for (int i2 = 0; i2 < 3; i2++) {
            float f3 = iArr[i2] / 255.0f;
            if (z) {
                f = (-(255.0f - (iArr[i2] * 0.3f))) / 255.0f;
                f2 = 255.0f;
            } else {
                f = 0.5f + (f3 * 0.5f);
                f2 = 0.0f;
            }
            fArr[i2 * 5] = 0.299f * f;
            fArr[(i2 * 5) + 1] = 0.587f * f;
            fArr[(i2 * 5) + 2] = f * 0.114f;
            fArr[(i2 * 5) + 4] = f2;
        }
        fArr[18] = 1.0f;
        return fArr;
    }

    static void invert(View view) {
        if (!(view instanceof LiquidBackground)) {
            if ((view instanceof ViewGroup) && hasBackground((ViewGroup) view)) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i = 0; i < viewGroup.getChildCount(); i++) {
                    invert(viewGroup.getChildAt(i));
                }
                return;
            }
            Context context = view.getContext();
            Paint paint = new Paint();
            paint.setColorFilter(new ColorMatrixColorFilter(adapt(context) ? tint(accent(context), light(context)) : new float[]{0.574f, -1.43f, -0.144f, 0.0f, 255.0f, -0.426f, -0.43f, -0.144f, 0.0f, 255.0f, -0.426f, -1.43f, 0.856f, 0.0f, 255.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f}));
            view.setLayerType(2, paint);
        }
    }

    static boolean hasBackground(ViewGroup viewGroup) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof LiquidBackground) {
                return true;
            }
            if ((childAt instanceof ViewGroup) && hasBackground((ViewGroup) childAt)) {
                return true;
            }
        }
        return false;
    }

    public static void apply(Activity activity) {
        ViewGroup viewGroup = (ViewGroup) activity.findViewById(android.R.id.content);
        if (light(activity) || adapt(activity)) {
            invert(viewGroup);
        }
        try {
            Field declaredField = activity.getClass().getDeclaredField("vTheme");
            declaredField.setAccessible(true);
            TextView textView = (TextView) declaredField.get(activity);
            if (textView != null) {
                textView.setText(NAMES[mode(activity)]);
            }
        } catch (Throwable th) {
        }
    }
}
