.class final Lcom/x4d/magisk/ModuleScreen$Icon;
.super Landroid/view/View;
.source "ModuleScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/ModuleScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Icon"
.end annotation


# static fields
.field static final BACK:I = 0x0

.field static final FILE_PLUS:I = 0x2

.field static final TRASH:I = 0x1


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final type:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 662
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 658
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    .line 659
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    .line 663
    iput p2, p0, Lcom/x4d/magisk/ModuleScreen$Icon;->type:I

    .line 664
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 665
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 666
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 667
    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 668
    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ModuleScreen$Icon;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 673
    invoke-virtual/range {p0 .. p0}, Lcom/x4d/magisk/ModuleScreen$Icon;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 674
    invoke-virtual/range {p0 .. p0}, Lcom/x4d/magisk/ModuleScreen$Icon;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 675
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v8, v1, v4

    div-float v9, v2, v4

    .line 678
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 679
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 680
    iget v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->type:I

    const v10, 0x3d4ccccd    # 0.05f

    const v11, 0x3e99999a    # 0.3f

    if-nez v1, :cond_0

    mul-float/2addr v11, v3

    add-float v2, v8, v11

    sub-float v12, v8, v11

    .line 682
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v9

    move v4, v12

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 683
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    mul-float/2addr v10, v11

    sub-float/2addr v8, v10

    const v2, 0x3f733333    # 0.95f

    mul-float/2addr v11, v2

    sub-float v2, v9, v11

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 684
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v12, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 685
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    add-float/2addr v9, v11

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 686
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_0
    const/4 v2, 0x1

    const v12, 0x3ecccccd    # 0.4f

    const v4, 0x3f8ccccd    # 1.1f

    if-ne v1, v2, :cond_1

    mul-float v10, v3, v11

    mul-float v13, v10, v4

    sub-float v2, v8, v13

    const v1, 0x3f266666    # 0.65f

    mul-float v14, v10, v1

    sub-float v15, v9, v14

    add-float v4, v8, v13

    .line 689
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v15

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 690
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    mul-float/2addr v12, v10

    sub-float v2, v8, v12

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 691
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    sub-float v3, v9, v13

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 692
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    add-float/2addr v12, v8

    invoke-virtual {v1, v12, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 693
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 694
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 695
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 696
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v10

    sub-float v3, v8, v2

    invoke-virtual {v1, v3, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 697
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    sub-float v3, v8, v14

    add-float/2addr v13, v9

    invoke-virtual {v1, v3, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 698
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    add-float/2addr v14, v8

    invoke-virtual {v1, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 699
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    add-float/2addr v2, v8

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 700
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float/2addr v11, v10

    sub-float v4, v8, v11

    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v10

    sub-float v12, v9, v1

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    .line 701
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    move v3, v12

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v8, v11

    .line 702
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    mul-float/2addr v3, v11

    .line 705
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    sub-float v2, v8, v2

    mul-float/2addr v4, v3

    sub-float v5, v9, v4

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 706
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    const/high16 v6, 0x3e800000    # 0.25f

    mul-float/2addr v6, v3

    add-float/2addr v6, v8

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 707
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    const v11, 0x3f59999a    # 0.85f

    mul-float/2addr v11, v3

    add-float/2addr v11, v8

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v13, v3

    sub-float v13, v9, v13

    invoke-virtual {v1, v11, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 708
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    add-float/2addr v4, v9

    invoke-virtual {v1, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 709
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 710
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 711
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 712
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 713
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 714
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 715
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v11, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 716
    iget-object v1, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float/2addr v10, v3

    add-float/2addr v8, v10

    mul-float/2addr v12, v3

    add-float/2addr v9, v12

    const v1, 0x3ee66666    # 0.45f

    mul-float v10, v3, v1

    sub-float v3, v9, v10

    add-float v5, v9, v10

    .line 719
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v8

    move v4, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v8, v10

    add-float v4, v8, v10

    .line 720
    iget-object v6, v0, Lcom/x4d/magisk/ModuleScreen$Icon;->p:Landroid/graphics/Paint;

    move v3, v9

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method
