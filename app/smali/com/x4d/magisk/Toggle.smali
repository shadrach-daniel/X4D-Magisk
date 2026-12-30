.class public Lcom/x4d/magisk/Toggle;
.super Landroid/view/View;
.source "Toggle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/Toggle$Listener;
    }
.end annotation


# instance fields
.field private final accent:I

.field private anim:Landroid/animation/ValueAnimator;

.field private final edge:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private listener:Lcom/x4d/magisk/Toggle$Listener;

.field private locked:Z

.field private on:Z

.field private p:F

.field private final r:Landroid/graphics/RectF;

.field private final thumb:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    iput-boolean v0, p0, Lcom/x4d/magisk/Toggle;->locked:Z

    .line 31
    iput-boolean v0, p0, Lcom/x4d/magisk/Toggle;->on:Z

    .line 32
    const/4 v0, 0x0

    iput v0, p0, Lcom/x4d/magisk/Toggle;->p:F

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->track:Landroid/graphics/Paint;

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->edge:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->thumb:Landroid/graphics/Paint;

    .line 36
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->glow:Landroid/graphics/Paint;

    .line 37
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    .line 38
    iput p2, p0, Lcom/x4d/magisk/Toggle;->accent:I

    .line 39
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->edge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->edge:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 41
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->edge:Landroid/graphics/Paint;

    const v1, 0x33ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->thumb:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    invoke-virtual {p0, v2}, Lcom/x4d/magisk/Toggle;->setClickable(Z)V

    .line 44
    return-void
.end method

.method static synthetic access$002(Lcom/x4d/magisk/Toggle;F)F
    .locals 0

    .prologue
    .line 12
    iput p1, p0, Lcom/x4d/magisk/Toggle;->p:F

    return p1
.end method


# virtual methods
.method public flip()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 83
    iget-boolean v0, p0, Lcom/x4d/magisk/Toggle;->locked:Z

    if-eqz v0, :cond_1

    .line 90
    :cond_0
    :goto_0
    return-void

    .line 86
    :cond_1
    iget-boolean v0, p0, Lcom/x4d/magisk/Toggle;->on:Z

    if-nez v0, :cond_2

    move v0, v1

    :goto_1
    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 87
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->listener:Lcom/x4d/magisk/Toggle$Listener;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->listener:Lcom/x4d/magisk/Toggle$Listener;

    iget-boolean v1, p0, Lcom/x4d/magisk/Toggle;->on:Z

    invoke-interface {v0, v1}, Lcom/x4d/magisk/Toggle$Listener;->onChanged(Z)V

    goto :goto_0

    .line 86
    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public isOn()Z
    .locals 1

    .prologue
    .line 55
    iget-boolean v0, p0, Lcom/x4d/magisk/Toggle;->on:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .prologue
    const v10, 0x3dcccccd    # 0.1f

    const v9, 0x3ecccccd    # 0.4f

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v7, 0x3f800000    # 1.0f

    .line 110
    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 111
    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 112
    const/4 v2, 0x0

    iget v3, p0, Lcom/x4d/magisk/Toggle;->p:F

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 113
    iget-object v3, p0, Lcom/x4d/magisk/Toggle;->track:Landroid/graphics/Paint;

    const v4, 0x30ffffff

    iget v5, p0, Lcom/x4d/magisk/Toggle;->accent:I

    const/16 v6, 0xc8

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    invoke-static {v4, v5, v2}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget-object v3, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    mul-float v4, v1, v10

    sub-float v5, v0, v7

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v1

    invoke-virtual {v3, v7, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 115
    iget-object v3, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    mul-float v4, v1, v9

    mul-float v5, v1, v9

    iget-object v6, p0, Lcom/x4d/magisk/Toggle;->track:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 116
    iget-object v3, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    mul-float v4, v1, v9

    mul-float v5, v1, v9

    iget-object v6, p0, Lcom/x4d/magisk/Toggle;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 117
    const v3, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v3, v1

    .line 118
    mul-float v4, v1, v10

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    .line 119
    mul-float v5, v4, v8

    sub-float/2addr v0, v5

    mul-float v5, v8, v3

    sub-float/2addr v0, v5

    iget v5, p0, Lcom/x4d/magisk/Toggle;->p:F

    mul-float/2addr v0, v5

    add-float/2addr v0, v4

    add-float/2addr v0, v3

    .line 120
    iget v4, p0, Lcom/x4d/magisk/Toggle;->p:F

    iget v5, p0, Lcom/x4d/magisk/Toggle;->p:F

    sub-float v5, v7, v5

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v4, v5

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    .line 121
    div-float/2addr v1, v8

    .line 122
    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v2, v5

    if-lez v5, :cond_0

    .line 123
    iget-object v5, p0, Lcom/x4d/magisk/Toggle;->glow:Landroid/graphics/Paint;

    iget v6, p0, Lcom/x4d/magisk/Toggle;->accent:I

    const/high16 v7, 0x42aa0000    # 85.0f

    mul-float/2addr v2, v7

    float-to-int v2, v2

    invoke-static {v6, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    const v2, 0x3ff33333    # 1.9f

    mul-float/2addr v2, v3

    iget-object v5, p0, Lcom/x4d/magisk/Toggle;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 126
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/Toggle;->glow:Landroid/graphics/Paint;

    const/high16 v5, 0x26000000

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    iget-object v5, p0, Lcom/x4d/magisk/Toggle;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 128
    iget-object v2, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    sub-float v5, v0, v3

    div-float v6, v4, v8

    sub-float/2addr v5, v6

    sub-float v6, v1, v3

    add-float/2addr v0, v3

    div-float/2addr v4, v8

    add-float/2addr v0, v4

    add-float/2addr v1, v3

    invoke-virtual {v2, v5, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 129
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/x4d/magisk/Toggle;->thumb:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 130
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42580000    # 54.0f

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/Toggle;->setMeasuredDimension(II)V

    .line 95
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 99
    iget-boolean v1, p0, Lcom/x4d/magisk/Toggle;->locked:Z

    if-eqz v1, :cond_1

    .line 100
    const/4 v0, 0x0

    .line 105
    :cond_0
    :goto_0
    return v0

    .line 102
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->flip()V

    goto :goto_0
.end method

.method public setChecked(ZZ)V
    .locals 4

    .prologue
    .line 59
    iput-boolean p1, p0, Lcom/x4d/magisk/Toggle;->on:Z

    .line 60
    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 61
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    .line 62
    iget-object v1, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 64
    :cond_0
    if-nez p2, :cond_2

    .line 65
    iput v0, p0, Lcom/x4d/magisk/Toggle;->p:F

    .line 66
    invoke-virtual {p0}, Lcom/x4d/magisk/Toggle;->invalidate()V

    .line 80
    :goto_1
    return-void

    .line 60
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 69
    :cond_2
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget v3, p0, Lcom/x4d/magisk/Toggle;->p:F

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v0, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    .line 70
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 71
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    sget-object v1, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 72
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/x4d/magisk/Toggle$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/Toggle$1;-><init>(Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 79
    iget-object v0, p0, Lcom/x4d/magisk/Toggle;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_1
.end method

.method public setListener(Lcom/x4d/magisk/Toggle$Listener;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/x4d/magisk/Toggle;->listener:Lcom/x4d/magisk/Toggle$Listener;

    .line 48
    return-void
.end method

.method public setLocked(Z)V
    .locals 0

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/x4d/magisk/Toggle;->locked:Z

    .line 52
    return-void
.end method
