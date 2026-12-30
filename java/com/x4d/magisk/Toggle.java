package com.x4d.magisk;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class Toggle extends View {
    private final int accent;
    private ValueAnimator anim;
    private final Paint edge;
    private final Paint glow;
    private Listener listener;
    private boolean locked;
    private boolean on;
    private float p;
    private final RectF r;
    private final Paint thumb;
    private final Paint track;

    public interface Listener {
        void onChanged(boolean z);
    }

    public Toggle(Context context, int i) {
        super(context);
        this.locked = false;
        this.on = false;
        this.p = 0.0f;
        this.track = new Paint(1);
        this.edge = new Paint(1);
        this.thumb = new Paint(1);
        this.glow = new Paint(1);
        this.r = new RectF();
        this.accent = i;
        this.edge.setStyle(Paint.Style.STROKE);
        this.edge.setStrokeWidth(Math.max(1, UI.dp(context, 1.0f)));
        this.edge.setColor(872415231);
        this.thumb.setColor(-1);
        setClickable(true);
    }

    public void setListener(Listener listener) {
        this.listener = listener;
    }

    public void setLocked(boolean z) {
        this.locked = z;
    }

    public boolean isOn() {
        return this.on;
    }

    public void setChecked(boolean z, boolean z2) {
        this.on = z;
        float f = z ? 1.0f : 0.0f;
        if (this.anim != null) {
            this.anim.cancel();
        }
        if (!z2) {
            this.p = f;
            invalidate();
            return;
        }
        this.anim = ValueAnimator.ofFloat(this.p, f);
        this.anim.setDuration(450L);
        this.anim.setInterpolator(UI.SPRING);
        this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.x4d.magisk.Toggle.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                Toggle.this.p = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                Toggle.this.invalidate();
            }
        });
        this.anim.start();
    }

    public void flip() {
        if (!this.locked) {
            setChecked(!this.on, true);
            if (this.listener != null) {
                this.listener.onChanged(this.on);
            }
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(UI.dp(getContext(), 54.0f), UI.dp(getContext(), 32.0f));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.locked) {
            return false;
        }
        if (motionEvent.getAction() != 1) {
            return true;
        }
        flip();
        return true;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float fMax = Math.max(0.0f, Math.min(1.0f, this.p));
        this.track.setColor(UI.blend(822083583, UI.alpha(this.accent, 200), fMax));
        this.r.set(1.0f, height * 0.1f, width - 1.0f, 0.9f * height);
        canvas.drawRoundRect(this.r, height * 0.4f, height * 0.4f, this.track);
        canvas.drawRoundRect(this.r, height * 0.4f, height * 0.4f, this.edge);
        float f = 0.33f * height;
        float f2 = (height * 0.1f) + (0.25f * f);
        float f3 = (((width - (f2 * 2.0f)) - (2.0f * f)) * this.p) + f2 + f;
        float fMin = Math.min(1.0f, Math.abs(this.p * (1.0f - this.p)) * 4.0f) * UI.dp(getContext(), 6.0f);
        float f4 = height / 2.0f;
        if (fMax > 0.02f) {
            this.glow.setColor(UI.alpha(this.accent, (int) (fMax * 85.0f)));
            canvas.drawCircle(f3, f4, 1.9f * f, this.glow);
        }
        this.glow.setColor(637534208);
        canvas.drawCircle(f3, (0.18f * f) + f4, f, this.glow);
        this.r.set((f3 - f) - (fMin / 2.0f), f4 - f, f3 + f + (fMin / 2.0f), f4 + f);
        canvas.drawRoundRect(this.r, f, f, this.thumb);
    }
}
