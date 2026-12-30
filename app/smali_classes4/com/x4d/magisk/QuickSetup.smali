.class public final Lcom/x4d/magisk/QuickSetup;
.super Ljava/lang/Object;
.source "QuickSetup.java"


# static fields
.field private static final BLUE:I = -0xc08035

.field private static final CARD:I = -0xe8e8e9

.field private static final DIM:I = -0x66000001

.field private static final TILES:[Ljava/lang/String;

.field private static final WHITE:I = -0x19000001


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 24
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "TileMaster"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "TileManual"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "TileOvl"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "TileSaver"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "TileRam"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "TileDeep"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "TileJunk"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 19
    sget-object v0, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 19
    invoke-static {p0, p1}, Lcom/x4d/magisk/QuickSetup;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 19
    invoke-static {p0, p1}, Lcom/x4d/magisk/QuickSetup;->askOneByOne(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 0

    .prologue
    .line 19
    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/QuickSetup;->requestNext(Landroid/app/Activity;ILjava/lang/String;)V

    return-void
.end method

.method static addTiles(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 124
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 125
    const-string v0, "Adding tiles\u2026"

    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickSetup;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 126
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/QuickSetup$4;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/QuickSetup$4;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 144
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 148
    :goto_0
    return-void

    .line 146
    :cond_0
    const-string v0, "Pull down Quick Settings, tap the pencil (edit) and drag the X4D tiles in."

    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickSetup;->askOneByOne(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static addTo(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 8

    .prologue
    .line 31
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 32
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 33
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 35
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 36
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 37
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 38
    const v2, -0xe8e8e9

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 39
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 40
    const-string v1, "Quick Settings & Widgets"

    const/high16 v2, 0x41700000    # 15.0f

    const v3, -0x19000001

    const/4 v4, 0x1

    invoke-static {p0, v1, v2, v3, v4}, Lcom/x4d/magisk/QuickSetup;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 41
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    const-string v1, "Put the switches on your pull-down panel and home screen: Watchdog, Boost, Stats overlay, Battery saver, Clean RAM, Deep clean and Clean junk. The widget also shows the phone\'s temperature and RAM."

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x66000001

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/x4d/magisk/QuickSetup;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 44
    const/4 v2, 0x0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 45
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 46
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    const-string v2, "Add tiles"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickSetup;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 49
    new-instance v3, Lcom/x4d/magisk/QuickSetup$1;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/QuickSetup$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    const-string v2, "Add widget"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickSetup;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 56
    new-instance v3, Lcom/x4d/magisk/QuickSetup$2;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/QuickSetup$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 62
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 63
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 66
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p0, v5}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 67
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    :goto_0
    return-void

    .line 68
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static askOneByOne(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 151
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 152
    invoke-static {p0, p1}, Lcom/x4d/magisk/QuickSetup;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 164
    :goto_0
    return-void

    .line 155
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/x4d/magisk/QuickSetup$5;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/QuickSetup$5;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/high16 v5, 0x41300000    # 11.0f

    const v1, -0xc08035

    const/high16 v6, 0x41400000    # 12.0f

    .line 88
    const/high16 v2, 0x41500000    # 13.0f

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    :goto_0
    invoke-static {p0, p1, v2, v0, v7}, Lcom/x4d/magisk/QuickSetup;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 89
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 90
    invoke-static {p0, v6}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v5}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v5}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 91
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 92
    invoke-static {p0, v6}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 93
    if-eqz p2, :cond_1

    .line 94
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 99
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 100
    return-object v0

    :cond_0
    move v0, v1

    .line 88
    goto :goto_0

    .line 96
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 97
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/QuickSetup;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 2

    .prologue
    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 112
    sget-object v1, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    .line 113
    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 114
    sget-object v2, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 115
    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 118
    :cond_0
    return-object p0

    .line 113
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static pinWidget(Landroid/app/Activity;)V
    .locals 4

    .prologue
    .line 188
    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 189
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->isRequestPinAppWidgetSupported()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 190
    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.x4d.magisk.WPanel"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/appwidget/AppWidgetManager;->requestPinAppWidget(Landroid/content/ComponentName;Landroid/os/Bundle;Landroid/app/PendingIntent;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    :goto_0
    return-void

    .line 193
    :catch_0
    move-exception v0

    .line 195
    :cond_0
    const-string v0, "Long-press an empty spot on your home screen, tap Widgets and pick X4D Magisk."

    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickSetup;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private static requestNext(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 6

    .prologue
    .line 167
    sget-object v0, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    .line 183
    :goto_0
    return-void

    .line 171
    :cond_0
    :try_start_0
    const-class v0, Landroid/app/StatusBarManager;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/StatusBarManager;

    .line 172
    sget-object v1, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, p1

    .line 173
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v1}, Lcom/x4d/magisk/QuickActions;->icon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 174
    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "com.x4d.magisk."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    aget-object v5, v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/x4d/magisk/QuickSetup;->TILES:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v2}, Lcom/x4d/magisk/QuickSetup;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-static {p0, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Lcom/x4d/magisk/QuickSetup$6;

    invoke-direct {v5, p0, p1, p2}, Lcom/x4d/magisk/QuickSetup$6;-><init>(Landroid/app/Activity;ILjava/lang/String;)V

    .line 174
    invoke-virtual/range {v0 .. v5}, Landroid/app/StatusBarManager;->requestAddTileService(Landroid/content/ComponentName;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 180
    :catch_0
    move-exception v0

    .line 181
    invoke-static {p0, p2}, Lcom/x4d/magisk/QuickSetup;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .prologue
    .line 77
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 80
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    if-eqz p4, :cond_0

    .line 82
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 84
    :cond_0
    return-object v0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 104
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/x4d/magisk/QuickSetup$3;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/QuickSetup$3;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 109
    return-void
.end method
