.class public Lcom/x4d/magisk/LiquidBackground;
.super Landroid/view/View;
.source "LiquidBackground.java"


# static fields
.field private static final N:I = 0x5


# instance fields
.field private accent:I

.field private final ax:[F

.field private final ay:[F

.field private final colors:[I

.field private final cx:[F

.field private final cy:[F

.field private final dst:Landroid/graphics/RectF;

.field private final fx:[F

.field private final fy:[F

.field private final half:Landroid/graphics/Paint;

.field private final ph:[F

.field private final pools:[Landroid/graphics/Paint;

.field private final radius:[F

.field private final rk:[F

.field private scroll:F

.field private scrollShown:F

.field private wall:Landroid/graphics/Bitmap;

.field private wallStamp:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v5, 0x5

    .line 66
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->half:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->dst:Landroid/graphics/RectF;

    .line 67
    new-array v0, v5, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->colors:[I

    .line 68
    new-array v0, v5, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->rk:[F

    .line 69
    new-array v0, v5, [F

    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->cx:[F

    .line 70
    new-array v0, v5, [F

    fill-array-data v0, :array_3

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->cy:[F

    .line 71
    new-array v0, v5, [F

    fill-array-data v0, :array_4

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->ax:[F

    .line 72
    new-array v0, v5, [F

    fill-array-data v0, :array_5

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->ay:[F

    .line 73
    new-array v0, v5, [F

    fill-array-data v0, :array_6

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->fx:[F

    .line 74
    new-array v0, v5, [F

    fill-array-data v0, :array_7

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->fy:[F

    .line 75
    new-array v0, v5, [F

    fill-array-data v0, :array_8

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->ph:[F

    .line 76
    new-array v0, v5, [Landroid/graphics/Paint;

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    .line 77
    new-array v0, v5, [F

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->radius:[F

    .line 78
    iput v2, p0, Lcom/x4d/magisk/LiquidBackground;->scroll:F

    .line 79
    iput v2, p0, Lcom/x4d/magisk/LiquidBackground;->scrollShown:F

    .line 80
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 81
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v5, :cond_0

    .line 82
    iget-object v2, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    aput-object v3, v2, v0

    .line 83
    iget-object v2, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 85
    :cond_0
    return-void

    .line 67
    :array_0
    .array-data 4
        -0xb21c01
        -0x749301
        -0x944b
        -0xb28301
        -0xad0030
    .end array-data

    .line 68
    :array_1
    .array-data 4
        0x3f400000    # 0.75f
        0x3f59999a    # 0.85f
        0x3f4ccccd    # 0.8f
        0x3f333333    # 0.7f
        0x3f0ccccd    # 0.55f
    .end array-data

    .line 69
    :array_2
    .array-data 4
        0x3e19999a    # 0.15f
        0x3f666666    # 0.9f
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f000000    # 0.5f
    .end array-data

    .line 70
    :array_3
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3ee66666    # 0.45f
        0x3f666666    # 0.9f
        0x3f400000    # 0.75f
        0x3e99999a    # 0.3f
    .end array-data

    .line 71
    :array_4
    .array-data 4
        0x3e6147ae    # 0.22f
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
        0x3e3851ec    # 0.18f
        0x3e99999a    # 0.3f
    .end array-data

    .line 72
    :array_5
    .array-data 4
        0x3d75c28f    # 0.06f
        0x3dcccccd    # 0.1f
        0x3da3d70a    # 0.08f
        0x3df5c28f    # 0.12f
        0x3dcccccd    # 0.1f
    .end array-data

    .line 73
    :array_6
    .array-data 4
        0x3eb33333    # 0.35f
        0x3e8f5c29    # 0.28f
        0x3ecccccd    # 0.4f
        0x3e6147ae    # 0.22f
        0x3f000000    # 0.5f
    .end array-data

    .line 74
    :array_7
    .array-data 4
        0x3e99999a    # 0.3f
        0x3ec28f5c    # 0.38f
        0x3e851eb8    # 0.26f
        0x3ea8f5c3    # 0.33f
        0x3ed70a3d    # 0.42f
    .end array-data

    .line 75
    :array_8
    .array-data 4
        0x0
        0x3fd9999a    # 1.7f
        0x40466666    # 3.1f
        0x408ccccd    # 4.4f
        0x40b00000    # 5.5f
    .end array-data
.end method

.method private loadWall()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 46
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->wall(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 47
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Theme;->custom(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/x4d/magisk/LiquidBackground;->wallStamp:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    .line 57
    :cond_0
    :goto_0
    return-void

    .line 48
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/x4d/magisk/LiquidBackground;->wallStamp:J

    .line 49
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 50
    iput-boolean v6, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 51
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 52
    iput v6, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 53
    :goto_1
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v2, v3

    const/16 v3, 0x960

    if-le v2, v3, :cond_2

    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_1

    .line 54
    :cond_2
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 55
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    .line 56
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->invalidate()V

    goto :goto_0
.end method

.method private shade(Z)[F
    .locals 4

    .prologue
    .line 38
    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 39
    iget v0, p0, Lcom/x4d/magisk/LiquidBackground;->accent:I

    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 40
    const/4 v2, 0x1

    aget v3, v1, v2

    if-eqz p1, :cond_0

    const v0, 0x3e4ccccd    # 0.2f

    :goto_0
    mul-float/2addr v0, v3

    aput v0, v1, v2

    .line 41
    const/4 v2, 0x2

    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    aput v0, v1, v2

    .line 42
    return-object v1

    .line 40
    :cond_0
    const v0, 0x3f19999a    # 0.6f

    goto :goto_0

    .line 41
    :cond_1
    const v0, 0x3e051eb8    # 0.13f

    goto :goto_1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .prologue
    const/4 v1, 0x0

    const/4 v10, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    .line 109
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getWidth()I

    move-result v0

    int-to-float v2, v0

    .line 110
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getHeight()I

    move-result v0

    int-to-float v3, v0

    .line 111
    iget v0, p0, Lcom/x4d/magisk/LiquidBackground;->accent:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->accent(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/x4d/magisk/LiquidBackground;->accent:I

    .line 112
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->light(Landroid/content/Context;)Z

    move-result v0

    .line 113
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/x4d/magisk/Theme;->custom(Landroid/content/Context;)Z

    move-result v4

    .line 114
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/x4d/magisk/Theme;->adapt(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-direct {p0, v0}, Lcom/x4d/magisk/LiquidBackground;->shade(Z)[F

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 115
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    if-eqz v4, :cond_1

    .line 116
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v2, v0

    iget-object v4, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v3, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 117
    iget-object v4, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v0, v5

    .line 118
    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->dst:Landroid/graphics/RectF;

    sub-float v6, v2, v4

    div-float/2addr v6, v8

    sub-float v7, v3, v0

    div-float/2addr v7, v8

    add-float/2addr v4, v2

    div-float/2addr v4, v8

    add-float/2addr v0, v3

    div-float/2addr v0, v8

    invoke-virtual {v5, v6, v7, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 119
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->half:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "wallAlpha"

    const/16 v6, 0x32

    invoke-static {v4, v5, v6}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x64

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 120
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->wall:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->dst:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/x4d/magisk/LiquidBackground;->half:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 122
    :cond_1
    sget-boolean v0, Lcom/x4d/magisk/UI;->dark:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->radius:[F

    aget v0, v0, v1

    cmpl-float v0, v0, v10

    if-lez v0, :cond_6

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/32 v6, 0x36ee80

    rem-long/2addr v4, v6

    long-to-float v0, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float v4, v0, v4

    .line 124
    iget v0, p0, Lcom/x4d/magisk/LiquidBackground;->scrollShown:F

    iget v5, p0, Lcom/x4d/magisk/LiquidBackground;->scroll:F

    iget v6, p0, Lcom/x4d/magisk/LiquidBackground;->scrollShown:F

    sub-float/2addr v5, v6

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v6

    add-float/2addr v0, v5

    iput v0, p0, Lcom/x4d/magisk/LiquidBackground;->scrollShown:F

    move v0, v1

    .line 125
    :goto_1
    const/4 v1, 0x5

    if-ge v0, v1, :cond_5

    .line 126
    iget-object v1, p0, Lcom/x4d/magisk/LiquidBackground;->cx:[F

    aget v1, v1, v0

    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->ax:[F

    aget v5, v5, v0

    iget-object v6, p0, Lcom/x4d/magisk/LiquidBackground;->fx:[F

    aget v6, v6, v0

    mul-float/2addr v6, v4

    iget-object v7, p0, Lcom/x4d/magisk/LiquidBackground;->ph:[F

    aget v7, v7, v0

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v1, v5

    mul-float/2addr v1, v2

    .line 127
    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->cy:[F

    aget v5, v5, v0

    iget-object v6, p0, Lcom/x4d/magisk/LiquidBackground;->ay:[F

    aget v6, v6, v0

    iget-object v7, p0, Lcom/x4d/magisk/LiquidBackground;->fy:[F

    aget v7, v7, v0

    mul-float/2addr v7, v4

    iget-object v8, p0, Lcom/x4d/magisk/LiquidBackground;->ph:[F

    aget v8, v8, v0

    const v9, 0x3f333333    # 0.7f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float/2addr v5, v3

    const v6, 0x3d4ccccd    # 0.05f

    const v7, 0x3d23d70a    # 0.04f

    int-to-float v8, v0

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget v7, p0, Lcom/x4d/magisk/LiquidBackground;->scrollShown:F

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    .line 128
    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3df5c28f    # 0.12f

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v4

    iget-object v9, p0, Lcom/x4d/magisk/LiquidBackground;->ph:[F

    aget v9, v9, v0

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 130
    invoke-virtual {p1, v1, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 131
    invoke-virtual {p1, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 132
    iget-object v1, p0, Lcom/x4d/magisk/LiquidBackground;->radius:[F

    aget v1, v1, v0

    iget-object v5, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    aget-object v5, v5, v0

    invoke-virtual {p1, v10, v10, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 133
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 125
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 114
    :cond_2
    if-eqz v0, :cond_3

    const v0, -0xd0b06

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_4

    const v0, -0xfafaf8

    goto/16 :goto_0

    :cond_4
    invoke-static {}, Lcom/x4d/magisk/UI;->bgColor()I

    move-result v0

    goto/16 :goto_0

    .line 135
    :cond_5
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->postInvalidateOnAnimation()V

    .line 137
    :cond_6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 11

    .prologue
    const/4 v8, 0x0

    const/4 v1, 0x0

    .line 93
    if-lez p1, :cond_5

    move v7, v8

    .line 95
    :goto_0
    const/4 v0, 0x5

    if-ge v7, v0, :cond_5

    .line 96
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->radius:[F

    int-to-float v2, p1

    iget-object v3, p0, Lcom/x4d/magisk/LiquidBackground;->rk:[F

    aget v3, v3, v7

    mul-float/2addr v2, v3

    aput v2, v0, v7

    .line 97
    invoke-virtual {p0}, Lcom/x4d/magisk/LiquidBackground;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 98
    invoke-static {v9}, Lcom/x4d/magisk/Theme;->adapt(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v9}, Lcom/x4d/magisk/Theme;->accent(Landroid/content/Context;)I

    move-result v0

    move v2, v0

    .line 99
    :goto_1
    invoke-static {v9}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    const/16 v0, 0x37

    move v4, v0

    .line 100
    :goto_2
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    aget-object v10, v0, v7

    new-instance v0, Landroid/graphics/RadialGradient;

    iget-object v3, p0, Lcom/x4d/magisk/LiquidBackground;->radius:[F

    aget v3, v3, v7

    invoke-static {v2, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v4

    invoke-static {v2, v8}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v5

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 101
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->pools:[Landroid/graphics/Paint;

    aget-object v2, v0, v7

    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    invoke-static {v9}, Lcom/x4d/magisk/Theme;->light(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    :goto_3
    invoke-direct {v3, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 102
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    .line 103
    goto :goto_0

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/LiquidBackground;->colors:[I

    aget v0, v0, v7

    move v2, v0

    goto :goto_1

    .line 99
    :cond_1
    invoke-static {v9}, Lcom/x4d/magisk/Theme;->light(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x50

    move v4, v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x4

    if-ne v7, v0, :cond_3

    const/16 v0, 0x78

    move v4, v0

    goto :goto_2

    :cond_3
    const/16 v0, 0xa0

    move v4, v0

    goto :goto_2

    .line 101
    :cond_4
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    goto :goto_3

    .line 105
    :cond_5
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .prologue
    .line 61
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 62
    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/x4d/magisk/LiquidBackground;->loadWall()V

    .line 63
    :cond_0
    return-void
.end method

.method public setScroll(F)V
    .locals 0

    .prologue
    .line 88
    iput p1, p0, Lcom/x4d/magisk/LiquidBackground;->scroll:F

    .line 89
    return-void
.end method
