.class public Lcom/x4d/magisk/OrbView;
.super Landroid/view/View;
.source "OrbView.java"


# static fields
.field public static final BOOST:I = 0x2

.field public static final OFF:I = 0x0

.field public static final WATCH:I = 0x1


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private color:I

.field private final comet:Landroid/graphics/Paint;

.field private cometShader:Landroid/graphics/SweepGradient;

.field private final core:Landroid/graphics/Paint;

.field private energy:F

.field private final glyph:Landroid/graphics/Paint;

.field private final halo:Landroid/graphics/Paint;

.field private final m:Landroid/graphics/Matrix;

.field private final rim:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/Paint;

.field private sAct:I

.field private sColor:I

.field private sR:F

.field private final spec:Landroid/graphics/Paint;

.field private state:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 37
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 38
    iput v4, p0, Lcom/x4d/magisk/OrbView;->state:I

    .line 39
    const v0, -0xa69f86

    iput v0, p0, Lcom/x4d/magisk/OrbView;->color:I

    .line 40
    iput v2, p0, Lcom/x4d/magisk/OrbView;->energy:F

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->core:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->halo:Landroid/graphics/Paint;

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->ring:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->rim:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->box:Landroid/graphics/RectF;

    .line 49
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->m:Landroid/graphics/Matrix;

    .line 50
    iput v4, p0, Lcom/x4d/magisk/OrbView;->sColor:I

    .line 51
    iput v3, p0, Lcom/x4d/magisk/OrbView;->sAct:I

    .line 52
    iput v2, p0, Lcom/x4d/magisk/OrbView;->sR:F

    .line 53
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->ring:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->ring:Landroid/graphics/Paint;

    const v1, 0x3fcccccd    # 1.6f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 55
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    const v1, 0x404ccccd    # 3.2f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 57
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 58
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 59
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->rim:Landroid/graphics/Paint;

    const v1, 0x3fb33333    # 1.4f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 60
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->rim:Landroid/graphics/Paint;

    const v1, 0x66ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 61
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    const v1, 0x4019999a    # 2.4f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 63
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 64
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 65
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 66
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 67
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 68
    return-void
.end method

.method private rebuild(FFFF)V
    .locals 10

    .prologue
    .line 80
    iget-object v7, p0, Lcom/x4d/magisk/OrbView;->halo:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    const v1, 0x40066666    # 2.1f

    mul-float v3, p3, v1

    iget v1, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/high16 v2, 0x42400000    # 48.0f

    const/high16 v4, 0x42aa0000    # 85.0f

    mul-float/2addr v4, p4

    add-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v4

    iget v1, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 81
    iget-object v7, p0, Lcom/x4d/magisk/OrbView;->core:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    const v3, 0x3fb33333    # 1.4f

    mul-float/2addr v3, p3

    const/4 v4, 0x3

    new-array v4, v4, [I

    const/4 v5, 0x0

    iget v6, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/4 v8, -0x1

    const v9, 0x3f0ccccd    # 0.55f

    invoke-static {v6, v8, v9}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v6

    aput v6, v4, v5

    const/4 v5, 0x1

    iget v6, p0, Lcom/x4d/magisk/OrbView;->color:I

    aput v6, v4, v5

    const/4 v5, 0x2

    iget v6, p0, Lcom/x4d/magisk/OrbView;->color:I

    const v8, -0xfaf9f1

    const v9, 0x3f266666    # 0.65f

    invoke-static {v6, v8, v9}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v6

    aput v6, v4, v5

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_0

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 82
    new-instance v0, Landroid/graphics/SweepGradient;

    const/4 v1, 0x3

    new-array v1, v1, [I

    const/4 v2, 0x0

    iget v3, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x2

    const/4 v3, -0x1

    const/high16 v4, 0x43600000    # 224.0f

    mul-float/2addr v4, p4

    float-to-int v4, v4

    invoke-static {v3, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x3

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    invoke-direct {v0, p1, p2, v1, v2}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v0, p0, Lcom/x4d/magisk/OrbView;->cometShader:Landroid/graphics/SweepGradient;

    .line 83
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->cometShader:Landroid/graphics/SweepGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 84
    return-void

    .line 81
    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    .line 82
    :array_1
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .prologue
    .line 89
    invoke-virtual {p0}, Lcom/x4d/magisk/OrbView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 90
    invoke-virtual {p0}, Lcom/x4d/magisk/OrbView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 91
    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v0, v2

    .line 92
    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v1, v2

    .line 93
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3e8a3d71    # 0.27f

    mul-float v8, v0, v1

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    rem-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float v9, v0, v1

    .line 95
    iget v0, p0, Lcom/x4d/magisk/OrbView;->state:I

    if-nez v0, :cond_2

    .line 96
    const v0, -0xa69f86

    .line 100
    :goto_0
    iget v1, p0, Lcom/x4d/magisk/OrbView;->color:I

    const v2, 0x3d8f5c29    # 0.07f

    invoke-static {v1, v0, v2}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/OrbView;->color:I

    .line 101
    iget v0, p0, Lcom/x4d/magisk/OrbView;->energy:F

    iget v1, p0, Lcom/x4d/magisk/OrbView;->state:I

    int-to-float v1, v1

    iget v2, p0, Lcom/x4d/magisk/OrbView;->energy:F

    sub-float/2addr v1, v2

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/OrbView;->energy:F

    .line 102
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/x4d/magisk/OrbView;->energy:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 103
    const/4 v0, 0x0

    iget v1, p0, Lcom/x4d/magisk/OrbView;->energy:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 104
    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr v0, v10

    float-to-int v0, v0

    .line 105
    iget v1, p0, Lcom/x4d/magisk/OrbView;->color:I

    iget v2, p0, Lcom/x4d/magisk/OrbView;->sColor:I

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/x4d/magisk/OrbView;->sAct:I

    if-ne v0, v1, :cond_0

    iget v1, p0, Lcom/x4d/magisk/OrbView;->sR:F

    cmpl-float v1, v8, v1

    if-eqz v1, :cond_1

    .line 106
    :cond_0
    invoke-direct {p0, v6, v7, v8, v10}, Lcom/x4d/magisk/OrbView;->rebuild(FFFF)V

    .line 107
    iget v1, p0, Lcom/x4d/magisk/OrbView;->color:I

    iput v1, p0, Lcom/x4d/magisk/OrbView;->sColor:I

    .line 108
    iput v0, p0, Lcom/x4d/magisk/OrbView;->sAct:I

    .line 109
    iput v8, p0, Lcom/x4d/magisk/OrbView;->sR:F

    .line 111
    :cond_1
    const v0, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v10, v0

    if-lez v0, :cond_4

    .line 112
    const v0, 0x3e8f5c29    # 0.28f

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v11

    add-float/2addr v1, v0

    .line 113
    const/4 v0, 0x0

    :goto_1
    const/4 v2, 0x3

    if-ge v0, v2, :cond_4

    .line 114
    mul-float v2, v9, v1

    int-to-float v3, v0

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    rem-float/2addr v2, v3

    .line 115
    iget-object v3, p0, Lcom/x4d/magisk/OrbView;->ring:Landroid/graphics/Paint;

    iget v4, p0, Lcom/x4d/magisk/OrbView;->color:I

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v2

    const/high16 v12, 0x43200000    # 160.0f

    mul-float/2addr v5, v12

    mul-float/2addr v5, v10

    float-to-int v5, v5

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    const v3, 0x3f866666    # 1.05f

    add-float/2addr v2, v3

    mul-float/2addr v2, v8

    iget-object v3, p0, Lcom/x4d/magisk/OrbView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 113
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 98
    :cond_2
    iget v0, p0, Lcom/x4d/magisk/OrbView;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    const v0, -0xb21c01

    goto/16 :goto_0

    :cond_3
    const v0, -0xad0030

    goto/16 :goto_0

    .line 119
    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3d75c28f    # 0.06f

    const v2, 0x3fb33333    # 1.4f

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    mul-float/2addr v2, v9

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 120
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 121
    invoke-virtual {p1, v0, v0, v6, v7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 122
    const v0, 0x40066666    # 2.1f

    mul-float/2addr v0, v8

    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->halo:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 123
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->core:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 124
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 125
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 126
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->box:Landroid/graphics/RectF;

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v8

    sub-float v1, v6, v1

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v8

    sub-float v2, v7, v2

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v8

    add-float/2addr v3, v6

    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 127
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    const-wide v2, 0x405b800000000000L    # 110.0

    const-wide/high16 v4, 0x4049000000000000L    # 50.0

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr v1, v9

    float-to-double v12, v1

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v4, v12

    add-double/2addr v2, v4

    double-to-int v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 128
    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->box:Landroid/graphics/RectF;

    const/high16 v2, 0x434d0000    # 205.0f

    const/high16 v3, 0x425c0000    # 55.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/x4d/magisk/OrbView;->spec:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 129
    const v0, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v10, v0

    if-lez v0, :cond_5

    .line 130
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->m:Landroid/graphics/Matrix;

    const/high16 v1, 0x42700000    # 60.0f

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr v2, v11

    add-float/2addr v1, v2

    mul-float/2addr v1, v9

    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr v1, v2

    invoke-virtual {v0, v1, v6, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 131
    iget-object v0, p0, Lcom/x4d/magisk/OrbView;->cometShader:Landroid/graphics/SweepGradient;

    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 132
    const v0, 0x3fa8f5c3    # 1.32f

    mul-float/2addr v0, v8

    .line 133
    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->box:Landroid/graphics/RectF;

    sub-float v2, v6, v0

    sub-float v3, v7, v0

    add-float v4, v6, v0

    add-float/2addr v0, v7

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 134
    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->box:Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/x4d/magisk/OrbView;->comet:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 136
    :cond_5
    iget-object v1, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    const/4 v2, -0x1

    iget v0, p0, Lcom/x4d/magisk/OrbView;->state:I

    if-nez v0, :cond_6

    const/16 v0, 0x90

    :goto_2
    invoke-static {v2, v0}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 137
    iget v0, p0, Lcom/x4d/magisk/OrbView;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v1, 0x4

    :goto_3
    const v0, 0x3ed70a3d    # 0.42f

    mul-float v4, v8, v0

    iget-object v5, p0, Lcom/x4d/magisk/OrbView;->glyph:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v6

    move v3, v7

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Icons;->draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V

    .line 138
    invoke-virtual {p0}, Lcom/x4d/magisk/OrbView;->postInvalidateOnAnimation()V

    .line 139
    return-void

    .line 136
    :cond_6
    const/16 v0, 0xf0

    goto :goto_2

    .line 137
    :cond_7
    const/4 v1, 0x3

    goto :goto_3
.end method

.method protected onMeasure(II)V
    .locals 3

    .prologue
    .line 76
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/x4d/magisk/OrbView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x43660000    # 230.0f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/OrbView;->setMeasuredDimension(II)V

    .line 77
    return-void
.end method

.method public setState(I)V
    .locals 0

    .prologue
    .line 71
    iput p1, p0, Lcom/x4d/magisk/OrbView;->state:I

    .line 72
    return-void
.end method
