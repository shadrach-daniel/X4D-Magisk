.class public final Lcom/x4d/magisk/Theme;
.super Ljava/lang/Object;
.source "Theme.java"


# static fields
.field static final NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 11
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Glass"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Dark"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Light"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Custom Light"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Custom Dark"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Theme;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Landroid/content/Context;)I
    .locals 14

    .prologue
    const/16 v13, 0x18

    const/4 v12, 0x3

    const/4 v11, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 22
    const/16 v0, 0x40

    invoke-static {p0, v0}, Lcom/x4d/magisk/Theme;->load(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 23
    if-nez v4, :cond_0

    const v0, -0x704701

    .line 33
    :goto_0
    return v0

    .line 24
    :cond_0
    new-array v5, v13, [F

    new-array v6, v12, [F

    move v0, v1

    .line 25
    :goto_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge v0, v2, :cond_2

    move v2, v1

    .line 26
    :goto_2
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ge v2, v7, :cond_1

    .line 27
    invoke-virtual {v4, v2, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    invoke-static {v7, v6}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 28
    aget v7, v6, v1

    const/high16 v8, 0x41700000    # 15.0f

    div-float/2addr v7, v8

    float-to-int v7, v7

    rem-int/lit8 v7, v7, 0x18

    aget v8, v5, v7

    aget v9, v6, v3

    aget v10, v6, v11

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    aput v8, v5, v7

    .line 26
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 25
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v2, v3

    move v0, v1

    .line 31
    :goto_3
    if-ge v2, v13, :cond_4

    aget v4, v5, v2

    aget v6, v5, v0

    cmpl-float v4, v4, v6

    if-lez v4, :cond_3

    move v0, v2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 32
    :cond_4
    aget v2, v5, v0

    const/high16 v4, 0x40800000    # 4.0f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_5

    const v2, 0x3da3d70a    # 0.08f

    .line 33
    :goto_4
    new-array v4, v12, [F

    mul-int/lit8 v0, v0, 0xf

    add-int/lit8 v0, v0, 0x7

    int-to-float v0, v0

    aput v0, v4, v1

    aput v2, v4, v3

    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v4, v11

    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    goto :goto_0

    .line 32
    :cond_5
    const v2, 0x3f19999a    # 0.6f

    goto :goto_4
.end method

.method static adapt(Landroid/content/Context;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 15
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->custom(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "adapt"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static apply(Landroid/app/Activity;)V
    .locals 3

    .prologue
    .line 98
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 99
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->light(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/Theme;->adapt(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {v0}, Lcom/x4d/magisk/Theme;->invert(Landroid/view/View;)V

    .line 101
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "vTheme"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 102
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 103
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 104
    if-eqz v0, :cond_2

    sget-object v1, Lcom/x4d/magisk/Theme;->NAMES:[Ljava/lang/String;

    invoke-static {p0}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    :cond_2
    :goto_0
    return-void

    .line 105
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static custom(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 14
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static hasBackground(Landroid/view/ViewGroup;)Z
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 89
    move v1, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 90
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 91
    instance-of v4, v0, Lcom/x4d/magisk/LiquidBackground;

    if-eqz v4, :cond_1

    move v2, v3

    .line 94
    :cond_0
    :goto_1
    return v2

    .line 92
    :cond_1
    instance-of v4, v0, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->hasBackground(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v2, v3

    goto :goto_1

    .line 89
    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method static invert(Landroid/view/View;)V
    .locals 4

    .prologue
    .line 73
    instance-of v0, p0, Lcom/x4d/magisk/LiquidBackground;

    if-eqz v0, :cond_1

    .line 87
    :cond_0
    :goto_0
    return-void

    .line 74
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->hasBackground(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    check-cast p0, Landroid/view/ViewGroup;

    .line 76
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Theme;->invert(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 79
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 80
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 81
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->adapt(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->accent(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/x4d/magisk/Theme;->light(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v3, v0}, Lcom/x4d/magisk/Theme;->tint(IZ)[F

    move-result-object v0

    :goto_2
    invoke-direct {v2, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 86
    const/4 v0, 0x2

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_0

    .line 81
    :cond_3
    const/16 v0, 0x14

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    goto :goto_2

    nop

    :array_0
    .array-data 4
        0x3f12f1aa    # 0.574f
        -0x4048f5c3    # -1.43f
        -0x41ec8b44    # -0.144f
        0x0
        0x437f0000    # 255.0f
        -0x4125e354    # -0.426f
        -0x4123d70a    # -0.43f
        -0x41ec8b44    # -0.144f
        0x0
        0x437f0000    # 255.0f
        -0x4125e354    # -0.426f
        -0x4048f5c3    # -1.43f
        0x3f5b22d1    # 0.856f
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method static light(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 13
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static load(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 36
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->wall(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 44
    :goto_0
    return-object v0

    .line 38
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 39
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 40
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 41
    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 42
    :goto_1
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v2, v3

    if-le v2, p1, :cond_1

    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_1

    .line 43
    :cond_1
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 44
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0
.end method

.method static mode(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 12
    const-string v0, "theme"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static pick(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 18
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/ThemeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static tint(IZ)[F
    .locals 10

    .prologue
    const/4 v9, 0x3

    const/4 v0, 0x0

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v1, 0x437f0000    # 255.0f

    .line 49
    new-array v4, v9, [I

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    aput v2, v4, v0

    const/4 v2, 0x1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    aput v3, v4, v2

    const/4 v2, 0x2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    aput v3, v4, v2

    .line 50
    const/16 v2, 0x14

    new-array v5, v2, [F

    move v3, v0

    .line 51
    :goto_0
    if-ge v3, v9, :cond_1

    .line 52
    aget v0, v4, v3

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 54
    if-eqz p1, :cond_0

    .line 55
    aget v0, v4, v3

    int-to-float v0, v0

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v2

    .line 56
    sub-float v0, v1, v0

    neg-float v0, v0

    div-float v2, v0, v1

    move v0, v1

    .line 62
    :goto_1
    mul-int/lit8 v6, v3, 0x5

    const v7, 0x3e991687    # 0.299f

    mul-float/2addr v7, v2

    aput v7, v5, v6

    .line 63
    mul-int/lit8 v6, v3, 0x5

    add-int/lit8 v6, v6, 0x1

    const v7, 0x3f1645a2    # 0.587f

    mul-float/2addr v7, v2

    aput v7, v5, v6

    .line 64
    mul-int/lit8 v6, v3, 0x5

    add-int/lit8 v6, v6, 0x2

    const v7, 0x3de978d5    # 0.114f

    mul-float/2addr v2, v7

    aput v2, v5, v6

    .line 65
    mul-int/lit8 v2, v3, 0x5

    add-int/lit8 v2, v2, 0x4

    aput v0, v5, v2

    .line 51
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    .line 59
    :cond_0
    mul-float/2addr v0, v8

    add-float v2, v8, v0

    .line 60
    const/4 v0, 0x0

    goto :goto_1

    .line 67
    :cond_1
    const/16 v0, 0x12

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v5, v0

    .line 68
    return-object v5
.end method

.method static wall(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .prologue
    .line 16
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "loopy_wall"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
