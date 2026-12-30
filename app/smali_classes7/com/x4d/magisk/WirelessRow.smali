.class public final Lcom/x4d/magisk/WirelessRow;
.super Ljava/lang/Object;
.source "WirelessRow.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)Z
    .locals 1

    .prologue
    .line 13
    invoke-static {p0}, Lcom/x4d/magisk/WirelessRow;->isOn(Landroid/app/Activity;)Z

    move-result v0

    return v0
.end method

.method public static add(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 7

    .prologue
    const/4 v6, -0x1

    const/4 v5, 0x0

    const/4 v4, -0x2

    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 22
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 23
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 24
    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {v1, v5, v0, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 25
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 26
    const-string v2, "Wireless debugging"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 28
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 29
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const/16 v2, -0x37a9

    invoke-direct {v0, p0, v2}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 31
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    new-instance v1, Lcom/x4d/magisk/WirelessRow$1;

    invoke-direct {v1, v0, p0}, Lcom/x4d/magisk/WirelessRow$1;-><init>(Lcom/x4d/magisk/Toggle;Landroid/app/Activity;)V

    .line 37
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 38
    new-instance v2, Lcom/x4d/magisk/WirelessRow$2;

    invoke-direct {v2, p0, v0, v1}, Lcom/x4d/magisk/WirelessRow$2;-><init>(Landroid/app/Activity;Lcom/x4d/magisk/Toggle;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 54
    return-void
.end method

.method private static isOn(Landroid/app/Activity;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 17
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "adb_wifi_enabled"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method
