.class public Lcom/x4d/magisk/ModuleScreen;
.super Landroid/widget/FrameLayout;
.source "ModuleScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/ModuleScreen$Task;,
        Lcom/x4d/magisk/ModuleScreen$Script;,
        Lcom/x4d/magisk/ModuleScreen$Icon;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x37a9

.field private static final BAR:I = -0xdfdfe0

.field private static final BG:I = -0xf0f0f1

.field private static final BLUE:I = -0xc08035

.field private static final CARD:I = -0xe8e8e9

.field static final DIR:Ljava/lang/String; = "/storage/emulated/0/mtcapsule-watchdog-module"

.field private static final FAB:I = -0xd4d4d5

.field private static final MAX_BYTES:I = 0x400000

.field public static final PICK:I = 0x1092


# instance fields
.field private final act:Landroid/app/Activity;

.field private busy:Z

.field private closed:Z

.field private final list:Landroid/widget/LinearLayout;

.field private needAccess:Z

.field private final onClose:Ljava/lang/Runnable;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private scripts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/x4d/magisk/ModuleScreen$Script;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 11

    .line 82
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->ui:Landroid/os/Handler;

    const/4 v0, 0x2

    .line 62
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->pool:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    .line 64
    iput-boolean v1, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    .line 65
    iput-boolean v1, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    .line 66
    iput-boolean v1, p0, Lcom/x4d/magisk/ModuleScreen;->needAccess:Z

    .line 67
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    .line 83
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    .line 84
    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen;->onClose:Ljava/lang/Runnable;

    const/4 p2, 0x1

    .line 85
    invoke-virtual {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->setClickable(Z)V

    const v2, -0xf0f0f1

    .line 86
    invoke-virtual {p0, v2}, Lcom/x4d/magisk/ModuleScreen;->setBackgroundColor(I)V

    .line 88
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Lcom/x4d/magisk/ModuleScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 95
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v6, -0xdfdfe0

    .line 96
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 97
    invoke-direct {p0, v6}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v6

    invoke-direct {p0, v8}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v8

    invoke-virtual {v3, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    new-instance v6, Lcom/x4d/magisk/ModuleScreen$Icon;

    const v7, -0x19000001

    invoke-direct {v6, p1, v1, v7}, Lcom/x4d/magisk/ModuleScreen$Icon;-><init>(Landroid/content/Context;II)V

    .line 99
    new-instance v8, Lcom/x4d/magisk/ModuleScreen$1;

    invoke-direct {v8, p0}, Lcom/x4d/magisk/ModuleScreen$1;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-virtual {v6, v8}, Lcom/x4d/magisk/ModuleScreen$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {p0, v9}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 107
    const-string v8, "Manager Files"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 108
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 109
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 110
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 111
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 112
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v10, 0x40c00000    # 6.0f

    .line 113
    invoke-direct {p0, v10}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v10, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 114
    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v5, Lcom/x4d/magisk/ModuleScreen$Icon;

    invoke-direct {v5, p1, p2, v7}, Lcom/x4d/magisk/ModuleScreen$Icon;-><init>(Landroid/content/Context;II)V

    .line 116
    new-instance v6, Lcom/x4d/magisk/ModuleScreen$2;

    invoke-direct {v6, p0}, Lcom/x4d/magisk/ModuleScreen$2;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-virtual {v5, v6}, Lcom/x4d/magisk/ModuleScreen$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-direct {p0, v7}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v10

    invoke-direct {p0, v7}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v7

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42680000    # 58.0f

    invoke-direct {p0, v6}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 127
    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 128
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    .line 129
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 p2, 0x41500000    # 13.0f

    .line 130
    invoke-direct {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v7

    invoke-direct {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result p2

    const/high16 v10, 0x42f00000    # 120.0f

    invoke-direct {p0, v10}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v7, p2, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 131
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v4, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance p2, Lcom/x4d/magisk/ModuleScreen$Icon;

    invoke-direct {p2, p1, v0, v4}, Lcom/x4d/magisk/ModuleScreen$Icon;-><init>(Landroid/content/Context;II)V

    .line 136
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v0, 0x41800000    # 16.0f

    .line 137
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v0, -0xd4d4d5

    .line 138
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 139
    invoke-virtual {p2, p1}, Lcom/x4d/magisk/ModuleScreen$Icon;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 140
    new-instance p1, Lcom/x4d/magisk/ModuleScreen$3;

    invoke-direct {p1, p0}, Lcom/x4d/magisk/ModuleScreen$3;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-virtual {p2, p1}, Lcom/x4d/magisk/ModuleScreen$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v0, 0x42600000    # 56.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v0

    const/16 v3, 0x53

    invoke-direct {p1, v2, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v0, 0x41b00000    # 22.0f

    .line 147
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v0

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v2

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 148
    invoke-virtual {p0, p2, p1}, Lcom/x4d/magisk/ModuleScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 150
    invoke-virtual {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->setAlpha(F)V

    const/high16 p2, 0x42200000    # 40.0f

    .line 151
    invoke-direct {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->setTranslationY(F)V

    .line 152
    invoke-virtual {p0}, Lcom/x4d/magisk/ModuleScreen;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1a4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 153
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->load()V

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->askDeleteAll()V

    return-void
.end method

.method static synthetic access$100(Lcom/x4d/magisk/ModuleScreen;)Ljava/lang/Runnable;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/x4d/magisk/ModuleScreen;->onClose:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->fill()V

    return-void
.end method

.method static synthetic access$1100(Lcom/x4d/magisk/ModuleScreen;)Landroid/os/Handler;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/x4d/magisk/ModuleScreen;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/x4d/magisk/ModuleScreen;)Landroid/app/Activity;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/x4d/magisk/ModuleScreen;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;Z)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/x4d/magisk/ModuleScreen;->onSwitch(Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->askDelete(Lcom/x4d/magisk/ModuleScreen$Script;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->deleteOne(Lcom/x4d/magisk/ModuleScreen$Script;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Task;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->runTask(Lcom/x4d/magisk/ModuleScreen$Task;)V

    return-void
.end method

.method static synthetic access$1902(Lcom/x4d/magisk/ModuleScreen;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    return p1
.end method

.method static synthetic access$200(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->scan(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->load()V

    return-void
.end method

.method static synthetic access$2100(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->nameOf(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/x4d/magisk/ModuleScreen;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Ljava/lang/String;)Z
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/x4d/magisk/ModuleScreen;->safeName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Landroid/content/Context;Landroid/net/Uri;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-static {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->readAll(Landroid/content/Context;Landroid/net/Uri;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->markRunning(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lcom/x4d/magisk/ModuleScreen;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    return p0
.end method

.method static synthetic access$502(Lcom/x4d/magisk/ModuleScreen;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->needAccess:Z

    return p1
.end method

.method static synthetic access$602(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$700(Lcom/x4d/magisk/ModuleScreen;)Landroid/widget/LinearLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$800(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->showAccessPrompt()V

    return-void
.end method

.method static synthetic access$900(Lcom/x4d/magisk/ModuleScreen;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->info(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method private askDelete(Lcom/x4d/magisk/ModuleScreen$Script;)V
    .locals 3

    .line 458
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Remove "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Remove item: stops it and takes it off this list. The file stays.\n\nDelete file too: stops it and deletes the file from /storage/emulated/0/mtcapsule-watchdog-module/."

    .line 459
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/ScriptUi$Remove;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/ScriptUi$Remove;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "Remove item"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/x4d/magisk/ModuleScreen$11;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/ModuleScreen$11;-><init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V

    .line 460
    const-string p1, "Delete file too"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Cancel"

    const/4 v1, 0x0

    .line 471
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askDeleteAll()V
    .locals 4

    .line 475
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 476
    const-string v0, "Nothing to delete."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->toast(Ljava/lang/String;)V

    return-void

    .line 479
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 480
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Delete all "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " scripts?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Running ones are stopped first. This can\'t be undone."

    .line 481
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/ModuleScreen$12;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/ModuleScreen$12;-><init>(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V

    .line 482
    const-string v0, "Delete all"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 497
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 588
    const-string v0, "script.sh"

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x2f

    .line 591
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/16 v2, 0x5c

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_1

    add-int/2addr v1, v2

    .line 593
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 595
    :cond_1
    const-string v1, "[^A-Za-z0-9._-]"

    const-string v3, "_"

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 596
    :goto_0
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 597
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 599
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, p0

    :goto_1
    return-object v0
.end method

.method private deleteOne(Lcom/x4d/magisk/ModuleScreen$Script;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 441
    :try_start_0
    iget-object v0, p1, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    iget-object v1, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->stop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 445
    :catchall_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 446
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 447
    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/x4d/magisk/ScriptRunner;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 448
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 449
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t delete "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private dialog()Landroid/app/AlertDialog$Builder;
    .locals 3

    .line 454
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    const v2, 0x10302d1

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private fill()V
    .locals 5

    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/x4d/magisk/A11yCard;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 320
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    const-string v1, "No scripts yet.\nTap the button at the bottom to add a .sh file."

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->info(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 324
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->scripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/x4d/magisk/ModuleScreen$Script;

    .line 325
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 326
    invoke-direct {p0, v3}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 327
    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->makeRow(Lcom/x4d/magisk/ModuleScreen$Script;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static fmtSize(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    long-to-double p0, p0

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_1

    .line 337
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 339
    :cond_1
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmtTime(J)Ljava/lang/String;
    .locals 4

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\ud83d\udd52 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "dd-MMM-yyyy \u2022 HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private info(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 194
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x66000001

    .line 196
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 197
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 198
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 199
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private kv(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 347
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 348
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 349
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 350
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 351
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, -0x66000001

    .line 352
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 355
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 356
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 357
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 359
    invoke-direct {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 360
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private load()V
    .locals 2

    .line 206
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 210
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    const-string v1, "Loading\u2026"

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->info(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/x4d/magisk/ModuleScreen$5;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ModuleScreen$5;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private makeRow(Lcom/x4d/magisk/ModuleScreen$Script;)Landroid/view/View;
    .locals 11

    .line 365
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 366
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 367
    invoke-direct {p0, v2}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v3, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 368
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 369
    invoke-direct {p0, v4}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, -0xe8e8e9

    .line 370
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 371
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 373
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 374
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 375
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 376
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 377
    iget-object v5, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 378
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const v5, -0x19000001

    .line 379
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 381
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 382
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 383
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    new-instance v4, Lcom/x4d/magisk/Toggle;

    iget-object v5, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    const v8, -0xc08035

    invoke-direct {v4, v5, v8}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 385
    iget-boolean v5, p1, Lcom/x4d/magisk/ModuleScreen$Script;->running:Z

    invoke-virtual {v4, v5, v3}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 386
    new-instance v5, Lcom/x4d/magisk/ModuleScreen$8;

    invoke-direct {v5, p0, p1, v4}, Lcom/x4d/magisk/ModuleScreen$8;-><init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v4, v5}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 392
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    iget-wide v9, p1, Lcom/x4d/magisk/ModuleScreen$Script;->size:J

    invoke-static {v9, v10}, Lcom/x4d/magisk/ModuleScreen;->fmtSize(J)Ljava/lang/String;

    move-result-object v2

    const-string v4, "Size"

    invoke-direct {p0, v4, v2}, Lcom/x4d/magisk/ModuleScreen;->kv(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    const-string v2, "Patch"

    const-string v4, "/storage/emulated/0/mtcapsule-watchdog-module/"

    invoke-direct {p0, v2, v4}, Lcom/x4d/magisk/ModuleScreen;->kv(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    iget-wide v9, p1, Lcom/x4d/magisk/ModuleScreen$Script;->time:J

    invoke-static {v9, v10}, Lcom/x4d/magisk/ModuleScreen;->fmtTime(J)Ljava/lang/String;

    move-result-object v2

    const-string v4, "Time Installed"

    invoke-direct {p0, v4, v2}, Lcom/x4d/magisk/ModuleScreen;->kv(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    new-instance v2, Landroid/view/View;

    iget-object v4, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x14ffffff

    .line 400
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 401
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 402
    invoke-direct {p0, v7}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v7

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v9

    invoke-virtual {v4, v3, v7, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 403
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 406
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x5

    .line 407
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 408
    invoke-static {p0, v2, p1}, Lcom/x4d/magisk/ScriptUi;->addLog(Ljava/lang/Object;Landroid/widget/LinearLayout;Ljava/lang/Object;)V

    new-instance v3, Lcom/x4d/magisk/ModuleScreen$Icon;

    iget-object v4, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-direct {v3, v4, v1, v8}, Lcom/x4d/magisk/ModuleScreen$Icon;-><init>(Landroid/content/Context;II)V

    .line 409
    new-instance v1, Lcom/x4d/magisk/ModuleScreen$9;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/ModuleScreen$9;-><init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V

    invoke-virtual {v3, v1}, Lcom/x4d/magisk/ModuleScreen$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 415
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v1

    invoke-direct {p1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 416
    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 417
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private markRunning(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/x4d/magisk/ModuleScreen$Script;",
            ">;)V"
        }
    .end annotation

    .line 290
    invoke-static {}, Lcom/x4d/magisk/ScriptRunner;->runningPaths()Ljava/util/Set;

    move-result-object v0

    .line 291
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/x4d/magisk/ModuleScreen$Script;

    .line 292
    iget-object v2, v1, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lcom/x4d/magisk/ModuleScreen$Script;->running:Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static nameOf(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 605
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 606
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 607
    const-string p0, "_display_name"

    invoke-interface {v0, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 609
    invoke-interface {v0, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    if-eqz v0, :cond_0

    .line 619
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_0
    return-object p0

    :cond_1
    if-eqz v0, :cond_2

    goto :goto_0

    :catchall_0
    if-eqz v0, :cond_2

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 622
    :cond_2
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    goto :goto_1

    .line 623
    :cond_3
    const-string p0, "script.sh"

    :goto_1
    return-object p0
.end method

.method private onSwitch(Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;Z)V
    .locals 1

    .line 424
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    xor-int/2addr p3, p1

    .line 425
    invoke-virtual {p2, p3, p1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 426
    const-string p1, "One moment\u2026"

    invoke-direct {p0, p1}, Lcom/x4d/magisk/ModuleScreen;->toast(Ljava/lang/String;)V

    return-void

    .line 430
    :cond_0
    iget-object p2, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptRunner;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p3}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 431
    new-instance p2, Lcom/x4d/magisk/ModuleScreen$10;

    invoke-direct {p2, p0, p3, p1}, Lcom/x4d/magisk/ModuleScreen$10;-><init>(Lcom/x4d/magisk/ModuleScreen;ZLcom/x4d/magisk/ModuleScreen$Script;)V

    invoke-direct {p0, p2}, Lcom/x4d/magisk/ModuleScreen;->runTask(Lcom/x4d/magisk/ModuleScreen$Task;)V

    return-void
.end method

.method private static readAll(Landroid/content/Context;Landroid/net/Uri;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 627
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 631
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x4000

    .line 632
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 635
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_0

    .line 646
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 647
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :cond_0
    add-int/2addr v2, v3

    const/high16 v4, 0x400000

    if-gt v2, v4, :cond_1

    .line 644
    invoke-virtual {p1, v0, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 641
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 642
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "That file is too big for a script."

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 629
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "Couldn\'t open one of the files."

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private runTask(Lcom/x4d/magisk/ModuleScreen$Task;)V
    .locals 2

    .line 501
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 504
    iput-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    .line 506
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/x4d/magisk/ModuleScreen$13;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/ModuleScreen$13;-><init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Task;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p1, 0x0

    .line 529
    iput-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private static safeName(Ljava/lang/String;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 258
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-gt v0, v1, :cond_0

    const-string v0, "[A-Za-z0-9._-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "."

    .line 259
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".sh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private scan(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/x4d/magisk/ModuleScreen$Script;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 264
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 265
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 267
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 271
    new-instance v1, Lcom/x4d/magisk/ModuleScreen$6;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ModuleScreen$6;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 277
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 278
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/x4d/magisk/A11yCard;->visible(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 279
    new-instance v4, Lcom/x4d/magisk/ModuleScreen$Script;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/x4d/magisk/ModuleScreen$Script;-><init>(Lcom/x4d/magisk/ModuleScreen$1;)V

    .line 280
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    .line 281
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    .line 282
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/x4d/magisk/ModuleScreen$Script;->size:J

    .line 283
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/x4d/magisk/ModuleScreen$Script;->time:J

    .line 284
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p0, p1}, Lcom/x4d/magisk/ScriptUi;->filter(Ljava/lang/Object;Ljava/util/List;)V

    return-void

    .line 269
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "no access"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private showAccessPrompt()V
    .locals 2

    .line 297
    const-string v0, "X4D needs \"All files access\" to read and save scripts in /storage/emulated/0/mtcapsule-watchdog-module/.\n\nTap here to allow it, then come back."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->info(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, -0x37a9

    .line 298
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    new-instance v1, Lcom/x4d/magisk/ModuleScreen$7;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ModuleScreen$7;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 165
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    .line 169
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 170
    invoke-virtual {p0}, Lcom/x4d/magisk/ModuleScreen;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/ModuleScreen$4;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ModuleScreen$4;-><init>(Lcom/x4d/magisk/ModuleScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public isClosed()Z
    .locals 1

    .line 161
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    return v0
.end method

.method public onPicked(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 552
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 556
    new-instance v1, Lcom/x4d/magisk/ModuleScreen$14;

    invoke-direct {v1, p0, p1, v0}, Lcom/x4d/magisk/ModuleScreen$14;-><init>(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;Landroid/content/Context;)V

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ModuleScreen;->runTask(Lcom/x4d/magisk/ModuleScreen$Task;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 183
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 184
    iget-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->needAccess:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->closed:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/x4d/magisk/ModuleScreen;->busy:Z

    if-nez p1, :cond_0

    .line 185
    invoke-direct {p0}, Lcom/x4d/magisk/ModuleScreen;->load()V

    :cond_0
    return-void
.end method

.method public startPick()V
    .locals 3

    .line 536
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen;->needAccess:Z

    if-eqz v0, :cond_0

    .line 537
    const-string v0, "Allow All files access first."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->toast(Ljava/lang/String;)V

    return-void

    .line 540
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 541
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 542
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 543
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 545
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen;->act:Landroid/app/Activity;

    const/16 v2, 0x1092

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 547
    :catchall_0
    const-string v0, "No file picker found on this phone."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ModuleScreen;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
