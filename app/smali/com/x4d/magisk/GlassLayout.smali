.class public Lcom/x4d/magisk/GlassLayout;
.super Landroid/widget/LinearLayout;
.source "GlassLayout.java"


# instance fields
.field private active:Z

.field private final bevel:Landroid/graphics/Paint;

.field private final bevelInset:F

.field private busy:Z

.field private calm:Z

.field private final caustic:Landroid/graphics/Paint;

.field private final clip:Landroid/graphics/Path;

.field private final crest:Landroid/graphics/Paint;

.field private final crestPath:Landroid/graphics/Path;

.field private final dome:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private flash:F

.field private final flashP:Landroid/graphics/Paint;

.field private final glint:Landroid/graphics/Paint;

.field private glintShader:Landroid/graphics/SweepGradient;

.field private final in:Landroid/graphics/RectF;

.field private lastT:J

.field private final loc:[I

.field private final m:Landroid/graphics/Matrix;

.field private final phase:J

.field private final r:Landroid/graphics/RectF;

.field private final radius:F

.field private final rim:Landroid/graphics/Paint;

.field private final ripple:Landroid/graphics/Paint;

.field private rippleOn:Z

.field private rippleStart:J

.field private rx:F

.field private ry:F

.field private final sheen:Landroid/graphics/Paint;

.field private sheenShader:Landroid/graphics/LinearGradient;

.field private final tint:I

.field private final touch:Landroid/graphics/Paint;

.field private touchAmt:F

.field private touchShader:Landroid/graphics/RadialGradient;

.field private touching:Z

.field private final wave:Landroid/graphics/Path;

.field private final waveBack:Landroid/graphics/Paint;

.field private final waveFill:Landroid/graphics/Paint;

.field private waveLevel:F

.field private wavePhase:F


# direct methods
.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 64
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->fill:Landroid/graphics/Paint;

    .line 66
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->dome:Landroid/graphics/Paint;

    .line 67
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->caustic:Landroid/graphics/Paint;

    .line 68
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->sheen:Landroid/graphics/Paint;

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->ripple:Landroid/graphics/Paint;

    .line 73
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touch:Landroid/graphics/Paint;

    .line 74
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    .line 75
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->in:Landroid/graphics/RectF;

    .line 76
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->clip:Landroid/graphics/Path;

    .line 77
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    .line 78
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->loc:[I

    .line 79
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x40c1940000000000L    # 9000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->phase:J

    .line 80
    iput-boolean v5, p0, Lcom/x4d/magisk/GlassLayout;->rippleOn:Z

    .line 81
    iput-boolean v5, p0, Lcom/x4d/magisk/GlassLayout;->touching:Z

    .line 82
    iput v6, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    .line 83
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    .line 84
    iput-boolean v5, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    .line 85
    iput-boolean v5, p0, Lcom/x4d/magisk/GlassLayout;->active:Z

    .line 86
    iput-boolean v5, p0, Lcom/x4d/magisk/GlassLayout;->calm:Z

    .line 87
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->lastT:J

    .line 88
    iput v6, p0, Lcom/x4d/magisk/GlassLayout;->wavePhase:F

    .line 89
    iput v6, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    .line 90
    iput v6, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    .line 91
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->waveFill:Landroid/graphics/Paint;

    .line 92
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->waveBack:Landroid/graphics/Paint;

    .line 93
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->crest:Landroid/graphics/Paint;

    .line 94
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->flashP:Landroid/graphics/Paint;

    .line 95
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    .line 96
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->crestPath:Landroid/graphics/Path;

    .line 97
    invoke-static {p1, p2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    .line 98
    iput p3, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    .line 99
    const/high16 v0, 0x40200000    # 2.5f

    invoke-static {p1, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    .line 100
    invoke-virtual {p0, v5}, Lcom/x4d/magisk/GlassLayout;->setWillNotDraw(Z)V

    .line 101
    invoke-virtual {p0, v4}, Lcom/x4d/magisk/GlassLayout;->setOrientation(I)V

    .line 102
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 103
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    const v1, 0x3fb33333    # 1.4f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 105
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 106
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 107
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 108
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 109
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->crest:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 110
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->crest:Landroid/graphics/Paint;

    const v1, 0x3fcccccd    # 1.6f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 111
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->crest:Landroid/graphics/Paint;

    const v1, -0x47000001

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 112
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->waveBack:Landroid/graphics/Paint;

    const/16 v1, 0x38

    invoke-static {p3, v1}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 113
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->flashP:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    return-void
.end method

.method private drawWave(Landroid/graphics/Canvas;IIFFFLandroid/graphics/Paint;Landroid/graphics/Paint;)V
    .locals 10

    .prologue
    .line 190
    int-to-float v2, p3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p4

    mul-float v4, v2, v3

    .line 191
    const-wide v2, 0x402197c987c952c4L    # 8.79645943005142

    const/4 v5, 0x1

    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-double v6, v5

    div-double/2addr v2, v6

    double-to-float v5, v2

    .line 192
    const/high16 v2, 0x40000000    # 2.0f

    int-to-float v3, p2

    const/high16 v6, 0x42400000    # 48.0f

    div-float/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 193
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 194
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->crestPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 195
    float-to-double v6, p5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    mul-float v2, v2, p6

    add-float/2addr v2, v4

    .line 196
    iget-object v6, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    const/4 v7, 0x0

    int-to-float v8, p3

    invoke-virtual {v6, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 197
    iget-object v6, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 198
    iget-object v6, p0, Lcom/x4d/magisk/GlassLayout;->crestPath:Landroid/graphics/Path;

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v2}, Landroid/graphics/Path;->moveTo(FF)V

    move v2, v3

    .line 199
    :goto_0
    int-to-float v6, p2

    add-float/2addr v6, v3

    cmpg-float v6, v2, v6

    if-gez v6, :cond_0

    .line 200
    int-to-float v6, p2

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 201
    mul-float v7, v6, v5

    add-float/2addr v7, p5

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float v7, v7, p6

    add-float/2addr v7, v4

    .line 202
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    invoke-virtual {v8, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 203
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->crestPath:Landroid/graphics/Path;

    invoke-virtual {v8, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 199
    add-float/2addr v2, v3

    goto :goto_0

    .line 205
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    int-to-float v3, p2

    int-to-float v4, p3

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 206
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 207
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->wave:Landroid/graphics/Path;

    move-object/from16 v0, p7

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 208
    if-eqz p8, :cond_1

    .line 209
    iget-object v2, p0, Lcom/x4d/magisk/GlassLayout;->crestPath:Landroid/graphics/Path;

    move-object/from16 v0, p8

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 211
    :cond_1
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 171
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleOn:Z

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 173
    if-nez v0, :cond_2

    .line 174
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->rx:F

    .line 175
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->ry:F

    .line 176
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    .line 177
    iput-boolean v2, p0, Lcom/x4d/magisk/GlassLayout;->touching:Z

    .line 184
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->invalidate()V

    .line 186
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 178
    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 179
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->rx:F

    .line 180
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->ry:F

    goto :goto_0

    .line 181
    :cond_3
    if-eq v0, v2, :cond_4

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 182
    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->touching:Z

    goto :goto_0
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 21
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 21
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 21
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .locals 1

    .prologue
    .line 21
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .prologue
    .line 216
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->getWidth()I

    move-result v9

    .line 217
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->getHeight()I

    move-result v10

    .line 218
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 219
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    const v1, 0x3f333333    # 0.7f

    const v2, 0x3f333333    # 0.7f

    int-to-float v3, v9

    const v4, 0x3f333333    # 0.7f

    sub-float/2addr v3, v4

    int-to-float v4, v10

    const v5, 0x3f333333    # 0.7f

    sub-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 220
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 221
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 222
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 223
    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, v9

    int-to-float v0, v10

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/x4d/magisk/GlassLayout;->dome:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 224
    const/4 v1, 0x0

    int-to-float v0, v10

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    int-to-float v3, v9

    int-to-float v4, v10

    iget-object v5, p0, Lcom/x4d/magisk/GlassLayout;->caustic:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 225
    iget-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->lastT:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 226
    :goto_0
    iput-wide v12, p0, Lcom/x4d/magisk/GlassLayout;->lastT:J

    .line 227
    iget-boolean v1, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-eqz v1, :cond_9

    const v1, 0x40866666    # 4.2f

    :goto_1
    mul-float/2addr v0, v1

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->wavePhase:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->wavePhase:F

    .line 228
    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    .line 229
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-eqz v0, :cond_a

    .line 230
    const v0, 0x3f19999a    # 0.6f

    .line 234
    :goto_2
    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    sub-float/2addr v0, v2

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    .line 235
    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 236
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-eqz v0, :cond_c

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40900000    # 4.5f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const v1, 0x3f266666    # 0.65f

    const v2, 0x3eb33333    # 0.35f

    long-to-float v3, v12

    const/high16 v4, 0x44610000    # 900.0f

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    mul-float v11, v0, v1

    .line 237
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    const v2, 0x3d8f5c29    # 0.07f

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->wavePhase:F

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    const v1, 0x3fd9999a    # 1.7f

    add-float v5, v0, v1

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float v6, v11, v0

    iget-object v7, p0, Lcom/x4d/magisk/GlassLayout;->waveBack:Landroid/graphics/Paint;

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, v9

    move v3, v10

    invoke-direct/range {v0 .. v8}, Lcom/x4d/magisk/GlassLayout;->drawWave(Landroid/graphics/Canvas;IIFFFLandroid/graphics/Paint;Landroid/graphics/Paint;)V

    .line 238
    iget v4, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    iget v5, p0, Lcom/x4d/magisk/GlassLayout;->wavePhase:F

    iget-object v7, p0, Lcom/x4d/magisk/GlassLayout;->waveFill:Landroid/graphics/Paint;

    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->crest:Landroid/graphics/Paint;

    move-object v0, p0

    move-object v1, p1

    move v2, v9

    move v3, v10

    move v6, v11

    invoke-direct/range {v0 .. v8}, Lcom/x4d/magisk/GlassLayout;->drawWave(Landroid/graphics/Canvas;IIFFFLandroid/graphics/Paint;Landroid/graphics/Paint;)V

    .line 240
    :cond_0
    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 241
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->flashP:Landroid/graphics/Paint;

    const/high16 v1, 0x42dc0000    # 110.0f

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 242
    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, v9

    int-to-float v4, v10

    iget-object v5, p0, Lcom/x4d/magisk/GlassLayout;->flashP:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 243
    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    .line 245
    :cond_1
    const/high16 v0, -0x40800000    # -1.0f

    .line 246
    iget-boolean v1, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-eqz v1, :cond_d

    .line 247
    const-wide/16 v0, 0x514

    rem-long v0, v12, v0

    long-to-float v0, v0

    const v1, 0x44a28000    # 1300.0f

    div-float/2addr v0, v1

    .line 254
    :cond_2
    :goto_4
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_3

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->sheenShader:Landroid/graphics/LinearGradient;

    if-eqz v1, :cond_3

    .line 255
    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    int-to-float v2, v9

    mul-float/2addr v0, v2

    const v2, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v2

    neg-int v2, v9

    int-to-float v2, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    int-to-float v2, v10

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 256
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->sheenShader:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 257
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->sheen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 259
    :cond_3
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->touching:Z

    if-eqz v0, :cond_e

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_5
    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    sub-float/2addr v0, v1

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    .line 260
    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touchShader:Landroid/graphics/RadialGradient;

    if-eqz v0, :cond_4

    .line 261
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->rx:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->ry:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 262
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touchShader:Landroid/graphics/RadialGradient;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 263
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touch:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 264
    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, v9

    int-to-float v4, v10

    iget-object v5, p0, Lcom/x4d/magisk/GlassLayout;->touch:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 266
    :cond_4
    iget-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_5

    .line 267
    iget-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    sub-long v0, v12, v0

    long-to-float v0, v0

    const/high16 v1, 0x44480000    # 800.0f

    div-float/2addr v0, v1

    .line 268
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_f

    .line 269
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    .line 275
    :cond_5
    :goto_6
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 276
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->in:Landroid/graphics/RectF;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    int-to-float v3, v9

    iget v4, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    sub-float/2addr v3, v4

    int-to-float v4, v10

    iget v5, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    sub-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 277
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->in:Landroid/graphics/RectF;

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v3, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v4, p0, Lcom/x4d/magisk/GlassLayout;->bevelInset:F

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 278
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 279
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->loc:[I

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/GlassLayout;->getLocationOnScreen([I)V

    .line 280
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42dc0000    # 110.0f

    mul-float/2addr v1, v2

    iget-wide v2, p0, Lcom/x4d/magisk/GlassLayout;->phase:J

    add-long/2addr v2, v12

    const-wide/16 v4, 0x2328

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x460ca000    # 9000.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    int-to-float v2, v9

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    int-to-float v3, v10

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 281
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glintShader:Landroid/graphics/SweepGradient;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 282
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    const/high16 v1, 0x433e0000    # 190.0f

    const/high16 v2, 0x42820000    # 65.0f

    iget v3, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 283
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 284
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->calm:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->active:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->touching:Z

    if-nez v0, :cond_6

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->touchAmt:F

    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->waveLevel:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget-wide v0, p0, Lcom/x4d/magisk/GlassLayout;->rippleStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    .line 285
    :cond_6
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->postInvalidateOnAnimation()V

    .line 287
    :cond_7
    return-void

    .line 225
    :cond_8
    const v0, 0x3dcccccd    # 0.1f

    iget-wide v2, p0, Lcom/x4d/magisk/GlassLayout;->lastT:J

    sub-long v2, v12, v2

    long-to-float v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto/16 :goto_0

    .line 227
    :cond_9
    const v1, 0x3fa66666    # 1.3f

    goto/16 :goto_1

    .line 232
    :cond_a
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->active:Z

    if-eqz v0, :cond_b

    const v0, 0x3e99999a    # 0.3f

    goto/16 :goto_2

    :cond_b
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 236
    :cond_c
    const v0, 0x3f333333    # 0.7f

    goto/16 :goto_3

    .line 249
    :cond_d
    iget-wide v2, p0, Lcom/x4d/magisk/GlassLayout;->phase:J

    add-long/2addr v2, v12

    const-wide/16 v4, 0x1f40

    rem-long/2addr v2, v4

    long-to-float v1, v2

    const/high16 v2, 0x45fa0000    # 8000.0f

    div-float/2addr v1, v2

    .line 250
    const v2, 0x3eb33333    # 0.35f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_2

    .line 251
    const v0, 0x3eb33333    # 0.35f

    div-float v0, v1, v0

    goto/16 :goto_4

    .line 259
    :cond_e
    const/4 v0, 0x0

    goto/16 :goto_5

    .line 271
    :cond_f
    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->ripple:Landroid/graphics/Paint;

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v0

    const/high16 v4, 0x43020000    # 130.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v2, v3}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 272
    iget v1, p0, Lcom/x4d/magisk/GlassLayout;->rx:F

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->ry:F

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v0

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v0, v5, v0

    mul-float/2addr v0, v4

    sub-float v0, v3, v0

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    const v3, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, v3

    iget-object v3, p0, Lcom/x4d/magisk/GlassLayout;->ripple:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6
.end method

.method protected onSizeChanged(IIII)V
    .locals 10

    .prologue
    .line 140
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, p1

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v4

    int-to-float v4, p2

    const/4 v5, 0x3

    new-array v5, v5, [I

    const/4 v6, 0x0

    iget v7, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v9, 0x3a

    invoke-static {v7, v9}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v7

    aput v7, v5, v6

    const/4 v6, 0x1

    iget v7, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v9, 0x12

    invoke-static {v7, v9}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v7

    aput v7, v5, v6

    const/4 v6, 0x2

    iget v7, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v9, 0x26

    invoke-static {v7, v9}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v7

    aput v7, v5, v6

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 141
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->dome:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v5

    const v5, 0x4cffffff    # 1.3421772E8f

    const v6, 0xffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 142
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->caustic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    int-to-float v2, p2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    int-to-float v4, p2

    iget v5, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    iget v6, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v7, 0x46

    invoke-static {v6, v7}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 143
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, p1

    int-to-float v4, p2

    const/4 v5, 0x4

    new-array v5, v5, [I

    fill-array-data v5, :array_1

    const/4 v6, 0x4

    new-array v6, v6, [F

    fill-array-data v6, :array_2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 144
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const v5, 0x34ffffff

    const v6, 0x6ffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 145
    new-instance v0, Landroid/graphics/SweepGradient;

    int-to-float v1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    int-to-float v2, p2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/4 v3, 0x4

    new-array v3, v3, [I

    fill-array-data v3, :array_3

    const/4 v4, 0x4

    new-array v4, v4, [F

    fill-array-data v4, :array_4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glintShader:Landroid/graphics/SweepGradient;

    .line 146
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->glintShader:Landroid/graphics/SweepGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    const/high16 v0, 0x3f800000    # 1.0f

    int-to-float v1, p1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 148
    new-instance v0, Landroid/graphics/LinearGradient;

    neg-float v1, v3

    neg-float v2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v3

    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_5

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->sheenShader:Landroid/graphics/LinearGradient;

    .line 149
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->sheen:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->sheenShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 150
    new-instance v0, Landroid/graphics/RadialGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x43020000    # 130.0f

    invoke-static {v3, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x66ffffff

    const v5, 0xffffff

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touchShader:Landroid/graphics/RadialGradient;

    .line 151
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->touch:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/x4d/magisk/GlassLayout;->touchShader:Landroid/graphics/RadialGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 152
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->waveFill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    int-to-float v2, p2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    int-to-float v4, p2

    iget v5, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v6, 0xa8

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    iget v6, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v7, 0x44

    invoke-static {v6, v7}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 153
    sget-boolean v0, Lcom/x4d/magisk/UI;->dark:Z

    if-eqz v0, :cond_0

    .line 154
    const v1, -0xe3e7e9

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v2, 0xff

    invoke-static {v0, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v0

    const/high16 v2, -0x1000000

    or-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->calm:Z

    if-eqz v0, :cond_1

    const v0, 0x3d8f5c29    # 0.07f

    :goto_0
    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v5

    .line 155
    const v1, -0xeaeef0

    iget v0, p0, Lcom/x4d/magisk/GlassLayout;->tint:I

    const/16 v2, 0xff

    invoke-static {v0, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v0

    const/high16 v2, -0x1000000

    or-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->calm:Z

    if-eqz v0, :cond_2

    const v0, 0x3d23d70a    # 0.04f

    :goto_1
    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v6

    .line 156
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 157
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->dome:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v5

    const v5, 0xcffffff

    const v6, 0xffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 158
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->caustic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    int-to-float v2, p2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    int-to-float v4, p2

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 159
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, p1

    int-to-float v4, p2

    const/4 v5, 0x4

    new-array v5, v5, [I

    fill-array-data v5, :array_7

    const/4 v6, 0x4

    new-array v6, v6, [F

    fill-array-data v6, :array_8

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 160
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->bevel:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 161
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->glint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 162
    iget-object v8, p0, Lcom/x4d/magisk/GlassLayout;->sheen:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 163
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/GlassLayout;->sheenShader:Landroid/graphics/LinearGradient;

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 166
    iget-object v0, p0, Lcom/x4d/magisk/GlassLayout;->clip:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p1

    int-to-float v5, p2

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v2, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    iget v3, p0, Lcom/x4d/magisk/GlassLayout;->radius:F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 167
    return-void

    .line 154
    :cond_1
    const v0, 0x3e851eb8    # 0.26f

    goto/16 :goto_0

    .line 155
    :cond_2
    const v0, 0x3e23d70a    # 0.16f

    goto/16 :goto_1

    .line 140
    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    .line 143
    :array_1
    .array-data 4
        -0x47000001
        0x12ffffff
        0x12ffffff
        -0x77000001
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3eb851ec    # 0.36f
        0x3f23d70a    # 0.64f
        0x3f800000    # 1.0f
    .end array-data

    .line 145
    :array_3
    .array-data 4
        0xffffff
        0xffffff
        -0xd000001
        0xffffff
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3f4ccccd    # 0.8f
        0x3f6b851f    # 0.92f
        0x3f800000    # 1.0f
    .end array-data

    .line 148
    :array_5
    .array-data 4
        0xffffff
        0x26ffffff
        0xffffff
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 159
    :array_7
    .array-data 4
        0x2effffff
        0x14ffffff
        0x14ffffff
        0x24ffffff
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x3eb851ec    # 0.36f
        0x3f23d70a    # 0.64f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setActive(Z)V
    .locals 0

    .prologue
    .line 125
    iput-boolean p1, p0, Lcom/x4d/magisk/GlassLayout;->active:Z

    .line 126
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->invalidate()V

    .line 127
    return-void
.end method

.method public setBusy(Z)V
    .locals 1

    .prologue
    .line 117
    iget-boolean v0, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 118
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/x4d/magisk/GlassLayout;->flash:F

    .line 120
    :cond_0
    iput-boolean p1, p0, Lcom/x4d/magisk/GlassLayout;->busy:Z

    .line 121
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->invalidate()V

    .line 122
    return-void
.end method

.method public setCalm(Z)V
    .locals 0

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/x4d/magisk/GlassLayout;->calm:Z

    .line 131
    invoke-virtual {p0}, Lcom/x4d/magisk/GlassLayout;->invalidate()V

    .line 132
    return-void
.end method

.method public setRipple(Z)V
    .locals 0

    .prologue
    .line 135
    iput-boolean p1, p0, Lcom/x4d/magisk/GlassLayout;->rippleOn:Z

    .line 136
    return-void
.end method
