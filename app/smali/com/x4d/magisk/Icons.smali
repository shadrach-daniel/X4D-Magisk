.class public final Lcom/x4d/magisk/Icons;
.super Ljava/lang/Object;
.source "Icons.java"


# static fields
.field public static final BOLT:I = 0x4

.field public static final GAMES:I = 0x1

.field public static final HOME:I = 0x0

.field public static final SHIELD:I = 0x3

.field public static final TUNE:I = 0x2

.field private static final path:Landroid/graphics/Path;

.field private static final rf:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    .line 16
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/x4d/magisk/Icons;->rf:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V
    .locals 9

    .prologue
    const v4, 0x3f333333    # 0.7f

    const v8, 0x3f0ccccd    # 0.55f

    const v7, 0x3dcccccd    # 0.1f

    const v5, 0x3d4ccccd    # 0.05f

    const v6, 0x3f19999a    # 0.6f

    .line 22
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 23
    packed-switch p1, :pswitch_data_0

    .line 76
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    sub-float v2, p3, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 78
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v8

    sub-float v1, p2, v1

    mul-float v2, p4, v7

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 79
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v5

    sub-float v1, p2, v1

    mul-float v2, p4, v7

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    add-float v2, p3, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 81
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v8

    add-float/2addr v1, p2

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 82
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v5

    add-float/2addr v1, p2

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 83
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 84
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 87
    :goto_0
    return-void

    .line 25
    :pswitch_0
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 26
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    sub-float v1, p2, p4

    mul-float v2, p4, v5

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 27
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    sub-float v1, p3, p4

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 28
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    add-float v1, p2, p4

    mul-float v2, p4, v5

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 29
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 30
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 31
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v4

    sub-float v1, p2, v1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 32
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v4

    sub-float v1, p2, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 33
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v4

    add-float/2addr v1, p2

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 34
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v4

    add-float/2addr v1, p2

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 35
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 36
    sget-object v0, Lcom/x4d/magisk/Icons;->rf:Landroid/graphics/RectF;

    const v1, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, p4

    add-float/2addr v3, p2

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v4, p4

    add-float/2addr v4, p3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 37
    sget-object v0, Lcom/x4d/magisk/Icons;->rf:Landroid/graphics/RectF;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 40
    :pswitch_1
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 41
    sget-object v0, Lcom/x4d/magisk/Icons;->rf:Landroid/graphics/RectF;

    sub-float v1, p2, p4

    mul-float v2, p4, v8

    sub-float v2, p3, v2

    add-float v3, p2, p4

    mul-float v4, p4, v6

    add-float/2addr v4, p3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 42
    sget-object v0, Lcom/x4d/magisk/Icons;->rf:Landroid/graphics/RectF;

    mul-float v1, p4, v8

    mul-float v2, p4, v8

    invoke-virtual {p0, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 43
    const v0, 0x3f147ae1    # 0.58f

    mul-float/2addr v0, p4

    sub-float v1, p2, v0

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr v0, p4

    add-float v2, p3, v0

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, p4

    sub-float v3, p2, v0

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr v0, p4

    add-float v4, p3, v0

    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 44
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p4

    sub-float v1, p2, v0

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, p4

    sub-float v2, p3, v0

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p4

    sub-float v3, p2, v0

    const v0, 0x3e851eb8    # 0.26f

    mul-float/2addr v0, p4

    add-float v4, p3, v0

    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 45
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 46
    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, p4

    add-float/2addr v0, p2

    mul-float v1, p4, v7

    sub-float v1, p3, v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, p4

    invoke-virtual {p0, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 47
    mul-float v0, p4, v8

    add-float/2addr v0, p2

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, p4

    add-float/2addr v1, p3

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, p4

    invoke-virtual {p0, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 50
    :pswitch_2
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    sub-float v1, p2, p4

    mul-float v0, p4, v6

    sub-float v2, p3, v0

    add-float v3, p2, p4

    mul-float v0, p4, v6

    sub-float v4, p3, v0

    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 52
    sub-float v1, p2, p4

    add-float v3, p2, p4

    move-object v0, p0

    move v2, p3

    move v4, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 53
    sub-float v1, p2, p4

    mul-float v0, p4, v6

    add-float v2, p3, v0

    add-float v3, p2, p4

    mul-float v0, p4, v6

    add-float v4, p3, v0

    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 54
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v0, p4

    sub-float v0, p2, v0

    mul-float v1, p4, v6

    sub-float v1, p3, v1

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, p4

    invoke-virtual {p0, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 56
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, p4

    add-float/2addr v0, p2

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p4

    invoke-virtual {p0, v0, p3, v1, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 57
    mul-float v0, p4, v7

    sub-float v0, p2, v0

    mul-float v1, p4, v6

    add-float/2addr v1, p3

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, p4

    invoke-virtual {p0, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 60
    :pswitch_3
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    sub-float v1, p3, p4

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 62
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    mul-float v2, p4, v6

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 63
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    mul-float v2, p4, v7

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 64
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    mul-float v2, p4, v4

    add-float/2addr v2, p3

    add-float v3, p3, p4

    invoke-virtual {v0, v1, v2, p2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 65
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    mul-float v2, p4, v4

    add-float/2addr v2, p3

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v3, p4

    sub-float v3, p2, v3

    mul-float v4, p4, v7

    add-float/2addr v4, p3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 66
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    mul-float v2, p4, v6

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 67
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 68
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 69
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 70
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    mul-float v2, p4, v5

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 71
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    mul-float v1, p4, v5

    sub-float v1, p2, v1

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 72
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 73
    sget-object v0, Lcom/x4d/magisk/Icons;->path:Landroid/graphics/Path;

    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
