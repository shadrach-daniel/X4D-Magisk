package com.x4d.magisk;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class NavBar extends View {
    private static final int N = 4;
    private final Paint fill;
    private final Paint gloss;
    private final Paint icon;
    private final int[] icons;
    private final Paint label;
    private final String[] labels;
    private Listener listener;
    private final Paint pill;
    private ValueAnimator pillAnim;
    private final Paint pillEdge;
    private final float[] pop;
    private float pos;
    private final RectF r;
    private final Paint rim;
    private int sel;

    public interface Listener {
        void onSelect(int i);
    }

    public NavBar(Context context) {
        super(context);
        this.labels = new String[]{"Home", "Games", "Config", "More"};
        this.icons = new int[]{0, 1, 2, 3};
        this.sel = 0;
        this.pos = 0.0f;
        this.pop = new float[]{1.0f, 1.0f, 1.0f, 1.0f};
        this.fill = new Paint(1);
        this.rim = new Paint(1);
        this.gloss = new Paint(1);
        this.pill = new Paint(1);
        this.pillEdge = new Paint(1);
        this.icon = new Paint(1);
        this.label = new Paint(1);
        this.r = new RectF();
        this.rim.setStyle(Paint.Style.STROKE);
        this.rim.setStrokeWidth(UI.dp(context, 1.2f));
        this.pillEdge.setStyle(Paint.Style.STROKE);
        this.pillEdge.setStrokeWidth(UI.dp(context, 1.0f));
        this.icon.setStyle(Paint.Style.STROKE);
        this.icon.setStrokeWidth(UI.dp(context, 1.9f));
        this.icon.setStrokeCap(Paint.Cap.ROUND);
        this.icon.setStrokeJoin(Paint.Join.ROUND);
        this.label.setTextAlign(Paint.Align.CENTER);
        this.label.setTextSize(UI.dp(context, 11.0f));
        this.label.setTypeface(Typeface.create("sans-serif-medium", 0));
        setClickable(true);
    }

    public void setListener(Listener listener) {
        this.listener = listener;
    }

    public void select(final int i, boolean z) {
        if (i != this.sel) {
            this.sel = i;
            if (this.pillAnim != null) {
                this.pillAnim.cancel();
            }
            this.pillAnim = ValueAnimator.ofFloat(this.pos, i);
            this.pillAnim.setDuration(560L);
            this.pillAnim.setInterpolator(UI.SPRING);
            this.pillAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.x4d.magisk.NavBar.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    NavBar.this.pos = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    NavBar.this.invalidate();
                }
            });
            this.pillAnim.start();
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.55f, 1.0f);
            valueAnimatorOfFloat.setDuration(650L);
            valueAnimatorOfFloat.setInterpolator(UI.SPRING);
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.x4d.magisk.NavBar.2
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    NavBar.this.pop[i] = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    NavBar.this.invalidate();
                }
            });
            valueAnimatorOfFloat.start();
            if (z && this.listener != null) {
                this.listener.onSelect(i);
            }
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), UI.dp(getContext(), 68.0f));
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.fill.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, 822083583, 352321535, Shader.TileMode.CLAMP));
        this.gloss.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2 * 0.5f, 956301311, 16777215, Shader.TileMode.CLAMP));
        this.rim.setShader(new LinearGradient(0.0f, 0.0f, i, i2, new int[]{-1325400065, 352321535, 352321535, -2130706433}, new float[]{0.0f, 0.35f, 0.65f, 1.0f}, Shader.TileMode.CLAMP));
        if (UI.dark) {
            this.fill.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, -14738919, -15265006, Shader.TileMode.CLAMP));
            this.gloss.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2 * 0.5f, 285212671, 16777215, Shader.TileMode.CLAMP));
            this.rim.setShader(new LinearGradient(0.0f, 0.0f, i, i2, new int[]{822083583, 352321535, 352321535, 687865855}, new float[]{0.0f, 0.35f, 0.65f, 1.0f}, Shader.TileMode.CLAMP));
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            select(Math.max(0, Math.min(3, (int) (motionEvent.getX() / (getWidth() / 4.0f)))), true);
        }
        return true;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float f = 0.45f * height;
        this.r.set(1.0f, 1.0f, width - 1.0f, height - 1.0f);
        canvas.drawRoundRect(this.r, f, f, this.fill);
        canvas.save();
        canvas.clipRect(0.0f, 0.0f, width, 0.5f * height);
        canvas.drawRoundRect(this.r, f, f, this.gloss);
        canvas.restore();
        canvas.drawRoundRect(this.r, f, f, this.rim);
        float f2 = width / 4.0f;
        float f3 = (this.pos + 0.5f) * f2;
        float f4 = 0.43f * f2;
        float f5 = 0.38f * height;
        this.pill.setColor(UI.alpha(-11337776, 44));
        this.pillEdge.setColor(UI.alpha(-11337776, 112));
        this.r.set(f3 - f4, ((height / 2.0f) - f5) - UI.dp(getContext(), 2.0f), f3 + f4, (height / 2.0f) + f5 + UI.dp(getContext(), 2.0f));
        canvas.drawRoundRect(this.r, 0.8f * f, 0.8f * f, this.pill);
        canvas.drawRoundRect(this.r, 0.8f * f, f * 0.8f, this.pillEdge);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < 4) {
                float f6 = (i2 + 0.5f) * f2;
                float fMax = Math.max(0.0f, 1.0f - Math.abs(this.pos - i2));
                int iBlend = UI.blend(-1711276033, -11337776, fMax);
                this.icon.setColor(iBlend);
                this.label.setColor(iBlend);
                Icons.draw(canvas, this.icons[i2], f6, (0.4f * height) - (UI.dp(getContext(), 1.5f) * fMax), UI.dp(getContext(), 9.5f) * ((fMax * 0.18f * this.pop[i2]) + 0.92f), this.icon);
                canvas.drawText(this.labels[i2], f6, 0.8f * height, this.label);
                i = i2 + 1;
            } else {
                return;
            }
        }
    }
}
