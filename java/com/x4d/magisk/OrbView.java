package com.x4d.magisk;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.SystemClock;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class OrbView extends View {
    public static final int BOOST = 2;
    public static final int OFF = 0;
    public static final int WATCH = 1;
    private final RectF box;
    private int color;
    private final Paint comet;
    private SweepGradient cometShader;
    private final Paint core;
    private float energy;
    private final Paint glyph;
    private final Paint halo;
    private final Matrix m;
    private final Paint rim;
    private final Paint ring;
    private int sAct;
    private int sColor;
    private float sR;
    private final Paint spec;
    private int state;

    public OrbView(Context context) {
        super(context);
        this.state = 0;
        this.color = -10919814;
        this.energy = 0.0f;
        this.core = new Paint(1);
        this.halo = new Paint(1);
        this.ring = new Paint(1);
        this.comet = new Paint(1);
        this.rim = new Paint(1);
        this.glyph = new Paint(1);
        this.spec = new Paint(1);
        this.box = new RectF();
        this.m = new Matrix();
        this.sColor = 0;
        this.sAct = -1;
        this.sR = 0.0f;
        this.ring.setStyle(Paint.Style.STROKE);
        this.ring.setStrokeWidth(UI.dp(context, 1.6f));
        this.comet.setStyle(Paint.Style.STROKE);
        this.comet.setStrokeWidth(UI.dp(context, 3.2f));
        this.comet.setStrokeCap(Paint.Cap.ROUND);
        this.rim.setStyle(Paint.Style.STROKE);
        this.rim.setStrokeWidth(UI.dp(context, 1.4f));
        this.rim.setColor(1728053247);
        this.glyph.setStrokeWidth(UI.dp(context, 2.4f));
        this.glyph.setStrokeCap(Paint.Cap.ROUND);
        this.glyph.setStrokeJoin(Paint.Join.ROUND);
        this.spec.setStyle(Paint.Style.STROKE);
        this.spec.setStrokeWidth(UI.dp(context, 3.0f));
        this.spec.setStrokeCap(Paint.Cap.ROUND);
        this.spec.setColor(-1);
    }

    public void setState(int i) {
        this.state = i;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), UI.dp(getContext(), 230.0f));
    }

    private void rebuild(float f, float f2, float f3, float f4) {
        this.halo.setShader(new RadialGradient(f, f2, f3 * 2.1f, UI.alpha(this.color, (int) (48.0f + (85.0f * f4))), UI.alpha(this.color, 0), Shader.TileMode.CLAMP));
        this.core.setShader(new RadialGradient(f - (0.3f * f3), f2 - (0.4f * f3), 1.4f * f3, new int[]{UI.blend(this.color, -1, 0.55f), this.color, UI.blend(this.color, UI.INK, 0.65f)}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        this.cometShader = new SweepGradient(f, f2, new int[]{UI.alpha(this.color, 0), UI.alpha(this.color, 0), UI.alpha(-1, (int) (224.0f * f4))}, new float[]{0.0f, 0.7f, 1.0f});
        this.comet.setShader(this.cometShader);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        float width = getWidth();
        float height = getHeight();
        float f = width / 2.0f;
        float f2 = height / 2.0f;
        float fMin = Math.min(width, height) * 0.27f;
        float fUptimeMillis = (SystemClock.uptimeMillis() % 3600000) / 1000.0f;
        if (this.state == 0) {
            i = -10919814;
        } else {
            i = this.state == 1 ? UI.CYAN : -11337776;
        }
        this.color = UI.blend(this.color, i, 0.07f);
        this.energy += (this.state - this.energy) * 0.06f;
        float fMin2 = Math.min(1.0f, this.energy);
        float fMax = Math.max(0.0f, this.energy - 1.0f);
        int i2 = (int) (20.0f * fMin2);
        if (this.color != this.sColor || i2 != this.sAct || fMin != this.sR) {
            rebuild(f, f2, fMin, fMin2);
            this.sColor = this.color;
            this.sAct = i2;
            this.sR = fMin;
        }
        if (fMin2 > 0.05f) {
            float f3 = (0.6f * fMax) + 0.28f;
            for (int i3 = 0; i3 < 3; i3++) {
                float f4 = ((fUptimeMillis * f3) + (i3 / 3.0f)) % 1.0f;
                this.ring.setColor(UI.alpha(this.color, (int) ((1.0f - f4) * 160.0f * fMin2)));
                canvas.drawCircle(f, f2, ((f4 * (0.8f + (0.5f * fMax))) + 1.05f) * fMin, this.ring);
            }
        }
        float fSin = 1.0f + (0.06f * ((float) Math.sin((1.4f + (2.0f * fMax)) * fUptimeMillis)));
        canvas.save();
        canvas.scale(fSin, fSin, f, f2);
        canvas.drawCircle(f, f2, 2.1f * fMin, this.halo);
        canvas.drawCircle(f, f2, fMin, this.core);
        canvas.drawCircle(f, f2, fMin, this.rim);
        canvas.restore();
        this.box.set(f - (0.78f * fMin), f2 - (0.78f * fMin), (0.78f * fMin) + f, (0.78f * fMin) + f2);
        this.spec.setAlpha((int) (110.0d + (50.0d * Math.sin(1.6f * fUptimeMillis))));
        canvas.drawArc(this.box, 205.0f, 55.0f, false, this.spec);
        if (fMin2 > 0.05f) {
            this.m.setRotate(((60.0f + (160.0f * fMax)) * fUptimeMillis) % 360.0f, f, f2);
            this.cometShader.setLocalMatrix(this.m);
            float f5 = 1.32f * fMin;
            this.box.set(f - f5, f2 - f5, f + f5, f5 + f2);
            canvas.drawArc(this.box, 0.0f, 360.0f, false, this.comet);
        }
        this.glyph.setColor(UI.alpha(-1, this.state == 0 ? 144 : 240));
        Icons.draw(canvas, this.state == 2 ? 4 : 3, f, f2, fMin * 0.42f, this.glyph);
        postInvalidateOnAnimation();
    }
}
