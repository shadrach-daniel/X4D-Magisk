package com.x4d.magisk;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
public final class Icons {
    public static final int BOLT = 4;
    public static final int GAMES = 1;
    public static final int HOME = 0;
    public static final int SHIELD = 3;
    public static final int TUNE = 2;
    private static final Path path = new Path();
    private static final RectF rf = new RectF();

    private Icons() {
    }

    public static void draw(Canvas canvas, int i, float f, float f2, float f3, Paint paint) {
        path.reset();
        switch (i) {
            case 0:
                paint.setStyle(Paint.Style.STROKE);
                path.moveTo(f - f3, f2 - (f3 * 0.05f));
                path.lineTo(f, f2 - f3);
                path.lineTo(f + f3, f2 - (f3 * 0.05f));
                canvas.drawPath(path, paint);
                path.reset();
                path.moveTo(f - (f3 * 0.7f), f2 - (0.3f * f3));
                path.lineTo(f - (f3 * 0.7f), (0.9f * f3) + f2);
                path.lineTo((f3 * 0.7f) + f, (0.9f * f3) + f2);
                path.lineTo((f3 * 0.7f) + f, f2 - (0.3f * f3));
                canvas.drawPath(path, paint);
                rf.set(f - (0.22f * f3), (0.3f * f3) + f2, (0.22f * f3) + f, (0.9f * f3) + f2);
                canvas.drawRect(rf, paint);
                break;
            case 1:
                paint.setStyle(Paint.Style.STROKE);
                rf.set(f - f3, f2 - (f3 * 0.55f), f + f3, (f3 * 0.6f) + f2);
                canvas.drawRoundRect(rf, f3 * 0.55f, f3 * 0.55f, paint);
                canvas.drawLine(f - (0.58f * f3), f2 + (0.03f * f3), f - (0.12f * f3), f2 + (0.03f * f3), paint);
                canvas.drawLine(f - (0.35f * f3), f2 - (0.2f * f3), f - (0.35f * f3), f2 + (0.26f * f3), paint);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle((0.28f * f3) + f, f2 - (f3 * 0.1f), 0.12f * f3, paint);
                canvas.drawCircle((f3 * 0.55f) + f, (0.14f * f3) + f2, 0.12f * f3, paint);
                break;
            case 2:
                paint.setStyle(Paint.Style.STROKE);
                canvas.drawLine(f - f3, f2 - (f3 * 0.6f), f + f3, f2 - (f3 * 0.6f), paint);
                canvas.drawLine(f - f3, f2, f + f3, f2, paint);
                canvas.drawLine(f - f3, f2 + (f3 * 0.6f), f + f3, f2 + (f3 * 0.6f), paint);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(f - (0.3f * f3), f2 - (f3 * 0.6f), 0.24f * f3, paint);
                canvas.drawCircle((0.4f * f3) + f, f2, 0.24f * f3, paint);
                canvas.drawCircle(f - (f3 * 0.1f), (f3 * 0.6f) + f2, 0.24f * f3, paint);
                break;
            case 3:
                paint.setStyle(Paint.Style.STROKE);
                path.moveTo(f, f2 - f3);
                path.lineTo((0.85f * f3) + f, f2 - (f3 * 0.6f));
                path.lineTo((0.85f * f3) + f, (f3 * 0.1f) + f2);
                path.quadTo((0.85f * f3) + f, (f3 * 0.7f) + f2, f, f2 + f3);
                path.quadTo(f - (0.85f * f3), (f3 * 0.7f) + f2, f - (0.85f * f3), (f3 * 0.1f) + f2);
                path.lineTo(f - (0.85f * f3), f2 - (f3 * 0.6f));
                path.close();
                canvas.drawPath(path, paint);
                path.reset();
                path.moveTo(f - (0.32f * f3), (f3 * 0.05f) + f2);
                path.lineTo(f - (f3 * 0.05f), (0.32f * f3) + f2);
                path.lineTo((0.36f * f3) + f, f2 - (0.2f * f3));
                canvas.drawPath(path, paint);
                break;
            default:
                paint.setStyle(Paint.Style.FILL);
                path.moveTo((0.2f * f3) + f, f2 - f3);
                path.lineTo(f - (f3 * 0.55f), (f3 * 0.1f) + f2);
                path.lineTo(f - (f3 * 0.05f), (f3 * 0.1f) + f2);
                path.lineTo(f - (0.2f * f3), f2 + f3);
                path.lineTo((f3 * 0.55f) + f, f2 - (0.15f * f3));
                path.lineTo((f3 * 0.05f) + f, f2 - (0.15f * f3));
                path.close();
                canvas.drawPath(path, paint);
                break;
        }
    }
}
