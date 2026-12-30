.class public Lcom/x4d/magisk/SignerScreen;
.super Landroid/widget/FrameLayout;
.source "SignerScreen.java"


# instance fields
.field private final act:Landroid/app/Activity;

.field private closed:Z

.field private generation:I

.field private final icons:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private final list:Landroid/widget/LinearLayout;

.field private final onClose:Ljava/lang/Runnable;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private final seeAll:Landroid/widget/TextView;

.field private showAll:Z

.field private final status:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 12

    .prologue
    const/4 v11, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, -0x1

    const/high16 v8, 0x41600000    # 14.0f

    const/4 v7, 0x0

    .line 43
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/SignerScreen;->ui:Landroid/os/Handler;

    .line 32
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/SignerScreen;->pool:Ljava/util/concurrent/ExecutorService;

    .line 33
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/SignerScreen;->icons:Landroid/util/LruCache;

    .line 38
    iput-boolean v7, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    .line 39
    iput-boolean v7, p0, Lcom/x4d/magisk/SignerScreen;->closed:Z

    .line 40
    iput v7, p0, Lcom/x4d/magisk/SignerScreen;->generation:I

    .line 44
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    .line 45
    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen;->onClose:Ljava/lang/Runnable;

    .line 46
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/SignerScreen;->setClickable(Z)V

    .line 47
    invoke-static {}, Lcom/x4d/magisk/UI;->bgColor()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/SignerScreen;->setBackgroundColor(I)V

    .line 49
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 50
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/SignerScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 55
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 56
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v3, "\u2190"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v3, 0x41d00000    # 26.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 62
    new-instance v3, Lcom/x4d/magisk/SignerScreen$1;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/SignerScreen$1;-><init>(Lcom/x4d/magisk/SignerScreen;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42400000    # 48.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    const/high16 v5, 0x42400000    # 48.0f

    invoke-direct {p0, v5}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    .line 70
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    const-string v3, "Shizuku Signer"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 72
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    .line 76
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 77
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    const v3, -0x749301

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 79
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 80
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->chip()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 81
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    new-instance v3, Lcom/x4d/magisk/SignerScreen$2;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/SignerScreen$2;-><init>(Lcom/x4d/magisk/SignerScreen;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    .line 92
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 93
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 95
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 99
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 100
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    .line 102
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v8}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/SignerScreen;->setAlpha(F)V

    .line 108
    const/high16 v0, 0x42200000    # 40.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/SignerScreen;->setTranslationY(F)V

    .line 109
    invoke-virtual {p0}, Lcom/x4d/magisk/SignerScreen;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x1a4

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 110
    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->load()V

    .line 111
    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/SignerScreen;)Z
    .locals 1

    .prologue
    .line 28
    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    return v0
.end method

.method static synthetic access$002(Lcom/x4d/magisk/SignerScreen;Z)Z
    .locals 0

    .prologue
    .line 28
    iput-boolean p1, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/SignerScreen;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->load()V

    return-void
.end method

.method static synthetic access$200(Lcom/x4d/magisk/SignerScreen;)Ljava/lang/Runnable;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->onClose:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/SignerScreen;)Z
    .locals 1

    .prologue
    .line 28
    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->closed:Z

    return v0
.end method

.method static synthetic access$400(Lcom/x4d/magisk/SignerScreen;)I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lcom/x4d/magisk/SignerScreen;->generation:I

    return v0
.end method

.method static synthetic access$500(Lcom/x4d/magisk/SignerScreen;Ljava/util/List;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/x4d/magisk/SignerScreen;->fill(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$600(Lcom/x4d/magisk/SignerScreen;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;Z)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/x4d/magisk/SignerScreen;->apply(Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/x4d/magisk/SignerScreen;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$900(Lcom/x4d/magisk/SignerScreen;)Landroid/util/LruCache;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->icons:Landroid/util/LruCache;

    return-object v0
.end method

.method private apply(Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;Z)V
    .locals 8

    .prologue
    const/4 v1, 0x1

    .line 292
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    .line 293
    if-nez p3, :cond_1

    move v0, v1

    :goto_0
    invoke-virtual {p2, v0, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 294
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    const-string v2, "Start Shizuku (or use root) and allow X4D, then try again. You only need it for this step."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 295
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 296
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->requestPermission()V

    .line 318
    :cond_0
    :goto_1
    return-void

    .line 293
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 300
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 301
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 302
    iget-object v7, p0, Lcom/x4d/magisk/SignerScreen;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/x4d/magisk/SignerScreen$7;

    move-object v1, p0

    move v4, p3

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/SignerScreen$7;-><init>(Lcom/x4d/magisk/SignerScreen;Landroid/content/Context;Ljava/util/List;ZLcom/x4d/magisk/Toggle;Lcom/x4d/magisk/ShizukuSigner$App;)V

    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1
.end method

.method private chip()Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .prologue
    const v3, -0x749301

    .line 118
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 119
    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 120
    const/16 v1, 0x28

    invoke-static {v3, v1}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 121
    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x78

    invoke-static {v3, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 122
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private fill(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ShizukuSigner$App;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/high16 v3, 0x41000000    # 8.0f

    .line 196
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 197
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->title:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    if-eqz v0, :cond_1

    const-string v0, "All apps"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 199
    new-instance v1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 200
    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    if-eqz v0, :cond_2

    const-string v0, "No apps found."

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    const v0, -0x66000001

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 203
    invoke-direct {p0, v3}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v0

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 204
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    :cond_0
    return-void

    .line 197
    :cond_1
    const-string v0, "Shizuku apps"

    goto :goto_0

    .line 200
    :cond_2
    const-string v0, "No app asks for Shizuku yet. Tap \"See all apps\" to pick any app."

    goto :goto_1

    .line 207
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ShizukuSigner$App;

    .line 208
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/x4d/magisk/SignerScreen;->makeRow(Lcom/x4d/magisk/ShizukuSigner$App;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->rowParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2
.end method

.method private load()V
    .locals 5

    .prologue
    const/4 v3, 0x0

    .line 168
    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->updateHeader()V

    .line 169
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 170
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    const-string v1, "Loading apps\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    const v1, -0x66000001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 174
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 175
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    iget v0, p0, Lcom/x4d/magisk/SignerScreen;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/x4d/magisk/SignerScreen;->generation:I

    .line 177
    iget-boolean v1, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    .line 178
    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 179
    iget-object v3, p0, Lcom/x4d/magisk/SignerScreen;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/x4d/magisk/SignerScreen$4;

    invoke-direct {v4, p0, v2, v1, v0}, Lcom/x4d/magisk/SignerScreen$4;-><init>(Lcom/x4d/magisk/SignerScreen;Landroid/content/Context;ZI)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 193
    return-void
.end method

.method private loadIcon(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    .prologue
    .line 321
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->icons:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 322
    if-eqz v0, :cond_0

    .line 323
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 346
    :goto_0
    return-void

    .line 326
    :cond_0
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 327
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/x4d/magisk/SignerScreen$8;

    invoke-direct {v1, p0, p1, p2}, Lcom/x4d/magisk/SignerScreen$8;-><init>(Lcom/x4d/magisk/SignerScreen;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private makeRow(Lcom/x4d/magisk/ShizukuSigner$App;)Landroid/view/View;
    .locals 10

    .prologue
    const/high16 v9, 0x42300000    # 44.0f

    const/4 v8, -0x2

    const/4 v7, 0x1

    const/high16 v6, 0x41400000    # 12.0f

    const/4 v5, 0x0

    .line 219
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 221
    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 222
    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v0

    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 223
    invoke-direct {p0}, Lcom/x4d/magisk/SignerScreen;->rowBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 225
    new-instance v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 226
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 227
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    invoke-direct {p0, v9}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object v2, p1, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-direct {p0, v2, v0}, Lcom/x4d/magisk/SignerScreen;->loadIcon(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 230
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 231
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 233
    iget-object v3, p1, Lcom/x4d/magisk/ShizukuSigner$App;->label:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 235
    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 237
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 238
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 239
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 241
    iget-object v3, p1, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 243
    const v3, -0x66000001

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 245
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 246
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    new-instance v3, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 248
    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 249
    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v0

    invoke-virtual {v3, v5, v0, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 250
    invoke-virtual {p1}, Lcom/x4d/magisk/ShizukuSigner$App;->canSign()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    invoke-virtual {p1}, Lcom/x4d/magisk/ShizukuSigner$App;->shortPerms()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    const v0, -0x749301

    const/16 v4, 0xe6

    invoke-static {v0, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 257
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 259
    invoke-direct {p0, v6}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 260
    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    new-instance v0, Lcom/x4d/magisk/Toggle;

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen;->act:Landroid/app/Activity;

    const v3, -0x749301

    invoke-direct {v0, v2, v3}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 263
    iget-boolean v2, p1, Lcom/x4d/magisk/ShizukuSigner$App;->signed:Z

    invoke-virtual {v0, v2, v5}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 264
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    invoke-virtual {p1}, Lcom/x4d/magisk/ShizukuSigner$App;->canSign()Z

    move-result v2

    if-nez v2, :cond_2

    .line 266
    const v2, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setAlpha(F)V

    .line 267
    invoke-virtual {v0, v7}, Lcom/x4d/magisk/Toggle;->setLocked(Z)V

    .line 276
    :goto_1
    new-instance v2, Lcom/x4d/magisk/SignerScreen$6;

    invoke-direct {v2, p0, p1, v0}, Lcom/x4d/magisk/SignerScreen$6;-><init>(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 288
    return-object v1

    .line 254
    :cond_0
    iget-boolean v0, p1, Lcom/x4d/magisk/ShizukuSigner$App;->usesShizuku:Z

    if-eqz v0, :cond_1

    const-string v0, "Talks to Shizuku itself, nothing to sign"

    :goto_2
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const v0, -0x77000001

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 254
    :cond_1
    const-string v0, "Asks for no signable permission"

    goto :goto_2

    .line 269
    :cond_2
    new-instance v2, Lcom/x4d/magisk/SignerScreen$5;

    invoke-direct {v2, p0, p1, v0}, Lcom/x4d/magisk/SignerScreen$5;-><init>(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    goto :goto_1
.end method

.method private rowBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .prologue
    .line 126
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 127
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 128
    sget-boolean v0, Lcom/x4d/magisk/UI;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0xe7ebed

    :goto_0
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 129
    const/4 v0, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v2, 0x1fffffff

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 130
    return-object v1

    .line 128
    :cond_0
    const v0, -0x749301

    const/16 v2, 0x16

    invoke-static {v0, v2}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v0

    goto :goto_0
.end method

.method private rowParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 213
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 214
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v3, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 215
    return-object v0
.end method

.method private updateHeader()V
    .locals 3

    .prologue
    .line 154
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->seeAll:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->showAll:Z

    if-eqz v0, :cond_0

    const-string v0, "Shizuku apps"

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    .line 157
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 158
    const-string v0, "Shizuku is running. Turn an app on to sign it for good."

    .line 164
    :goto_1
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\nOn = permissions stay after Shizuku stops and after a restart."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    return-void

    .line 154
    :cond_0
    const-string v0, "See all apps"

    goto :goto_0

    .line 159
    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 160
    const-string v0, "Shizuku is running but this app has no access yet. Allow it in Shizuku to sign."

    goto :goto_1

    .line 162
    :cond_2
    const-string v0, "Shizuku is off. Signed apps keep working. Start Shizuku once to sign more."

    goto :goto_1
.end method


# virtual methods
.method public close()V
    .locals 4

    .prologue
    .line 138
    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->closed:Z

    if-eqz v0, :cond_0

    .line 151
    :goto_0
    return-void

    .line 141
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->closed:Z

    .line 142
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 143
    invoke-virtual {p0}, Lcom/x4d/magisk/SignerScreen;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/SignerScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xf0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/SignerScreen$3;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/SignerScreen$3;-><init>(Lcom/x4d/magisk/SignerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 150
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 28
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 28
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .locals 1

    .prologue
    .line 28
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public isClosed()Z
    .locals 1

    .prologue
    .line 134
    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen;->closed:Z

    return v0
.end method
