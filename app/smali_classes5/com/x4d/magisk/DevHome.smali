.class public final Lcom/x4d/magisk/DevHome;
.super Ljava/lang/Object;
.source "DevHome.java"


# static fields
.field private static final AMBER:I = -0x37a9

.field private static final DIM:I = -0x66000001

.field private static final GREEN:I = -0xad0030

.field private static final LABEL:I = -0x33000001


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addTo(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 12

    .prologue
    .line 43
    :try_start_0
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 44
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 46
    new-instance v8, Lcom/x4d/magisk/GlassLayout;

    const/high16 v1, 0x41c00000    # 24.0f

    const/16 v2, -0x37a9

    invoke-direct {v8, p0, v1, v2}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 47
    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 48
    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Lcom/x4d/magisk/GlassLayout;->setOrientation(I)V

    .line 49
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v8, v0, v1, v0, v2}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 51
    const-string v0, "Developer options"

    const/high16 v1, 0x41900000    # 18.0f

    const/16 v2, -0x37a9

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;)V

    .line 53
    const-string v0, ""

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 54
    const-string v0, ""

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-static {p0, v0, v1, v3, v4}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 55
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 56
    const/4 v1, 0x0

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v1, v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 57
    const-string v1, "Developer options"

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/DevHome;->line(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v8, v1, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 59
    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v1, v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 60
    const-string v1, "Wireless debugging"

    invoke-static {p0, v1, v3}, Lcom/x4d/magisk/DevHome;->line(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v8, v1, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    const-string v0, "Local ADB and Shizuku keep working with Developer options off, as long as they are already connected. A restart ends that: turn it back on and open the app on Wi-Fi once."

    const/high16 v1, 0x41400000    # 12.0f

    const v4, -0x66000001

    const/4 v5, 0x0

    invoke-static {p0, v0, v1, v4, v5}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 63
    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v1, v4, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 64
    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;)V

    .line 66
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 67
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 68
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 69
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    const-string v4, "Developer options"

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v7, -0x1

    const/4 v9, 0x1

    invoke-static {p0, v4, v5, v7, v9}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    const-string v4, ""

    const/high16 v5, 0x41400000    # 12.0f

    const v7, -0x66000001

    const/4 v9, 0x0

    invoke-static {p0, v4, v5, v7, v9}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 72
    const/4 v4, 0x0

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v5, v4, v7, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v4, Lcom/x4d/magisk/Toggle;

    const/16 v1, -0x37a9

    invoke-direct {v4, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 76
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v9, -0x2

    invoke-direct {v1, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 77
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v1, v7, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 78
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v9, -0x2

    invoke-direct {v1, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v8}, Lcom/x4d/magisk/WirelessRow;->add(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 81
    const-string v0, "Open Developer options"

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v7, -0x1

    const/4 v9, 0x1

    invoke-static {p0, v0, v1, v7, v9}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 82
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 84
    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {p0, v7}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 85
    const/16 v7, -0x37a9

    const/16 v9, 0x46

    invoke-static {v7, v9}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 86
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    new-instance v1, Lcom/x4d/magisk/DevHome$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/DevHome$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v9, 0x42400000    # 48.0f

    invoke-static {p0, v9}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v1, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    const/4 v7, 0x0

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {p0, v9}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v1, v7, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 92
    invoke-virtual {v8, v0, v1}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    const/4 v0, 0x1

    new-array v7, v0, [Ljava/lang/Runnable;

    .line 95
    new-instance v0, Lcom/x4d/magisk/DevHome$2;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/x4d/magisk/DevHome$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Landroid/widget/TextView;Landroid/os/Handler;[Ljava/lang/Runnable;)V

    .line 124
    const/4 v1, 0x0

    aput-object v0, v7, v1

    .line 126
    new-instance v1, Lcom/x4d/magisk/DevHome$3;

    invoke-direct {v1, p0, v4}, Lcom/x4d/magisk/DevHome$3;-><init>(Landroid/app/Activity;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v4, v1}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 155
    new-instance v1, Lcom/x4d/magisk/DevHome$4;

    invoke-direct {v1, v6, v0}, Lcom/x4d/magisk/DevHome$4;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v1}, Lcom/x4d/magisk/GlassLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 165
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 166
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 167
    invoke-virtual {p1, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    :goto_0
    return-void

    .line 168
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static line(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 33
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 34
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 35
    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0x33000001    # -1.3421772E8f

    invoke-static {p0, p1, v1, v2, v5}, Lcom/x4d/magisk/DevHome;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 36
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 37
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    return-object v0
.end method

.method private static tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 24
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 25
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 27
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 28
    if-eqz p4, :cond_0

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 29
    :cond_0
    return-object v0
.end method
