package com.x4d.magisk;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import java.io.File;

/* JADX INFO: loaded from: classes5.dex */
public class LiquidBackground extends View {
    private static final int N = 5;
    private int accent;
    private final float[] ax;
    private final float[] ay;
    private final int[] colors;
    private final float[] cx;
    private final float[] cy;
    private final RectF dst;
    private final float[] fx;
    private final float[] fy;
    private final Paint half;
    private final float[] ph;
    private final Paint[] pools;
    private final float[] radius;
    private final float[] rk;
    private float scroll;
    private float scrollShown;
    private Bitmap wall;
    private long wallStamp;

    private float[] shade(boolean z) {
        float[] fArr = new float[3];
        Color.colorToHSV(this.accent, fArr);
        fArr[1] = (z ? 0.2f : 0.6f) * fArr[1];
        fArr[2] = z ? 1.0f : 0.13f;
        return fArr;
    }

    private void loadWall() {
        File fileWall = Theme.wall(getContext());
        if (Theme.custom(getContext()) && fileWall.lastModified() != this.wallStamp) {
            this.wallStamp = fileWall.lastModified();
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(fileWall.getPath(), options);
            options.inSampleSize = 1;
            while (Math.max(options.outWidth, options.outHeight) / options.inSampleSize > 2400) {
                options.inSampleSize *= 2;
            }
            options.inJustDecodeBounds = false;
            this.wall = BitmapFactory.decodeFile(fileWall.getPath(), options);
            invalidate();
        }
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        if (i == 0) {
            loadWall();
        }
    }

    public LiquidBackground(Context context) {
        super(context);
        this.half = new Paint(2);
        this.dst = new RectF();
        this.colors = new int[]{UI.CYAN, UI.VIOLET, UI.ROSE, -11698945, -11337776};
        this.rk = new float[]{0.75f, 0.85f, 0.8f, 0.7f, 0.55f};
        this.cx = new float[]{0.15f, 0.9f, 0.3f, 0.7f, 0.5f};
        this.cy = new float[]{0.12f, 0.45f, 0.9f, 0.75f, 0.3f};
        this.ax = new float[]{0.22f, 0.2f, 0.25f, 0.18f, 0.3f};
        this.ay = new float[]{0.06f, 0.1f, 0.08f, 0.12f, 0.1f};
        this.fx = new float[]{0.35f, 0.28f, 0.4f, 0.22f, 0.5f};
        this.fy = new float[]{0.3f, 0.38f, 0.26f, 0.33f, 0.42f};
        this.ph = new float[]{0.0f, 1.7f, 3.1f, 4.4f, 5.5f};
        this.pools = new Paint[N];
        this.radius = new float[N];
        this.scroll = 0.0f;
        this.scrollShown = 0.0f;
        PorterDuffXfermode porterDuffXfermode = new PorterDuffXfermode(PorterDuff.Mode.SRC_OVER);
        for (int i = 0; i < N; i++) {
            this.pools[i] = new Paint(1);
            this.pools[i].setXfermode(porterDuffXfermode);
        }
    }

    public void setScroll(float f) {
        this.scroll = f;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        int i5;
        if (i > 0) {
            int i6 = 0;
            while (i6 < N) {
                this.radius[i6] = i * this.rk[i6];
                Context context = getContext();
                int iAccent = Theme.adapt(context) ? Theme.accent(context) : this.colors[i6];
                if (Theme.mode(context) == 1) {
                    i5 = 55;
                } else if (Theme.light(context)) {
                    i5 = 80;
                } else {
                    i5 = i6 == 4 ? 120 : 160;
                }
                this.pools[i6].setShader(new RadialGradient(0.0f, 0.0f, this.radius[i6], UI.alpha(iAccent, i5), UI.alpha(iAccent, 0), Shader.TileMode.CLAMP));
                this.pools[i6].setXfermode(new PorterDuffXfermode(Theme.light(context) ? PorterDuff.Mode.SRC_OVER : PorterDuff.Mode.SCREEN));
                i6++;
            }
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int iBgColor;
        float width = getWidth();
        float height = getHeight();
        if (this.accent == 0) {
            this.accent = Theme.accent(getContext());
        }
        boolean zLight = Theme.light(getContext());
        boolean zCustom = Theme.custom(getContext());
        if (Theme.adapt(getContext())) {
            iBgColor = Color.HSVToColor(shade(zLight));
        } else if (zLight) {
            iBgColor = -854790;
        } else {
            iBgColor = Theme.mode(getContext()) == 1 ? -16448248 : UI.bgColor();
        }
        canvas.drawColor(iBgColor);
        if (this.wall != null && zCustom) {
            float fMax = Math.max(width / this.wall.getWidth(), height / this.wall.getHeight());
            float width2 = this.wall.getWidth() * fMax;
            float height2 = fMax * this.wall.getHeight();
            this.dst.set((width - width2) / 2.0f, (height - height2) / 2.0f, (width2 + width) / 2.0f, (height2 + height) / 2.0f);
            this.half.setAlpha((Prefs.num(getContext(), "wallAlpha", 50) * 255) / 100);
            canvas.drawBitmap(this.wall, (Rect) null, this.dst, this.half);
        }
        if (!UI.dark && this.radius[0] > 0.0f) {
            float fUptimeMillis = (SystemClock.uptimeMillis() % 3600000) / 1000.0f;
            this.scrollShown += (this.scroll - this.scrollShown) * 0.08f;
            for (int i = 0; i < N; i++) {
                float fSin = (this.cx[i] + (this.ax[i] * ((float) Math.sin((this.fx[i] * fUptimeMillis) + this.ph[i])))) * width;
                float fCos = ((this.cy[i] + (this.ay[i] * ((float) Math.cos((this.fy[i] * fUptimeMillis) + (this.ph[i] * 0.7f))))) * height) - ((0.05f + (0.04f * i)) * this.scrollShown);
                float fSin2 = 1.0f + (0.12f * ((float) Math.sin((0.6f * fUptimeMillis) + this.ph[i])));
                canvas.save();
                canvas.translate(fSin, fCos);
                canvas.scale(fSin2, fSin2);
                canvas.drawCircle(0.0f, 0.0f, this.radius[i], this.pools[i]);
                canvas.restore();
            }
            postInvalidateOnAnimation();
        }
    }
}
