.class final Lcom/x4d/magisk/Glass;
.super Ljava/lang/Object;
.source "Glass.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v4, -0x1

    .line 32
    const v0, -0xb21c01

    invoke-static {p0, p1, v0}, Lcom/x4d/magisk/Glass;->card(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 33
    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setRipple(Z)V

    .line 34
    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setClickable(Z)V

    .line 35
    invoke-virtual {v0, p3}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 39
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 41
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    return-object v1
.end method

.method static card(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/x4d/magisk/GlassLayout;
    .locals 4

    .prologue
    .line 22
    new-instance v0, Lcom/x4d/magisk/GlassLayout;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {v0, p0, v1, p2}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 23
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 24
    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 25
    invoke-virtual {v0, v1, v1, v1, v1}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 26
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 27
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 28
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    return-object v0
.end method

.method static screen(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 5

    .prologue
    const/4 v4, -0x1

    .line 9
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 10
    new-instance v1, Lcom/x4d/magisk/LiquidBackground;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/LiquidBackground;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 11
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 12
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 13
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 14
    mul-int/lit8 v3, v2, 0x3

    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 15
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 16
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 17
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 18
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 19
    return-object v1
.end method
