.class public Lcom/x4d/magisk/NavBar;
.super Landroid/view/View;
.source "NavBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/NavBar$Listener;
    }
.end annotation


# static fields
.field private static final N:I = 0x4


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final gloss:Landroid/graphics/Paint;

.field private final icon:Landroid/graphics/Paint;

.field private final icons:[I

.field private final label:Landroid/graphics/Paint;

.field private final labels:[Ljava/lang/String;

.field private listener:Lcom/x4d/magisk/NavBar$Listener;

.field private final pill:Landroid/graphics/Paint;

.field private pillAnim:Landroid/animation/ValueAnimator;

.field private final pillEdge:Landroid/graphics/Paint;

.field private final pop:[F

.field private pos:F

.field private final r:Landroid/graphics/RectF;

.field private final rim:Landroid/graphics/Paint;

.field private sel:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 38
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Home"

    aput-object v1, v0, v4

    const-string v1, "Games"

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v2, "Config"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "More"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->labels:[Ljava/lang/String;

    .line 40
    new-array v0, v5, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->icons:[I

    .line 41
    iput v4, p0, Lcom/x4d/magisk/NavBar;->sel:I

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lcom/x4d/magisk/NavBar;->pos:F

    .line 43
    new-array v0, v5, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->pop:[F

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->fill:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->gloss:Landroid/graphics/Paint;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->pill:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->pillEdge:Landroid/graphics/Paint;

    .line 49
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    .line 51
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 53
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 54
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillEdge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillEdge:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 56
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 57
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    const v1, 0x3ff33333    # 1.9f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 58
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 59
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 60
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 61
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {p1, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 62
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    const-string v1, "sans-serif-medium"

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 63
    invoke-virtual {p0, v3}, Lcom/x4d/magisk/NavBar;->setClickable(Z)V

    .line 64
    return-void

    .line 40
    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    .line 43
    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$002(Lcom/x4d/magisk/NavBar;F)F
    .locals 0

    .prologue
    .line 15
    iput p1, p0, Lcom/x4d/magisk/NavBar;->pos:F

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/NavBar;)[F
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pop:[F

    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .prologue
    .line 131
    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 132
    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getHeight()I

    move-result v1

    int-to-float v7, v1

    .line 133
    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v7

    .line 134
    iget-object v2, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v5, v0, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v6, v7, v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 135
    iget-object v2, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 136
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 137
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v7

    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 138
    iget-object v2, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->gloss:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 139
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 140
    iget-object v2, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 141
    const/high16 v2, 0x40800000    # 4.0f

    div-float v8, v0, v2

    .line 142
    iget v0, p0, Lcom/x4d/magisk/NavBar;->pos:F

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v0, v2

    mul-float/2addr v0, v8

    .line 143
    const v2, 0x3edc28f6    # 0.43f

    mul-float/2addr v2, v8

    .line 144
    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, v7

    .line 145
    iget-object v4, p0, Lcom/x4d/magisk/NavBar;->pill:Landroid/graphics/Paint;

    const v5, -0xad0030

    const/16 v6, 0x2c

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 146
    iget-object v4, p0, Lcom/x4d/magisk/NavBar;->pillEdge:Landroid/graphics/Paint;

    const v5, -0xad0030

    const/16 v6, 0x70

    invoke-static {v5, v6}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    iget-object v4, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    sub-float v5, v0, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v7, v6

    sub-float/2addr v6, v3

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v9, v10}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v6, v9

    add-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v7, v2

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v3, v9}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v4, v5, v6, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 148
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v1

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v1

    iget-object v4, p0, Lcom/x4d/magisk/NavBar;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 149
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->r:Landroid/graphics/RectF;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v1

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v3

    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->pillEdge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 150
    const/4 v0, 0x0

    move v6, v0

    .line 153
    :goto_0
    const/4 v0, 0x4

    if-ge v6, v0, :cond_0

    .line 154
    int-to-float v0, v6

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float v2, v0, v8

    .line 155
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/x4d/magisk/NavBar;->pos:F

    int-to-float v4, v6

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 156
    const v1, -0x66000001

    const v3, -0xad0030

    invoke-static {v1, v3, v0}, Lcom/x4d/magisk/UI;->blend(IIF)I

    move-result v1

    .line 157
    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 158
    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 159
    iget-object v1, p0, Lcom/x4d/magisk/NavBar;->icons:[I

    aget v1, v1, v6

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v7

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41180000    # 9.5f

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, v5

    iget-object v5, p0, Lcom/x4d/magisk/NavBar;->pop:[F

    aget v5, v5, v6

    mul-float/2addr v0, v5

    const v5, 0x3f6b851f    # 0.92f

    add-float/2addr v0, v5

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/x4d/magisk/NavBar;->icon:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Icons;->draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V

    .line 160
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->labels:[Ljava/lang/String;

    aget-object v0, v0, v6

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v7

    iget-object v3, p0, Lcom/x4d/magisk/NavBar;->label:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 161
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    .line 165
    goto :goto_0

    .line 163
    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .prologue
    .line 106
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x42880000    # 68.0f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/NavBar;->setMeasuredDimension(II)V

    .line 107
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 9

    .prologue
    .line 111
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const v5, 0x30ffffff

    const v6, 0x14ffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 112
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->gloss:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    const v5, 0x38ffffff

    const v6, 0xffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 113
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, p1

    int-to-float v4, p2

    const/4 v5, 0x4

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    const/4 v6, 0x4

    new-array v6, v6, [F

    fill-array-data v6, :array_1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 114
    sget-boolean v0, Lcom/x4d/magisk/UI;->dark:Z

    if-eqz v0, :cond_0

    .line 115
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const v5, -0xe0e5e7

    const v6, -0xe8ecee

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 116
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->gloss:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    const v5, 0x10ffffff

    const v6, 0xffffff

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 117
    iget-object v8, p0, Lcom/x4d/magisk/NavBar;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, p1

    int-to-float v4, p2

    const/4 v5, 0x4

    new-array v5, v5, [I

    fill-array-data v5, :array_2

    const/4 v6, 0x4

    new-array v6, v6, [F

    fill-array-data v6, :array_3

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 119
    :cond_0
    return-void

    .line 113
    nop

    :array_0
    .array-data 4
        -0x4f000001
        0x14ffffff
        0x14ffffff
        -0x7f000001
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data

    .line 117
    :array_2
    .array-data 4
        0x30ffffff
        0x14ffffff
        0x14ffffff
        0x28ffffff
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .prologue
    const/4 v5, 0x1

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v5, :cond_0

    .line 124
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p0}, Lcom/x4d/magisk/NavBar;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v3, v4

    div-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0, v5}, Lcom/x4d/magisk/NavBar;->select(IZ)V

    .line 126
    :cond_0
    return v5
.end method

.method public select(IZ)V
    .locals 5

    .prologue
    const/4 v4, 0x2

    .line 71
    iget v0, p0, Lcom/x4d/magisk/NavBar;->sel:I

    if-eq p1, v0, :cond_1

    .line 72
    iput p1, p0, Lcom/x4d/magisk/NavBar;->sel:I

    .line 73
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 76
    :cond_0
    new-array v0, v4, [F

    const/4 v1, 0x0

    iget v2, p0, Lcom/x4d/magisk/NavBar;->pos:F

    aput v2, v0, v1

    const/4 v1, 0x1

    int-to-float v2, p1

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    .line 77
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x230

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 78
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    sget-object v1, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 79
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/x4d/magisk/NavBar$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/NavBar$1;-><init>(Lcom/x4d/magisk/NavBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 86
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->pillAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 87
    new-array v0, v4, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 88
    const-wide/16 v2, 0x28a

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 89
    sget-object v1, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 90
    new-instance v1, Lcom/x4d/magisk/NavBar$2;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/NavBar$2;-><init>(Lcom/x4d/magisk/NavBar;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 97
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 98
    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->listener:Lcom/x4d/magisk/NavBar$Listener;

    if-eqz v0, :cond_1

    .line 99
    iget-object v0, p0, Lcom/x4d/magisk/NavBar;->listener:Lcom/x4d/magisk/NavBar$Listener;

    invoke-interface {v0, p1}, Lcom/x4d/magisk/NavBar$Listener;->onSelect(I)V

    .line 102
    :cond_1
    return-void

    .line 87
    :array_0
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setListener(Lcom/x4d/magisk/NavBar$Listener;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/x4d/magisk/NavBar;->listener:Lcom/x4d/magisk/NavBar$Listener;

    .line 68
    return-void
.end method
