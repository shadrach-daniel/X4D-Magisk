package com.x4d.magisk;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.ViewGroup;
import android.view.ViewOverlay;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public class GlassLayout extends LinearLayout {
    private boolean active;
    private final Paint bevel;
    private final float bevelInset;
    private boolean busy;
    private boolean calm;
    private final Paint caustic;
    private final Path clip;
    private final Paint crest;
    private final Path crestPath;
    private final Paint dome;
    private final Paint fill;
    private float flash;
    private final Paint flashP;
    private final Paint glint;
    private SweepGradient glintShader;
    private final RectF in;
    private long lastT;
    private final int[] loc;
    private final Matrix m;
    private final long phase;
    private final RectF r;
    private final float radius;
    private final Paint rim;
    private final Paint ripple;
    private boolean rippleOn;
    private long rippleStart;
    private float rx;
    private float ry;
    private final Paint sheen;
    private LinearGradient sheenShader;
    private final int tint;
    private final Paint touch;
    private float touchAmt;
    private RadialGradient touchShader;
    private boolean touching;
    private final Path wave;
    private final Paint waveBack;
    private final Paint waveFill;
    private float waveLevel;
    private float wavePhase;

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return super.generateDefaultLayoutParams();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return super.generateLayoutParams(attributeSet);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return super.generateLayoutParams(layoutParams);
    }

    @Override // android.view.ViewGroup, android.view.View
    public /* bridge */ /* synthetic */ ViewOverlay getOverlay() {
        return super.getOverlay();
    }

    public GlassLayout(Context context, float f, int i) {
        super(context);
        this.fill = new Paint(1);
        this.dome = new Paint(1);
        this.caustic = new Paint(1);
        this.rim = new Paint(1);
        this.bevel = new Paint(1);
        this.glint = new Paint(1);
        this.sheen = new Paint(1);
        this.ripple = new Paint(1);
        this.touch = new Paint(1);
        this.r = new RectF();
        this.in = new RectF();
        this.clip = new Path();
        this.m = new Matrix();
        this.loc = new int[2];
        this.phase = (long) (Math.random() * 9000.0d);
        this.rippleOn = false;
        this.touching = false;
        this.touchAmt = 0.0f;
        this.rippleStart = -1L;
        this.busy = false;
        this.active = false;
        this.calm = false;
        this.lastT = 0L;
        this.wavePhase = 0.0f;
        this.waveLevel = 0.0f;
        this.flash = 0.0f;
        this.waveFill = new Paint(1);
        this.waveBack = new Paint(1);
        this.crest = new Paint(1);
        this.flashP = new Paint(1);
        this.wave = new Path();
        this.crestPath = new Path();
        this.radius = UI.dp(context, f);
        this.tint = i;
        this.bevelInset = UI.dp(context, 2.5f);
        setWillNotDraw(false);
        setOrientation(1);
        this.rim.setStyle(Paint.Style.STROKE);
        this.rim.setStrokeWidth(UI.dp(context, 1.4f));
        this.bevel.setStyle(Paint.Style.STROKE);
        this.bevel.setStrokeWidth(UI.dp(context, 2.0f));
        this.glint.setStyle(Paint.Style.STROKE);
        this.glint.setStrokeWidth(UI.dp(context, 2.2f));
        this.glint.setStrokeCap(Paint.Cap.ROUND);
        this.crest.setStyle(Paint.Style.STROKE);
        this.crest.setStrokeWidth(UI.dp(context, 1.6f));
        this.crest.setColor(-1191182337);
        this.waveBack.setColor(UI.alpha(i, 56));
        this.flashP.setColor(-1);
    }

    public void setBusy(boolean z) {
        if (this.busy && !z) {
            this.flash = 1.0f;
        }
        this.busy = z;
        invalidate();
    }

    public void setActive(boolean z) {
        this.active = z;
        invalidate();
    }

    public void setCalm(boolean z) {
        this.calm = z;
        invalidate();
    }

    public void setRipple(boolean z) {
        this.rippleOn = z;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.fill.setShader(new LinearGradient(0.0f, 0.0f, i * 0.45f, i2, new int[]{UI.alpha(this.tint, 58), UI.alpha(this.tint, 18), UI.alpha(this.tint, 38)}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        this.dome.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2 * 0.55f, 1291845631, 16777215, Shader.TileMode.CLAMP));
        this.caustic.setShader(new LinearGradient(0.0f, i2 * 0.5f, 0.0f, i2, UI.alpha(this.tint, 0), UI.alpha(this.tint, 70), Shader.TileMode.CLAMP));
        this.rim.setShader(new LinearGradient(0.0f, 0.0f, i, i2, new int[]{-1191182337, 318767103, 318767103, -1996488705}, new float[]{0.0f, 0.36f, 0.64f, 1.0f}, Shader.TileMode.CLAMP));
        this.bevel.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, 889192447, 117440511, Shader.TileMode.CLAMP));
        this.glintShader = new SweepGradient(i / 2.0f, i2 / 2.0f, new int[]{16777215, 16777215, -218103809, 16777215}, new float[]{0.0f, 0.8f, 0.92f, 1.0f});
        this.glint.setShader(this.glintShader);
        float fMax = Math.max(1.0f, i * 0.3f);
        this.sheenShader = new LinearGradient(-fMax, (-fMax) * 0.5f, fMax, 0.5f * fMax, new int[]{16777215, 654311423, 16777215}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP);
        this.sheen.setShader(this.sheenShader);
        this.touchShader = new RadialGradient(0.0f, 0.0f, UI.dp(getContext(), 130.0f), 1728053247, 16777215, Shader.TileMode.CLAMP);
        this.touch.setShader(this.touchShader);
        this.waveFill.setShader(new LinearGradient(0.0f, i2 * 0.3f, 0.0f, i2, UI.alpha(this.tint, 168), UI.alpha(this.tint, 68), Shader.TileMode.CLAMP));
        if (UI.dark) {
            this.fill.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, UI.blend(-14936041, (-16777216) | UI.alpha(this.tint, 255), this.calm ? 0.07f : 0.26f), UI.blend(-15396592, (-16777216) | UI.alpha(this.tint, 255), this.calm ? 0.04f : 0.16f), Shader.TileMode.CLAMP));
            this.dome.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2 * 0.55f, 218103807, 16777215, Shader.TileMode.CLAMP));
            this.caustic.setShader(new LinearGradient(0.0f, i2 * 0.5f, 0.0f, i2, 0, 0, Shader.TileMode.CLAMP));
            this.rim.setShader(new LinearGradient(0.0f, 0.0f, i, i2, new int[]{788529151, 352321535, 352321535, 620756991}, new float[]{0.0f, 0.36f, 0.64f, 1.0f}, Shader.TileMode.CLAMP));
            this.bevel.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, 0, 0, Shader.TileMode.CLAMP));
            this.glint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, 0, 0, Shader.TileMode.CLAMP));
            this.sheen.setShader(new LinearGradient(0.0f, 0.0f, 1.0f, 1.0f, 0, 0, Shader.TileMode.CLAMP));
            this.sheenShader = null;
        }
        this.clip.reset();
        this.clip.addRoundRect(new RectF(0.0f, 0.0f, i, i2), this.radius, this.radius, Path.Direction.CW);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.rippleOn) {
            int action = motionEvent.getAction();
            if (action == 0) {
                this.rx = motionEvent.getX();
                this.ry = motionEvent.getY();
                this.rippleStart = SystemClock.uptimeMillis();
                this.touching = true;
            } else if (action == 2) {
                this.rx = motionEvent.getX();
                this.ry = motionEvent.getY();
            } else if (action == 1 || action == 3) {
                this.touching = false;
            }
            invalidate();
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    private void drawWave(Canvas canvas, int i, int i2, float f, float f2, float f3, Paint paint, Paint paint2) {
        float f4 = i2 * (1.0f - f);
        float fMax = (float) (8.79645943005142d / ((double) Math.max(1, i)));
        float fMax2 = Math.max(2.0f, i / 48.0f);
        this.wave.reset();
        this.crestPath.reset();
        float fSin = (((float) Math.sin(f2)) * f3) + f4;
        this.wave.moveTo(0.0f, i2);
        this.wave.lineTo(0.0f, fSin);
        this.crestPath.moveTo(0.0f, fSin);
        for (float f5 = fMax2; f5 < i + fMax2; f5 += fMax2) {
            float fMin = Math.min(f5, i);
            float fSin2 = (((float) Math.sin((fMin * fMax) + f2)) * f3) + f4;
            this.wave.lineTo(fMin, fSin2);
            this.crestPath.lineTo(fMin, fSin2);
        }
        this.wave.lineTo(i, i2);
        this.wave.close();
        canvas.drawPath(this.wave, paint);
        if (paint2 != null) {
            canvas.drawPath(this.crestPath, paint2);
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        int width = getWidth();
        int height = getHeight();
        long jUptimeMillis = SystemClock.uptimeMillis();
        this.r.set(0.7f, 0.7f, width - 0.7f, height - 0.7f);
        canvas.drawRoundRect(this.r, this.radius, this.radius, this.fill);
        canvas.save();
        canvas.clipPath(this.clip);
        canvas.drawRect(0.0f, 0.0f, width, 0.55f * height, this.dome);
        canvas.drawRect(0.0f, 0.5f * height, width, height, this.caustic);
        float fMin = this.lastT == 0 ? 0.0f : Math.min(0.1f, (jUptimeMillis - this.lastT) / 1000.0f);
        this.lastT = jUptimeMillis;
        this.wavePhase = (fMin * (this.busy ? 4.2f : 1.3f)) + this.wavePhase;
        float f2 = this.waveLevel;
        if (this.busy) {
            f = 0.6f;
        } else {
            f = this.active ? 0.3f : 0.0f;
        }
        this.waveLevel = ((f - this.waveLevel) * 0.07f) + f2;
        if (this.waveLevel > 0.01f) {
            float fDp = (this.busy ? 1.0f : 0.7f) * UI.dp(getContext(), 4.5f) * (0.65f + (0.35f * ((float) Math.sin(jUptimeMillis / 900.0f))));
            drawWave(canvas, width, height, Math.min(1.0f, this.waveLevel + 0.07f), (this.wavePhase * 0.75f) + 1.7f, fDp * 1.25f, this.waveBack, null);
            drawWave(canvas, width, height, this.waveLevel, this.wavePhase, fDp, this.waveFill, this.crest);
        }
        if (this.flash > 0.01f) {
            this.flashP.setAlpha((int) (110.0f * this.flash));
            canvas.drawRect(0.0f, 0.0f, width, height, this.flashP);
            this.flash *= 0.9f;
        }
        float f3 = -1.0f;
        if (this.busy) {
            f3 = (jUptimeMillis % 1300) / 1300.0f;
        } else {
            float f4 = ((this.phase + jUptimeMillis) % 8000) / 8000.0f;
            if (f4 < 0.35f) {
                f3 = f4 / 0.35f;
            }
        }
        if (f3 >= 0.0f && this.sheenShader != null) {
            this.m.setTranslate((f3 * width * 1.8f) + ((-width) * 0.4f), height * 0.5f);
            this.sheenShader.setLocalMatrix(this.m);
            canvas.drawRoundRect(this.r, this.radius, this.radius, this.sheen);
        }
        this.touchAmt = (((this.touching ? 1.0f : 0.0f) - this.touchAmt) * 0.16f) + this.touchAmt;
        if (this.touchAmt > 0.01f && this.touchShader != null) {
            this.m.setTranslate(this.rx, this.ry);
            this.touchShader.setLocalMatrix(this.m);
            this.touch.setAlpha((int) (255.0f * this.touchAmt));
            canvas.drawRect(0.0f, 0.0f, width, height, this.touch);
        }
        if (this.rippleStart > 0) {
            float f5 = (jUptimeMillis - this.rippleStart) / 800.0f;
            if (f5 >= 1.0f) {
                this.rippleStart = -1L;
            } else {
                this.ripple.setColor(UI.alpha(this.tint, (int) ((1.0f - f5) * 130.0f)));
                canvas.drawCircle(this.rx, this.ry, (1.0f - ((1.0f - f5) * (1.0f - f5))) * Math.max(width, height) * 1.1f, this.ripple);
            }
        }
        canvas.restore();
        this.in.set(this.bevelInset, this.bevelInset, width - this.bevelInset, height - this.bevelInset);
        canvas.drawRoundRect(this.in, Math.max(1.0f, this.radius - this.bevelInset), Math.max(1.0f, this.radius - this.bevelInset), this.bevel);
        canvas.drawRoundRect(this.r, this.radius, this.radius, this.rim);
        getLocationOnScreen(this.loc);
        this.m.setRotate(((this.loc[1] / getResources().getDisplayMetrics().heightPixels) * 110.0f) + ((((this.phase + jUptimeMillis) % 9000) / 9000.0f) * 360.0f), width / 2.0f, height / 2.0f);
        this.glintShader.setLocalMatrix(this.m);
        this.glint.setAlpha((int) (190.0f + (65.0f * this.touchAmt)));
        canvas.drawRoundRect(this.r, this.radius, this.radius, this.glint);
        if (!this.calm || this.busy || this.active || this.touching || this.touchAmt > 0.02f || this.flash > 0.01f || this.waveLevel > 0.01f || this.rippleStart > 0) {
            postInvalidateOnAnimation();
        }
    }
}
