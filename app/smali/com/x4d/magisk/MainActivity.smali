.class public Lcom/x4d/magisk/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/MainActivity$Pick;,
        Lcom/x4d/magisk/MainActivity$RowHolder;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0xad0030

.field private static final DRIVER:[Ljava/lang/String;

.field private static final DRIVER_SUB:[Ljava/lang/String;

.field private static final FPS:[I

.field private static final OVL_MODE:[Ljava/lang/String;

.field private static final OVL_POS:[Ljava/lang/String;

.field private static final OVL_TARGET:[Ljava/lang/String;

.field private static final RAM_WATCH:[Ljava/lang/String;

.field private static final THERMAL:[Ljava/lang/String;

.field private static final THERMAL_SUB:[Ljava/lang/String;

.field private static final TOUCH:[Ljava/lang/String;

.field private static final TOUCH_SUB:[Ljava/lang/String;


# instance fields
.field private adapter:Landroid/widget/BaseAdapter;

.field private allToggle:Lcom/x4d/magisk/Toggle;

.field private final animatedRows:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final apps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/x4d/magisk/Games$App;",
            ">;"
        }
    .end annotation
.end field

.field private autoDesc:Landroid/widget/TextView;

.field private bg:Lcom/x4d/magisk/LiquidBackground;

.field private boostBtn:Lcom/x4d/magisk/GlassLayout;

.field private boostLabel:Landroid/widget/TextView;

.field private cleaning:Z

.field private final cols:[Landroid/widget/LinearLayout;

.field private cur:I

.field private gamesSub:Landroid/widget/TextView;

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

.field private lastKick:J

.field private list:Landroid/widget/ListView;

.field private logView:Landroid/widget/TextView;

.field private masterBtn:Lcom/x4d/magisk/GlassLayout;

.field private masterLabel:Landroid/widget/TextView;

.field private moduleScreen:Lcom/x4d/magisk/ModuleScreen;

.field private msg:Landroid/widget/TextView;

.field private nav:Lcom/x4d/magisk/NavBar;

.field private orb:Lcom/x4d/magisk/OrbView;

.field private orbSub:Landroid/widget/TextView;

.field private orbTitle:Landroid/widget/TextView;

.field private final page:[Landroid/view/View;

.field private pages:Landroid/widget/FrameLayout;

.field private picked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private root:Landroid/widget/FrameLayout;

.field private saVal:Landroid/widget/TextView;

.field private settingUp:Z

.field private setupBtn:Lcom/x4d/magisk/GlassLayout;

.field private setupLabel:Landroid/widget/TextView;

.field private sheetLayer:Landroid/widget/FrameLayout;

.field private showAll:Z

.field private shzVal:Landroid/widget/TextView;

.field private signerScreen:Lcom/x4d/magisk/SignerScreen;

.field private statView:Landroid/widget/TextView;

.field private tAdaptive:Lcom/x4d/magisk/Toggle;

.field private tAuto:Lcom/x4d/magisk/Toggle;

.field private tBatt:Lcom/x4d/magisk/Toggle;

.field private tBoot:Lcom/x4d/magisk/Toggle;

.field private tFrame:Lcom/x4d/magisk/Toggle;

.field private tOvl:Lcom/x4d/magisk/Toggle;

.field private tPerf:Lcom/x4d/magisk/Toggle;

.field private tRam:Lcom/x4d/magisk/Toggle;

.field private tSaver:Lcom/x4d/magisk/Toggle;

.field private final tick:Ljava/lang/Runnable;

.field private titleAnim:Landroid/animation/ValueAnimator;

.field private final ui:Landroid/os/Handler;

.field private vDns:Landroid/widget/TextView;

.field private vDriver:Landroid/widget/TextView;

.field private vFps:Landroid/widget/TextView;

.field private vKeep:Landroid/widget/TextView;

.field private vMod:Landroid/widget/TextView;

.field private vOvlApps:Landroid/widget/TextView;

.field private vOvlMode:Landroid/widget/TextView;

.field private vOvlPos:Landroid/widget/TextView;

.field private vOvlTarget:Landroid/widget/TextView;

.field private vRamMode:Landroid/widget/TextView;

.field private vRamWatch:Landroid/widget/TextView;

.field private vRefresh:Landroid/widget/TextView;

.field private vSaverLvl:Landroid/widget/TextView;

.field private vTheme:Landroid/widget/TextView;

.field private vThermal:Landroid/widget/TextView;

.field private vTouch:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 102
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Off"

    aput-object v1, v0, v2

    const-string v1, "Adaptive"

    aput-object v1, v0, v3

    const-string v1, "Every 5 minutes"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->RAM_WATCH:[Ljava/lang/String;

    .line 103
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Current app"

    aput-object v1, v0, v2

    const-string v1, "Selected apps"

    aput-object v1, v0, v3

    const-string v1, "My games"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->OVL_TARGET:[Ljava/lang/String;

    .line 104
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Choose"

    aput-object v1, v0, v2

    const-string v1, "Choose"

    aput-object v1, v0, v3

    const-string v1, "Choose"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->OVL_MODE:[Ljava/lang/String;

    .line 105
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Top left"

    aput-object v1, v0, v2

    const-string v1, "Top right"

    aput-object v1, v0, v3

    const-string v1, "Bottom left"

    aput-object v1, v0, v4

    const-string v1, "Bottom right"

    aput-object v1, v0, v5

    sput-object v0, Lcom/x4d/magisk/MainActivity;->OVL_POS:[Ljava/lang/String;

    .line 106
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Daily"

    aput-object v1, v0, v2

    const-string v1, "Performance"

    aput-object v1, v0, v3

    const-string v1, "Gaming"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->THERMAL:[Ljava/lang/String;

    .line 107
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "No forced boost, for everyday use"

    aput-object v1, v0, v2

    const-string v1, "Performance game mode and top refresh rate"

    aput-object v1, v0, v3

    const-string v1, "Everything on, plus fixed performance mode"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->THERMAL_SUB:[Ljava/lang/String;

    .line 108
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/x4d/magisk/MainActivity;->FPS:[I

    .line 109
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Default"

    aput-object v1, v0, v2

    const-string v1, "Game driver"

    aput-object v1, v0, v3

    const-string v1, "System driver"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->DRIVER:[Ljava/lang/String;

    .line 110
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Let the phone decide"

    aput-object v1, v0, v2

    const-string v1, "Use the updatable game driver for the boosted game"

    aput-object v1, v0, v3

    const-string v1, "Force the stock system driver for the boosted game"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->DRIVER_SUB:[Ljava/lang/String;

    .line 111
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Default"

    aput-object v1, v0, v2

    const-string v1, "Responsive"

    aput-object v1, v0, v3

    const-string v1, "Max response"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->TOUCH:[Ljava/lang/String;

    .line 112
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "System tap and long-press timing"

    aput-object v1, v0, v2

    const-string v1, "Shorter long-press and tap timing"

    aput-object v1, v0, v3

    const-string v1, "Fastest long-press and tap timing"

    aput-object v1, v0, v4

    sput-object v0, Lcom/x4d/magisk/MainActivity;->TOUCH_SUB:[Ljava/lang/String;

    return-void

    .line 108
    :array_0
    .array-data 4
        0x0
        0x1e
        0x2d
        0x3c
        0x5a
        0x78
        0x90
    .end array-data
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x4

    const/4 v2, 0x0

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 113
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->ui:Landroid/os/Handler;

    .line 114
    new-array v0, v3, [Landroid/view/View;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    .line 115
    new-array v0, v3, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    .line 116
    iput v2, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    .line 117
    iput-boolean v2, p0, Lcom/x4d/magisk/MainActivity;->settingUp:Z

    .line 118
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/x4d/magisk/MainActivity;->lastKick:J

    .line 119
    iput-boolean v2, p0, Lcom/x4d/magisk/MainActivity;->showAll:Z

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->apps:Ljava/util/ArrayList;

    .line 121
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    .line 122
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->animatedRows:Ljava/util/HashSet;

    .line 123
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    .line 124
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x96

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->icons:Landroid/util/LruCache;

    .line 125
    new-instance v0, Lcom/x4d/magisk/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$1;-><init>(Lcom/x4d/magisk/MainActivity;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tick:Ljava/lang/Runnable;

    .line 132
    iput-boolean v2, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/LiquidBackground;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->bg:Lcom/x4d/magisk/LiquidBackground;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/x4d/magisk/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 48
    iput-boolean p1, p0, Lcom/x4d/magisk/MainActivity;->showAll:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/x4d/magisk/MainActivity;)Ljava/util/HashSet;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->animatedRows:Ljava/util/HashSet;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->allToggle:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/x4d/magisk/MainActivity;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->apps:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/x4d/magisk/MainActivity;)Landroid/util/LruCache;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->icons:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$1602(Lcom/x4d/magisk/MainActivity;Ljava/util/Set;)Ljava/util/Set;
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/x4d/magisk/MainActivity;)Landroid/widget/BaseAdapter;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->adapter:Landroid/widget/BaseAdapter;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tFrame:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAuto:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$200(Lcom/x4d/magisk/MainActivity;)[Landroid/view/View;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$2000()[I
    .locals 1

    .prologue
    .line 48
    sget-object v0, Lcom/x4d/magisk/MainActivity;->FPS:[I

    return-object v0
.end method

.method static synthetic access$2100(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tSaver:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAdaptive:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/MainActivity;)I
    .locals 1

    .prologue
    .line 48
    iget v0, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    return v0
.end method

.method static synthetic access$400(Lcom/x4d/magisk/MainActivity;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$502(Lcom/x4d/magisk/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 48
    iput-boolean p1, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    return p1
.end method

.method static synthetic access$600(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/ModuleScreen;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    return-object v0
.end method

.method static synthetic access$602(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/ModuleScreen;)Lcom/x4d/magisk/ModuleScreen;
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    return-object p1
.end method

.method static synthetic access$700(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/SignerScreen;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    return-object v0
.end method

.method static synthetic access$702(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/SignerScreen;)Lcom/x4d/magisk/SignerScreen;
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    return-object p1
.end method

.method static synthetic access$802(Lcom/x4d/magisk/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 48
    iput-boolean p1, p0, Lcom/x4d/magisk/MainActivity;->settingUp:Z

    return p1
.end method

.method static synthetic access$900(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/GlassLayout;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    return-object v0
.end method

.method private askBattery()V
    .locals 4

    .prologue
    .line 638
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->battery(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 639
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 640
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 641
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$18;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$18;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 649
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 661
    :cond_0
    :goto_0
    return-void

    .line 652
    :cond_1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 653
    :catch_0
    move-exception v0

    .line 655
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 656
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private askNotifications()V
    .locals 3

    .prologue
    .line 1206
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 1207
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1209
    :cond_0
    return-void
.end method

.method private buildConfig()Landroid/view/View;
    .locals 15

    .prologue
    const/4 v3, 0x2

    const/4 v8, -0x1

    const/16 v6, 0x8

    const/4 v1, -0x2

    const/4 v5, 0x0

    .line 1485
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1486
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    aput-object v14, v0, v3

    .line 1487
    const-string v0, "Configurations"

    const-string v2, "Applied automatically while a game runs"

    invoke-direct {p0, v14, v0, v2}, Lcom/x4d/magisk/MainActivity;->pageTitle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v14}, Lcom/x4d/magisk/X4dShz;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1488
    const-string v0, "Refresh Rate"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/4 v4, 0x6

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1489
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vRefresh:Landroid/widget/TextView;

    .line 1490
    const-string v0, "Adjust Refresh Rate"

    const-string v2, "Match the screen\'s smoothness to your game"

    const v4, -0xb21c01

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->vRefresh:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1491
    new-instance v2, Lcom/x4d/magisk/MainActivity$54;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$54;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1497
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1498
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const v2, -0xb21c01

    invoke-direct {v0, p0, v2}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tFrame:Lcom/x4d/magisk/Toggle;

    .line 1499
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tFrame:Lcom/x4d/magisk/Toggle;

    new-instance v2, Lcom/x4d/magisk/MainActivity$55;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$55;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1505
    const-string v0, "Frame Rate Control"

    const-string v2, "Cap the game\'s FPS to stabilize performance or save battery"

    const v4, -0xb21c01

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->tFrame:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1506
    new-instance v2, Lcom/x4d/magisk/MainActivity$56;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$56;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1512
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1513
    const-string v0, "Optimized Thermal"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v4, 0xa

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1514
    const v0, -0x944b

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vThermal:Landroid/widget/TextView;

    .line 1515
    const-string v0, "Thermal Config"

    const-string v2, "Three modes: Gaming, Performance and Daily"

    const v4, -0x944b

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->vThermal:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1516
    new-instance v2, Lcom/x4d/magisk/MainActivity$57;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$57;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1522
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1523
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const v2, -0x944b

    invoke-direct {v0, p0, v2}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAuto:Lcom/x4d/magisk/Toggle;

    .line 1524
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAuto:Lcom/x4d/magisk/Toggle;

    new-instance v2, Lcom/x4d/magisk/MainActivity$58;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$58;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1530
    const-string v0, "Auto Optimize"

    const-string v2, ""

    const v4, -0x944b

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->tAuto:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v2

    .line 1531
    invoke-virtual {v2, v5}, Lcom/x4d/magisk/GlassLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->autoDesc:Landroid/widget/TextView;

    .line 1532
    new-instance v0, Lcom/x4d/magisk/MainActivity$59;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$59;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v2, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0, v2}, Lcom/x4d/magisk/BrightGuard;->addRow(Landroid/app/Activity;Landroid/view/View;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1538
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1539
    const-string v0, "Game Setting"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v4, 0xa

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v14}, Lcom/x4d/magisk/GameTune;->downscaleRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1540
    const v0, -0x749301

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vFps:Landroid/widget/TextView;

    .line 1541
    const-string v0, "Set Fps"

    const-string v2, "Frame rate target for the boosted game (Android 13+)"

    const v4, -0x749301

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->vFps:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1542
    new-instance v2, Lcom/x4d/magisk/MainActivity$60;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$60;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1548
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v14}, Lcom/x4d/magisk/GameTune;->renderRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1549
    const v0, -0x749301

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vDriver:Landroid/widget/TextView;

    .line 1550
    const-string v0, "Game driver mode"

    const/4 v2, 0x0

    const v4, -0x749301

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->vDriver:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1551
    new-instance v2, Lcom/x4d/magisk/MainActivity$61;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$61;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1557
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1558
    const-string v0, "Rish"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v4, 0xa

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1559
    const v0, -0xad0030

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vDns:Landroid/widget/TextView;

    .line 1560
    const-string v0, "Rish tweaks"

    const-string v2, "Ad blocker, animations, data and more"

    const v4, -0xad0030

    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->vDns:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1561
    new-instance v2, Lcom/x4d/magisk/MainActivity$62;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$62;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1567
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1568
    const-string v0, "Performance Settings"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v4, 0xa

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1569
    const/16 v0, -0x37a9

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    .line 1570
    const-string v2, "\u203a"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1571
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1572
    const-string v2, "Manage Performance"

    const-string v4, "RAM isolation, battery optimization and high performance"

    const/16 v7, -0x37a9

    invoke-direct {p0, v2, v4, v7, v0}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1573
    new-instance v2, Lcom/x4d/magisk/MainActivity$63;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$63;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1579
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1580
    const-string v0, "Touchscreen Optimized"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v4, 0xa

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1581
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vTouch:Landroid/widget/TextView;

    .line 1582
    const-string v0, "Set Touchscreen Mode"

    const-string v2, "Tap and long-press timing while gaming"

    const v3, -0xb21c01

    iget-object v4, p0, Lcom/x4d/magisk/MainActivity;->vTouch:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v3, v4}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    .line 1583
    new-instance v2, Lcom/x4d/magisk/MainActivity$64;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$64;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v7, p0

    move v9, v1

    move v10, v5

    move v11, v5

    move v12, v5

    move v13, v6

    .line 1589
    invoke-direct/range {v7 .. v13}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1590
    invoke-direct {p0, v14}, Lcom/x4d/magisk/MainActivity;->scroller(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method private buildGames()Landroid/view/View;
    .locals 10

    .prologue
    .line 1272
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1273
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1274
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1275
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1276
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1277
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    aput-object v8, v0, v1

    .line 1278
    const-string v0, "Games"

    const/high16 v1, 0x41e00000    # 28.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x2

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1279
    const-string v0, "Scanning\u2026"

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x66000001

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->gamesSub:Landroid/widget/TextView;

    .line 1280
    iget-object v9, p0, Lcom/x4d/magisk/MainActivity;->gamesSub:Landroid/widget/TextView;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1281
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const v1, -0x749301

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->allToggle:Lcom/x4d/magisk/Toggle;

    .line 1282
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->allToggle:Lcom/x4d/magisk/Toggle;

    new-instance v1, Lcom/x4d/magisk/MainActivity$47;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$47;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1290
    const-string v0, "Show all apps"

    const-string v1, "Pick any app, not only detected games"

    const v2, -0x749301

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->allToggle:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v9

    .line 1291
    new-instance v0, Lcom/x4d/magisk/MainActivity$48;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$48;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v9, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1297
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1299
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    .line 1300
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1301
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1302
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1303
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 1304
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 1305
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOverScrollMode(I)V

    .line 1306
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 1307
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x42dc0000    # 110.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 1308
    new-instance v0, Lcom/x4d/magisk/MainActivity$49;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$49;-><init>(Lcom/x4d/magisk/MainActivity;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->adapter:Landroid/widget/BaseAdapter;

    .line 1329
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1330
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1331
    return-object v7
.end method

.method private buildHome()Landroid/view/View;
    .locals 13

    .prologue
    .line 491
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 492
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    aput-object v11, v0, v1

    .line 493
    const-string v0, "X4D Magisk"

    const/high16 v1, 0x42080000    # 34.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    .line 494
    const v0, 0x3ca3d70a    # 0.02f

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 495
    const/high16 v0, 0x43820000    # 260.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    int-to-float v3, v0

    .line 496
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    const/4 v6, 0x0

    check-cast v6, [F

    sget-object v7, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 497
    invoke-virtual {v12}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 498
    const/4 v5, -0x2

    const/4 v6, -0x2

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x2

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    .line 500
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x1770

    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 501
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 502
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 503
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 504
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/x4d/magisk/MainActivity$11;

    move-object v5, p0

    move v7, v3

    move-object v8, v0

    move-object v9, v12

    invoke-direct/range {v4 .. v9}, Lcom/x4d/magisk/MainActivity$11;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/graphics/Matrix;FLandroid/graphics/LinearGradient;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 512
    const-string v0, "DEVELOPED BY X4D DEVS"

    const/high16 v1, 0x41300000    # 11.0f

    const v2, -0x66000001

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 513
    const v0, 0x3e8f5c29    # 0.28f

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 514
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    new-instance v7, Lcom/x4d/magisk/GlassLayout;

    const/high16 v0, 0x41f00000    # 30.0f

    const v1, -0xad0030

    invoke-direct {v7, p0, v0, v1}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 516
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/GlassLayout;->setGravity(I)V

    .line 517
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 518
    new-instance v0, Lcom/x4d/magisk/OrbView;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/OrbView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->orb:Lcom/x4d/magisk/OrbView;

    .line 519
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orb:Lcom/x4d/magisk/OrbView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    const-string v0, ""

    const/high16 v1, 0x41a00000    # 20.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    .line 521
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 522
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    const-string v0, ""

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x55000001

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    .line 524
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 525
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x8

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    invoke-static {p0, v11}, Lcom/x4d/magisk/ConnCard;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    const-string v0, "Watchdog: OFF"

    const v1, -0xad0030

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->masterBtn:Lcom/x4d/magisk/GlassLayout;

    .line 528
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->masterBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->masterLabel:Landroid/widget/TextView;

    .line 529
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->masterBtn:Lcom/x4d/magisk/GlassLayout;

    new-instance v1, Lcom/x4d/magisk/MainActivity$12;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$12;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 535
    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->masterBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, -0x1

    const/16 v2, 0x40

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xa

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    const-string v0, "Boost now"

    const v1, -0x749301

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->boostBtn:Lcom/x4d/magisk/GlassLayout;

    .line 537
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->boostBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->boostLabel:Landroid/widget/TextView;

    .line 538
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->boostBtn:Lcom/x4d/magisk/GlassLayout;

    new-instance v1, Lcom/x4d/magisk/MainActivity$13;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$13;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 544
    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->boostBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, -0x1

    const/16 v2, 0x40

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    new-instance v7, Lcom/x4d/magisk/GlassLayout;

    const/high16 v0, 0x41c00000    # 24.0f

    const v1, -0xb21c01

    invoke-direct {v7, p0, v0, v1}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 546
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 547
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 548
    const-string v0, ""

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->shzVal:Landroid/widget/TextView;

    .line 549
    const-string v0, ""

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    .line 550
    const-string v0, "Shizuku"

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->shzVal:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->capLine(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v8

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 551
    const-string v0, "Works without Shizuku"

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->capLine(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v8

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    const-string v0, "Review permissions"

    const v1, -0xb21c01

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    .line 553
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupLabel:Landroid/widget/TextView;

    .line 554
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    new-instance v1, Lcom/x4d/magisk/MainActivity$14;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$14;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 560
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    const/4 v1, -0x1

    const/16 v2, 0x38

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    const-string v0, "Clean"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    const-string v0, "Clean RAM"

    const v1, -0xb21c01

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v7

    .line 564
    new-instance v0, Lcom/x4d/magisk/MainActivity$15;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$15;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    const/4 v1, -0x1

    const/16 v2, 0x38

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    const-string v0, "Deep clean"

    const v1, -0x749301

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v7

    .line 572
    new-instance v0, Lcom/x4d/magisk/MainActivity$16;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$16;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 578
    const/4 v1, -0x1

    const/16 v2, 0x38

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    const-string v0, "Clean junk files"

    const/16 v1, -0x37a9

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v7

    .line 580
    new-instance v0, Lcom/x4d/magisk/MainActivity$17;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$17;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 586
    const/4 v1, -0x1

    const/16 v2, 0x38

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    const-string v0, ""

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x33000001    # -1.3421772E8f

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    .line 588
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 589
    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x8

    const/4 v4, 0x4

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 590
    invoke-static {p0, v11}, Lcom/x4d/magisk/Bomm;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v11}, Lcom/x4d/magisk/MainActivity;->scroller(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0

    nop

    .line 496
    :array_0
    .array-data 4
        -0xad0030
        -0xb21c01
        -0x749301
        -0xad0030
    .end array-data

    .line 499
    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildWatch()Landroid/view/View;
    .locals 10

    .prologue
    .line 1708
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1709
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    const/4 v1, 0x3

    aput-object v7, v0, v1

    .line 1710
    const-string v0, "More"

    const-string v1, "Watchdog, Shizuku Signer and app settings"

    invoke-direct {p0, v7, v0, v1}, Lcom/x4d/magisk/MainActivity;->pageTitle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 1710
    invoke-static {p0, v7}, Lcom/x4d/magisk/DevHome;->addTo(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1711
    const-string v0, "Watchdog supports"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1712
    const-string v2, "RAM isolation"

    const-string v3, "Frees RAM and closes background apps for your game"

    const v4, -0xad0030

    const-string v5, "ram"

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tRam:Lcom/x4d/magisk/Toggle;

    .line 1713
    const v0, -0xad0030

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vRamMode:Landroid/widget/TextView;

    .line 1714
    const-string v0, "Cleaning strength"

    const-string v1, "Standard cleans once, Strong repeats to catch apps that respawn. Never needs Shizuku"

    const v2, -0xad0030

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vRamMode:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1715
    new-instance v0, Lcom/x4d/magisk/MainActivity$73;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$73;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1721
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1722
    const v0, -0xad0030

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vRamWatch:Landroid/widget/TextView;

    .line 1723
    const-string v0, "RAM watchdog"

    const-string v1, "Cleans unneeded background apps on its own, even outside games"

    const v2, -0xad0030

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vRamWatch:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1724
    new-instance v0, Lcom/x4d/magisk/MainActivity$74;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$74;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1730
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1731
    const v0, -0xad0030

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vKeep:Landroid/widget/TextView;

    .line 1732
    const-string v0, "Protect recent apps"

    const-string v1, "Apps you used recently are never closed, including the one you were in before the game"

    const v2, -0xad0030

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vKeep:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1733
    new-instance v0, Lcom/x4d/magisk/MainActivity$75;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$75;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1739
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1740
    const-string v2, "Battery optimization"

    const-string v3, "Restricts background apps during the session (needs Shizuku)"

    const/16 v4, -0x37a9

    const-string v5, "batt"

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tBatt:Lcom/x4d/magisk/Toggle;

    .line 1741
    const-string v2, "High performance"

    const-string v3, "Battery saver off, performance game mode, top refresh rate"

    const v4, -0x944b

    const-string v5, "perf"

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tPerf:Lcom/x4d/magisk/Toggle;

    .line 1742
    const-string v0, "Stats overlay"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1743
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const v1, -0xb21c01

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    .line 1744
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    new-instance v1, Lcom/x4d/magisk/MainActivity$76;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$76;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1750
    const-string v0, "Stats overlay"

    const-string v1, "FPS, temperature, watts and RAM, drawn over apps"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1751
    new-instance v0, Lcom/x4d/magisk/MainActivity$77;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$77;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1757
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1758
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlTarget:Landroid/widget/TextView;

    .line 1759
    const-string v0, "Track"

    const-string v1, "Which app\'s FPS to read: the one you\'re using, apps you pick, or your game list"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vOvlTarget:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1760
    new-instance v0, Lcom/x4d/magisk/MainActivity$78;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$78;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1766
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1767
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlApps:Landroid/widget/TextView;

    .line 1768
    const-string v0, "Apps to track"

    const-string v1, "Pick the exact packages to measure"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vOvlApps:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1769
    new-instance v0, Lcom/x4d/magisk/MainActivity$79;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$79;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1775
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1776
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlMode:Landroid/widget/TextView;

    .line 1777
    const-string v0, "Show"

    const-string v1, "Hz, FPS, temperature, watts and RAM"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vOvlMode:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1778
    new-instance v0, Lcom/x4d/magisk/MainActivity$80;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$80;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1784
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1785
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlPos:Landroid/widget/TextView;

    .line 1786
    const-string v0, "Position"

    const-string v1, "Where the meter sits on screen"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vOvlPos:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1787
    new-instance v0, Lcom/x4d/magisk/MainActivity$81;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$81;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1793
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1794
    const-string v0, "Boot module"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1795
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vMod:Landroid/widget/TextView;

    .line 1796
    const-string v0, "Boot module"

    const-string v1, "Root only. Keeps the watchdog working from boot even when this app isn\'t running"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vMod:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1797
    new-instance v0, Lcom/x4d/magisk/MainActivity$82;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$82;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1803
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1804
    const-string v0, "Battery saver"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1805
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const/16 v1, -0x37a9

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tSaver:Lcom/x4d/magisk/Toggle;

    .line 1806
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tSaver:Lcom/x4d/magisk/Toggle;

    new-instance v1, Lcom/x4d/magisk/MainActivity$83;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$83;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1812
    const-string v0, "Battery saver"

    const-string v1, "Turns on your phone\'s own battery saver, including the maker\'s version when it has one"

    const/16 v2, -0x37a9

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->tSaver:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1813
    new-instance v0, Lcom/x4d/magisk/MainActivity$84;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$84;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1819
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1820
    const/16 v0, -0x37a9

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vSaverLvl:Landroid/widget/TextView;

    .line 1821
    const-string v0, "Auto-start at"

    const-string v1, "Turns the saver on by itself when the battery drops to this level"

    const/16 v2, -0x37a9

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vSaverLvl:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1822
    new-instance v0, Lcom/x4d/magisk/MainActivity$85;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$85;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1828
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1829
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const/16 v1, -0x37a9

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAdaptive:Lcom/x4d/magisk/Toggle;

    .line 1830
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAdaptive:Lcom/x4d/magisk/Toggle;

    new-instance v1, Lcom/x4d/magisk/MainActivity$86;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$86;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1836
    const-string v0, "Adaptive battery"

    const-string v1, "Lets the system learn which apps to limit in the background"

    const/16 v2, -0x37a9

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->tAdaptive:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1837
    new-instance v0, Lcom/x4d/magisk/MainActivity$87;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$87;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1843
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1844
    const-string v0, "Modules"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1845
    const-string v0, "Manager Files"

    const-string v1, "Add .sh scripts, switch them on or off, delete them. Runs through Shizuku, no root"

    const v2, -0xad0030

    const v3, -0xad0030

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1846
    new-instance v0, Lcom/x4d/magisk/MainActivity$88;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$88;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1852
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1853
    const-string v0, "Shizuku Signer"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1854
    const-string v0, "Shizuku Signer"

    const-string v1, "Finds apps that use Shizuku and gives them their permissions so they keep working with Shizuku off"

    const v2, -0x749301

    const v3, -0x749301

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1855
    new-instance v0, Lcom/x4d/magisk/MainActivity$89;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$89;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1861
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1862
    const-string v0, "General"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1863
    const v0, -0xb21c01

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->value(I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->vTheme:Landroid/widget/TextView;

    .line 1864
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->vTheme:Landroid/widget/TextView;

    sget-boolean v0, Lcom/x4d/magisk/UI;->dark:Z

    if-eqz v0, :cond_0

    const-string v0, "Dark"

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1865
    const-string v0, "Appearance"

    const-string v1, "Light is the colourful glass look. Dark is a deep black look"

    const v2, -0xb21c01

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vTheme:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1866
    new-instance v0, Lcom/x4d/magisk/MainActivity$90;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$90;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1872
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1873
    const-string v2, "Start on boot"

    const-string v3, "Bring the watchdog back after a restart"

    const v4, -0xb21c01

    const-string v5, "boot"

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->tBoot:Lcom/x4d/magisk/Toggle;

    .line 1874
    const-string v0, "Activity"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1875
    new-instance v8, Lcom/x4d/magisk/GlassLayout;

    const/high16 v0, 0x41b00000    # 22.0f

    const v1, -0x749301

    invoke-direct {v8, p0, v0, v1}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 1876
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 1877
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 1878
    const-string v0, ""

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->statView:Landroid/widget/TextView;

    .line 1879
    iget-object v9, p0, Lcom/x4d/magisk/MainActivity;->statView:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1880
    const-string v0, ""

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0x44000001

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->logView:Landroid/widget/TextView;

    .line 1881
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->logView:Landroid/widget/TextView;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1882
    iget-object v9, p0, Lcom/x4d/magisk/MainActivity;->logView:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1883
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1884
    invoke-static {p0, v7}, Lcom/x4d/magisk/QuickSetup;->addTo(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v7}, Lcom/x4d/magisk/MainActivity;->scroller(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0

    .line 1864
    :cond_0
    const-string v0, "Light"

    goto/16 :goto_0
.end method

.method private button(Ljava/lang/String;I)Lcom/x4d/magisk/GlassLayout;
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 280
    new-instance v0, Lcom/x4d/magisk/GlassLayout;

    const/high16 v1, 0x42000000    # 32.0f

    invoke-direct {v0, p0, v1, p2}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 281
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setGravity(I)V

    .line 282
    const/high16 v1, 0x41880000    # 17.0f

    const/4 v2, -0x1

    invoke-direct {p0, p1, v1, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;)V

    .line 283
    invoke-virtual {v0, v3}, Lcom/x4d/magisk/GlassLayout;->setClickable(Z)V

    .line 284
    invoke-virtual {v0, v3}, Lcom/x4d/magisk/GlassLayout;->setRipple(Z)V

    .line 285
    const v1, 0x3f733333    # 0.95f

    const v2, 0x3f666666    # 0.9f

    invoke-direct {p0, v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->squish(Landroid/view/View;FF)V

    .line 286
    return-object v0
.end method

.method private capLine(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 594
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 595
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 596
    const/high16 v0, 0x41600000    # 14.0f

    const v2, -0x33000001    # -1.3421772E8f

    invoke-direct {p0, p1, v0, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v2, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move v3, v1

    move v4, v1

    move v5, v1

    move v6, v1

    invoke-direct/range {v0 .. v7}, Lcom/x4d/magisk/MainActivity;->lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    invoke-virtual {v8, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 598
    return-object v8
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 261
    invoke-static {p0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private enter(Landroid/widget/LinearLayout;)V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 357
    if-eqz p1, :cond_0

    .line 358
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 359
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 360
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 361
    invoke-virtual {v1, v9}, Landroid/view/View;->setAlpha(F)V

    .line 362
    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 363
    const v2, 0x3f733333    # 0.95f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 364
    const v2, 0x3f6b851f    # 0.92f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    .line 365
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x32

    int-to-long v4, v0

    const-wide/16 v6, 0x41

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x3b6

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v2, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 358
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 368
    :cond_0
    return-void
.end method

.method private loadIcon(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    .prologue
    .line 1416
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/x4d/magisk/MainActivity$52;

    invoke-direct {v1, p0, p1, p2}, Lcom/x4d/magisk/MainActivity$52;-><init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 1436
    :goto_0
    return-void

    .line 1434
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 8

    .prologue
    .line 245
    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/x4d/magisk/MainActivity;->lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method private lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5

    .prologue
    .line 249
    if-lez p1, :cond_0

    .line 250
    int-to-float v0, p1

    invoke-static {p0, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 252
    :cond_0
    if-lez p2, :cond_1

    .line 253
    int-to-float v0, p2

    invoke-static {p0, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p2

    .line 255
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2, p7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 256
    int-to-float v1, p3

    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v2, p4

    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v3, p5

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v4, p6

    invoke-static {p0, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 257
    return-object v0
.end method

.method private makeRow()Landroid/view/View;
    .locals 13

    .prologue
    const/4 v12, -0x2

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v9, 0x1

    const/4 v8, -0x1

    const/4 v3, 0x0

    .line 1345
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1346
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1347
    const/16 v0, 0x10

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1348
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    invoke-direct {p0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {v10, v0, v1, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1349
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0, v8}, Lcom/x4d/magisk/UI;->card(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1350
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v8, v12}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1351
    new-instance v11, Lcom/x4d/magisk/MainActivity$RowHolder;

    const/4 v0, 0x0

    invoke-direct {v11, v0}, Lcom/x4d/magisk/MainActivity$RowHolder;-><init>(Lcom/x4d/magisk/MainActivity$1;)V

    .line 1352
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    .line 1353
    iget-object v0, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1354
    iget-object v7, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    const/16 v1, 0x2e

    const/16 v2, 0x2e

    const/16 v5, 0xc

    move-object v0, p0

    move v4, v3

    move v6, v3

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1355
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1356
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1357
    const-string v1, ""

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v1, v2, v8}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->name:Landroid/widget/TextView;

    .line 1358
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->name:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1359
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->name:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1360
    const-string v1, ""

    const/high16 v2, 0x41300000    # 11.0f

    const v4, -0x77000001

    invoke-direct {p0, v1, v2, v4}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->pkg:Landroid/widget/TextView;

    .line 1361
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->pkg:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1362
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->pkg:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1363
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->name:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1364
    iget-object v1, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->pkg:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1365
    const/16 v7, 0x8

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v2, p0

    move v4, v12

    move v5, v3

    move v6, v3

    move v8, v3

    invoke-direct/range {v2 .. v9}, Lcom/x4d/magisk/MainActivity;->lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1366
    new-instance v0, Lcom/x4d/magisk/Toggle;

    const v1, -0xad0030

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v0, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    .line 1367
    iget-object v0, v11, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1368
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1369
    return-object v10
.end method

.method private medium(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 239
    invoke-direct {p0, p1, p2, p3}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 240
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 241
    return-object v0
.end method

.method private pageTitle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v1, -0x2

    .line 346
    const/high16 v0, 0x41e00000    # 28.0f

    const/4 v2, -0x1

    invoke-direct {p0, p2, v0, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    move-object v0, p0

    move v2, v1

    move v5, v4

    move v6, v3

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    const/high16 v0, 0x41500000    # 13.0f

    const v2, -0x66000001

    invoke-direct {p0, p3, v0, v2}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    const/4 v3, 0x3

    const/16 v6, 0xe

    move-object v0, p0

    move v2, v1

    move v5, v4

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    return-void
.end method

.method private row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;
    .locals 10

    .prologue
    .line 294
    new-instance v8, Lcom/x4d/magisk/GlassLayout;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {v8, p0, v0, p3}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 295
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 296
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOrientation(I)V

    .line 297
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setGravity(I)V

    .line 298
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 299
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 301
    const/high16 v0, 0x41800000    # 16.0f

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    if-eqz p2, :cond_0

    .line 303
    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0x66000001

    invoke-direct {p0, p2, v0, v1}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 304
    const/4 v1, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 305
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    :cond_0
    const/4 v1, 0x0

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/x4d/magisk/MainActivity;->lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    if-eqz p4, :cond_1

    .line 309
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, p4, v0}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setClickable(Z)V

    .line 312
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setRipple(Z)V

    .line 313
    const v0, 0x3f79999a    # 0.975f

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v8, v0, v1}, Lcom/x4d/magisk/MainActivity;->squish(Landroid/view/View;FF)V

    .line 314
    return-object v8
.end method

.method private scroller(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
    .locals 5

    .prologue
    const/high16 v3, 0x41900000    # 18.0f

    .line 330
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 331
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 332
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 333
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x42dc0000    # 110.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 335
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    new-instance v1, Lcom/x4d/magisk/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$5;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 342
    return-object v0
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 324
    const/high16 v0, 0x41900000    # 18.0f

    const v1, -0xad0030

    invoke-direct {p0, p1, v0, v1}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 325
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 326
    return-object v0
.end method

.method private setLabel(Lcom/x4d/magisk/GlassLayout;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 290
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/x4d/magisk/GlassLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    return-void
.end method

.method private sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V
    .locals 17

    .prologue
    .line 406
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/x4d/magisk/MainActivity;->sheetLayer:Landroid/widget/FrameLayout;

    if-nez v2, :cond_6

    .line 407
    new-instance v11, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 408
    const/4 v2, 0x1

    invoke-virtual {v11, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 409
    new-instance v12, Landroid/view/View;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 410
    const/high16 v2, -0x50000000

    invoke-virtual {v12, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 411
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/view/View;->setAlpha(F)V

    .line 412
    new-instance v2, Lcom/x4d/magisk/MainActivity$7;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/x4d/magisk/MainActivity$7;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v12, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    new-instance v13, Lcom/x4d/magisk/GlassLayout;

    const/high16 v2, 0x41e00000    # 28.0f

    const v3, -0xad0030

    move-object/from16 v0, p0

    invoke-direct {v13, v0, v2, v3}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 420
    const/high16 v2, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v13, v2, v3, v4, v5}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 421
    const/high16 v2, 0x41980000    # 19.0f

    const/4 v3, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xa

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v13, v9, v2}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 423
    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 424
    const/4 v2, 0x0

    move v10, v2

    .line 427
    :goto_0
    move-object/from16 v0, p2

    array-length v2, v0

    if-ge v10, v2, :cond_5

    .line 428
    new-instance v15, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 429
    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 430
    const/16 v2, 0x10

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 431
    const/high16 v2, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v15, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 432
    move/from16 v0, p4

    if-ne v10, v0, :cond_1

    const/4 v2, 0x1

    move v9, v2

    .line 433
    :goto_1
    if-eqz v9, :cond_2

    const-string v2, "\u25cf"

    move-object v3, v2

    :goto_2
    const/high16 v4, 0x41800000    # 16.0f

    if-eqz v9, :cond_3

    const v2, -0xad0030

    :goto_3
    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v2}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v16

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    new-instance v16, Landroid/widget/LinearLayout;

    invoke-direct/range {v16 .. v17}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 435
    const/4 v2, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 436
    if-eqz v9, :cond_4

    aget-object v2, p2, v10

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0xad0030

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3, v4}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    :goto_4
    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 437
    if-eqz p3, :cond_0

    aget-object v2, p3, v10

    if-eqz v2, :cond_0

    .line 438
    aget-object v2, p3, v10

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x77000001

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3, v4}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 440
    :cond_0
    const/4 v3, 0x0

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/x4d/magisk/MainActivity;->lp(IIIIIIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    const/4 v2, 0x1

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 442
    new-instance v2, Lcom/x4d/magisk/MainActivity$8;

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-direct {v2, v0, v1, v10}, Lcom/x4d/magisk/MainActivity$8;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/MainActivity$Pick;I)V

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    .line 472
    goto/16 :goto_0

    .line 432
    :cond_1
    const/4 v2, 0x0

    move v9, v2

    goto/16 :goto_1

    .line 433
    :cond_2
    const-string v2, "\u25cb"

    move-object v3, v2

    goto/16 :goto_2

    :cond_3
    const v2, -0x7f000001

    goto/16 :goto_3

    .line 436
    :cond_4
    aget-object v2, p2, v10

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, -0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3, v4}, Lcom/x4d/magisk/MainActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    goto :goto_4

    .line 452
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/x4d/magisk/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 453
    new-instance v3, Lcom/x4d/magisk/MainActivity$9;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v3, v0, v1, v2}, Lcom/x4d/magisk/MainActivity$9;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;I)V

    .line 459
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 460
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v14, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 461
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v3, v2}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x50

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 463
    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 464
    invoke-virtual {v11, v13, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v11, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 466
    move-object/from16 v0, p0

    iput-object v11, v0, Lcom/x4d/magisk/MainActivity;->sheetLayer:Landroid/widget/FrameLayout;

    .line 467
    invoke-virtual {v12}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v4, 0xf0

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 468
    const/high16 v2, 0x44020000    # 520.0f

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v13, v2}, Lcom/x4d/magisk/GlassLayout;->setTranslationY(F)V

    .line 469
    invoke-virtual {v13}, Lcom/x4d/magisk/GlassLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v4, 0x28a

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    sget-object v3, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 474
    :cond_6
    return-void
.end method

.method private squish(Landroid/view/View;FF)V
    .locals 1

    .prologue
    .line 265
    new-instance v0, Lcom/x4d/magisk/MainActivity$4;

    invoke-direct {v0, p0, p2, p3}, Lcom/x4d/magisk/MainActivity$4;-><init>(Lcom/x4d/magisk/MainActivity;FF)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 277
    return-void
.end method

.method private startClean(Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 732
    iget-boolean v1, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    if-eqz v1, :cond_0

    .line 733
    const-string v0, "Already cleaning\u2026"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 734
    const/4 v0, 0x0

    .line 738
    :goto_0
    return v0

    .line 736
    :cond_0
    iput-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    .line 737
    invoke-virtual {p0, p1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 1689
    new-instance v7, Lcom/x4d/magisk/Toggle;

    invoke-direct {v7, p0, p4}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 1690
    new-instance v0, Lcom/x4d/magisk/MainActivity$71;

    invoke-direct {v0, p0, p5}, Lcom/x4d/magisk/MainActivity$71;-><init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1696
    invoke-direct {p0, p2, p3, p4, v7}, Lcom/x4d/magisk/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v8

    .line 1697
    new-instance v0, Lcom/x4d/magisk/MainActivity$72;

    invoke-direct {v0, p0, v7}, Lcom/x4d/magisk/MainActivity$72;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/GlassLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1703
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v6, 0x8

    move-object v0, p0

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/MainActivity;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1704
    return-object v7
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 231
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 234
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    return-object v0
.end method

.method private value(I)Landroid/widget/TextView;
    .locals 2

    .prologue
    .line 318
    const-string v0, ""

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v0, v1, p1}, Lcom/x4d/magisk/MainActivity;->medium(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 319
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 320
    return-object v0
.end method


# virtual methods
.method public adaptiveToggled(Z)V
    .locals 2

    .prologue
    .line 1009
    const-string v0, "adaptive"

    invoke-static {p0, v0, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1010
    const-string v0, "adaptiveTouched"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1011
    if-eqz p1, :cond_0

    const-string v0, "Adaptive battery on."

    :goto_0
    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->saverApply(Ljava/lang/String;)V

    .line 1012
    return-void

    .line 1011
    :cond_0
    const-string v0, "Adaptive battery off."

    goto :goto_0
.end method

.method public askAllFiles()V
    .locals 4

    .prologue
    .line 857
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 858
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 868
    :goto_0
    const-string v0, "Allow \'All files access\' for X4D Magisk, then tap Clean junk files again. With Shizuku you only need to do this once from Review permissions."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 869
    return-void

    .line 860
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 862
    :catch_0
    move-exception v0

    .line 864
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 865
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method public bindRow(ILandroid/view/View;)Landroid/view/View;
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 1373
    if-nez p2, :cond_0

    .line 1374
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->makeRow()Landroid/view/View;

    move-result-object p2

    .line 1376
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/MainActivity$RowHolder;

    .line 1377
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/x4d/magisk/Games$App;

    .line 1378
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->name:Landroid/widget/TextView;

    iget-object v3, v1, Lcom/x4d/magisk/Games$App;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1379
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->pkg:Landroid/widget/TextView;

    iget-object v3, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1380
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v2, v7}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1381
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    iget-object v4, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1382
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    new-instance v3, Lcom/x4d/magisk/MainActivity$50;

    invoke-direct {v3, p0, v1}, Lcom/x4d/magisk/MainActivity$50;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Games$App;)V

    invoke-virtual {v2, v3}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 1388
    new-instance v2, Lcom/x4d/magisk/MainActivity$51;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$51;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/MainActivity$RowHolder;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1394
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    iget-object v3, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1395
    iget-object v2, p0, Lcom/x4d/magisk/MainActivity;->icons:Landroid/util/LruCache;

    iget-object v3, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    .line 1396
    if-eqz v2, :cond_2

    .line 1397
    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1402
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1403
    invoke-virtual {p2, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1404
    invoke-virtual {p2, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 1405
    const/16 v0, 0xe

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->animatedRows:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1406
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->animatedRows:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1407
    invoke-virtual {p2, v5}, Landroid/view/View;->setAlpha(F)V

    .line 1408
    const/high16 v0, 0x42080000    # 34.0f

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 1409
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-long v2, p1

    const-wide/16 v4, 0x32

    mul-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x28a

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1411
    :cond_1
    return-object p2

    .line 1399
    :cond_2
    iget-object v2, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1400
    iget-object v1, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->icon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lcom/x4d/magisk/MainActivity;->loadIcon(Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_0
.end method

.method public dismissSheet()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x104

    .line 477
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->sheetLayer:Landroid/widget/FrameLayout;

    .line 478
    if-eqz v0, :cond_0

    .line 479
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/x4d/magisk/MainActivity;->sheetLayer:Landroid/widget/FrameLayout;

    .line 480
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x44160000    # 600.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 481
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$10;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$10;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/widget/FrameLayout;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 488
    :cond_0
    return-void
.end method

.method public doDeepClean()V
    .locals 3

    .prologue
    .line 784
    const-string v0, "Deep cleaning\u2026 this takes a few seconds."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->startClean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 785
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 786
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$24;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$24;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 802
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 804
    :cond_0
    return-void
.end method

.method public doJunkDelete(Lcom/x4d/magisk/Cleaner$Scan;[Z)V
    .locals 3

    .prologue
    .line 913
    const-string v0, "Cleaning junk\u2026"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->startClean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 914
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 915
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$30;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/x4d/magisk/MainActivity$30;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Cleaner$Scan;[ZLandroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 927
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 929
    :cond_0
    return-void
.end method

.method public finishClean(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 743
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/MainActivity$21;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/MainActivity$21;-><init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 750
    return-void
.end method

.method public junkDialog(Lcom/x4d/magisk/Cleaner$Scan;)V
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 874
    sget-object v0, Lcom/x4d/magisk/Cleaner;->CATS:[Ljava/lang/String;

    array-length v0, v0

    new-array v5, v0, [Ljava/lang/String;

    .line 875
    sget-object v0, Lcom/x4d/magisk/Cleaner;->CATS:[Ljava/lang/String;

    array-length v0, v0

    new-array v6, v0, [Z

    .line 876
    const-wide/16 v2, 0x0

    move v0, v1

    .line 878
    :goto_0
    array-length v4, v5

    if-ge v0, v4, :cond_2

    .line 879
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/x4d/magisk/Cleaner;->CATS:[Ljava/lang/String;

    aget-object v7, v7, v0

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "  \u00b7  "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1, v0}, Lcom/x4d/magisk/Cleaner$Scan;->describe(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v0

    .line 880
    const/4 v4, 0x4

    if-eq v0, v4, :cond_1

    const/4 v4, 0x1

    :goto_1
    aput-boolean v4, v6, v0

    .line 881
    aget-boolean v4, v6, v0

    if-eqz v4, :cond_0

    .line 882
    invoke-virtual {p1, v0}, Lcom/x4d/magisk/Cleaner$Scan;->bytes(I)J

    move-result-wide v8

    add-long/2addr v2, v8

    .line 884
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v4, v1

    .line 880
    goto :goto_1

    .line 886
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Junk found \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2, v3}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/MainActivity$28;

    invoke-direct {v1, p0, v6}, Lcom/x4d/magisk/MainActivity$28;-><init>(Lcom/x4d/magisk/MainActivity;[Z)V

    invoke-virtual {v0, v5, v6, v1}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Clean"

    new-instance v2, Lcom/x4d/magisk/MainActivity$27;

    invoke-direct {v2, p0, p1, v6}, Lcom/x4d/magisk/MainActivity$27;-><init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Cleaner$Scan;[Z)V

    .line 891
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    const/4 v0, 0x0

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 896
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 897
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->systemCacheIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 898
    const-string v2, "App caches"

    new-instance v3, Lcom/x4d/magisk/MainActivity$29;

    invoke-direct {v3, p0, v1}, Lcom/x4d/magisk/MainActivity$29;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Intent;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 908
    :cond_3
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 909
    return-void
.end method

.method public moduleDo(Z)V
    .locals 3

    .prologue
    .line 1162
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1163
    if-eqz p1, :cond_0

    const-string v0, "Installing\u2026 allow root if your manager asks."

    :goto_0
    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1164
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$43;

    invoke-direct {v2, p0, p1, v1}, Lcom/x4d/magisk/MainActivity$43;-><init>(Lcom/x4d/magisk/MainActivity;ZLandroid/content/Context;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1182
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1183
    return-void

    .line 1163
    :cond_0
    const-string v0, "Removing\u2026"

    goto :goto_0
.end method

.method public moduleMenu()V
    .locals 6

    .prologue
    const/4 v3, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1152
    const-string v1, "Boot module"

    new-array v2, v3, [Ljava/lang/String;

    const-string v0, "Install / update"

    aput-object v0, v2, v4

    const-string v0, "Remove"

    aput-object v0, v2, v5

    new-array v3, v3, [Ljava/lang/String;

    const-string v0, "Copies it into Magisk, KernelSU or APatch and starts it now. It also starts on every boot."

    aput-object v0, v3, v4

    const-string v0, "Restores everything and deletes the module"

    aput-object v0, v3, v5

    const/4 v4, -0x1

    new-instance v5, Lcom/x4d/magisk/MainActivity$42;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$42;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1158
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .prologue
    .line 1016
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/Handover;->onResult(Landroid/app/Activity;II)V

    .line 1017
    const/16 v0, 0x1092

    if-ne p1, v0, :cond_2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    if-eqz p3, :cond_2

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    if-eqz v0, :cond_2

    .line 1018
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1019
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1020
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1021
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1020
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1023
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1024
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1026
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->onPicked(Ljava/util/List;)V

    .line 1028
    :cond_2
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 210
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    invoke-virtual {v0}, Lcom/x4d/magisk/ModuleScreen;->close()V

    .line 228
    :goto_0
    return-void

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    if-eqz v0, :cond_1

    .line 215
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    invoke-virtual {v0}, Lcom/x4d/magisk/SignerScreen;->close()V

    goto :goto_0

    .line 218
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->sheetLayer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_3

    .line 219
    iget v0, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    if-nez v0, :cond_2

    .line 220
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_0

    .line 223
    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->showTab(I)V

    goto :goto_0

    .line 227
    :cond_3
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->dismissSheet()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .prologue
    const/high16 v6, 0x41600000    # 14.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v5, -0x1

    .line 140
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 141
    const-string v0, "theme"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    .line 142
    :goto_0
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 143
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/x4d/magisk/UI;->bgColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 144
    new-instance v0, Lcom/x4d/magisk/LiquidBackground;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/LiquidBackground;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->bg:Lcom/x4d/magisk/LiquidBackground;

    .line 145
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->bg:Lcom/x4d/magisk/LiquidBackground;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->pages:Landroid/widget/FrameLayout;

    .line 147
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->pages:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->buildHome()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v2

    .line 149
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->buildGames()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v1

    .line 150
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->buildConfig()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v1

    .line 151
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    const/4 v1, 0x3

    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->buildWatch()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v1

    move v1, v2

    .line 153
    :goto_1
    const/4 v0, 0x4

    if-ge v1, v0, :cond_2

    .line 154
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->pages:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    aget-object v3, v3, v1

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    aget-object v3, v0, v1

    if-nez v1, :cond_1

    move v0, v2

    :goto_2
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 156
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_0
    move v0, v2

    .line 141
    goto :goto_0

    .line 155
    :cond_1
    const/16 v0, 0x8

    goto :goto_2

    .line 158
    :cond_2
    new-instance v0, Lcom/x4d/magisk/NavBar;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/NavBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->nav:Lcom/x4d/magisk/NavBar;

    .line 159
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v3, 0x50

    invoke-direct {v0, v5, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 160
    invoke-static {p0, v6}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v6}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 161
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->nav:Lcom/x4d/magisk/NavBar;

    invoke-virtual {v1, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->nav:Lcom/x4d/magisk/NavBar;

    new-instance v1, Lcom/x4d/magisk/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$2;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/NavBar;->setListener(Lcom/x4d/magisk/NavBar$Listener;)V

    .line 168
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->setContentView(Landroid/view/View;)V

    .line 169
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refreshConfig()V

    .line 170
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 171
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v2

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->enter(Landroid/widget/LinearLayout;)V

    .line 172
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->scanGames()V

    .line 173
    invoke-static/range {p0 .. p0}, Lcom/x4d/magisk/AdbActivity;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 204
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 205
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 206
    return-void
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 195
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 196
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 197
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 200
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 177
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/x4d/magisk/Perms;->onResume(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->resume(Landroid/content/Context;)V

    .line 178
    new-instance v0, Lcom/x4d/magisk/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/MainActivity$3;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-static {p0, v0}, Lcom/x4d/magisk/ModuleInstaller;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 184
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 185
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->titleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 188
    :cond_0
    const-string v0, "master"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ovl"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 189
    :cond_1
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 191
    :cond_2
    return-void
.end method

.method public openModules()V
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 1031
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    if-eqz v0, :cond_0

    .line 1044
    :goto_0
    return-void

    .line 1034
    :cond_0
    new-instance v0, Lcom/x4d/magisk/ModuleScreen;

    new-instance v1, Lcom/x4d/magisk/MainActivity$35;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$35;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/ModuleScreen;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    .line 1043
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->moduleScreen:Lcom/x4d/magisk/ModuleScreen;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method public overlayDenied()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 722
    const-string v0, "ovl"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 723
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 725
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 728
    :goto_0
    const-string v0, "Allow \'Display over other apps\', then switch the overlay on again."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 729
    return-void

    .line 726
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public overlayToggled(Z)V
    .locals 3

    .prologue
    .line 664
    const-string v0, "ovl"

    invoke-static {p0, v0, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 665
    if-nez p1, :cond_0

    .line 666
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 667
    const-string v0, "Stats overlay off."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 699
    :goto_0
    return-void

    .line 670
    :cond_0
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->askNotifications()V

    .line 671
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->overlay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 672
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->startOverlay()V

    goto :goto_0

    .line 673
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 674
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 675
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$19;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$19;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 695
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 697
    :cond_2
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->overlayDenied()V

    goto :goto_0
.end method

.method public pickDns()V
    .locals 0

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->show(Landroid/app/Activity;)V

    return-void
.end method

.method public pickDriver()V
    .locals 6

    .prologue
    .line 1659
    const-string v1, "Game driver mode"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->DRIVER:[Ljava/lang/String;

    sget-object v3, Lcom/x4d/magisk/MainActivity;->DRIVER_SUB:[Ljava/lang/String;

    const-string v0, "driver"

    const/4 v4, 0x0

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$68;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$68;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1666
    return-void
.end method

.method public pickFps()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 1640
    sget-object v0, Lcom/x4d/magisk/MainActivity;->FPS:[I

    array-length v0, v0

    new-array v2, v0, [Ljava/lang/String;

    .line 1641
    const-string v0, "fps"

    const/16 v3, 0x3c

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    move v0, v1

    move v4, v1

    .line 1643
    :goto_0
    sget-object v1, Lcom/x4d/magisk/MainActivity;->FPS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 1644
    sget-object v1, Lcom/x4d/magisk/MainActivity;->FPS:[I

    aget v1, v1, v0

    if-nez v1, :cond_1

    const-string v1, "Off"

    :goto_1
    aput-object v1, v2, v0

    .line 1645
    sget-object v1, Lcom/x4d/magisk/MainActivity;->FPS:[I

    aget v1, v1, v0

    if-ne v1, v3, :cond_0

    move v4, v0

    .line 1643
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1644
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/x4d/magisk/MainActivity;->FPS:[I

    aget v5, v5, v0

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " FPS"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1649
    :cond_2
    const-string v1, "Set Fps"

    const/4 v3, 0x0

    new-instance v5, Lcom/x4d/magisk/MainActivity$67;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$67;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1656
    return-void
.end method

.method public pickGame(Ljava/lang/String;Z)V
    .locals 1

    .prologue
    .line 1439
    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/Prefs;->setGame(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1440
    if-eqz p2, :cond_0

    .line 1441
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1445
    :goto_0
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->updateGamesSub()V

    .line 1446
    return-void

    .line 1443
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public pickKeep()V
    .locals 10

    .prologue
    const/4 v9, 0x3

    const/4 v8, 0x1

    const/4 v3, 0x4

    const/4 v6, 0x2

    const/4 v5, 0x0

    .line 942
    new-array v7, v3, [I

    fill-array-data v7, :array_0

    .line 943
    const-string v0, "keepMin"

    const/16 v1, 0xf

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    move v0, v5

    move v4, v6

    .line 945
    :goto_0
    array-length v2, v7

    if-ge v0, v2, :cond_1

    .line 946
    aget v2, v7, v0

    if-ne v2, v1, :cond_0

    move v4, v0

    .line 945
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 950
    :cond_1
    const-string v1, "Protect recent apps"

    new-array v2, v3, [Ljava/lang/String;

    const-string v0, "Off"

    aput-object v0, v2, v5

    const-string v0, "Last 5 min"

    aput-object v0, v2, v8

    const-string v0, "Last 15 min"

    aput-object v0, v2, v6

    const-string v0, "Last 30 min"

    aput-object v0, v2, v9

    new-array v3, v3, [Ljava/lang/String;

    const-string v0, "Only the app on screen is protected"

    aput-object v0, v3, v5

    const-string v0, "Apps used in the last 5 minutes stay open"

    aput-object v0, v3, v8

    const-string v0, "Apps used in the last 15 minutes stay open"

    aput-object v0, v3, v6

    const-string v0, "Apps used in the last 30 minutes stay open"

    aput-object v0, v3, v9

    new-instance v5, Lcom/x4d/magisk/MainActivity$32;

    invoke-direct {v5, p0, v7}, Lcom/x4d/magisk/MainActivity$32;-><init>(Lcom/x4d/magisk/MainActivity;[I)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 957
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 958
    const-string v0, "Recent-app protection needs Usage access. Run Review permissions."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 960
    :cond_2
    return-void

    .line 942
    :array_0
    .array-data 4
        0x0
        0x5
        0xf
        0x1e
    .end array-data
.end method

.method public pickOvlApps()V
    .locals 2

    .prologue
    .line 1087
    const-string v0, "Loading apps\u2026"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1088
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/MainActivity$39;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$39;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1099
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1100
    return-void
.end method

.method public pickOvlMode()V
    .locals 0

    invoke-static {p0}, Lcom/x4d/magisk/StatsInfo;->pick(Landroid/app/Activity;)V

    return-void
.end method

.method public pickOvlPos()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 1196
    const-string v1, "Position"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->OVL_POS:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "Under the status bar, left"

    aput-object v0, v3, v5

    const/4 v0, 0x1

    const-string v4, "Under the status bar, right"

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const-string v4, "Above the navigation bar, left"

    aput-object v4, v3, v0

    const/4 v0, 0x3

    const-string v4, "Above the navigation bar, right"

    aput-object v4, v3, v0

    const-string v0, "ovlPos"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$45;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$45;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1203
    return-void
.end method

.method public pickOvlTarget()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 1074
    const-string v1, "Track"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->OVL_TARGET:[Ljava/lang/String;

    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "Whatever app is on screen right now"

    aput-object v0, v3, v5

    const/4 v0, 0x1

    const-string v4, "Only the apps you pick below"

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const-string v4, "Only apps in your watchdog game list"

    aput-object v4, v3, v0

    const-string v0, "ovlTarget"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$38;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$38;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1084
    return-void
.end method

.method public pickRamMode()V
    .locals 6

    .prologue
    const/4 v3, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1927
    const-string v1, "Cleaning strength"

    new-array v2, v3, [Ljava/lang/String;

    const-string v0, "Standard"

    aput-object v0, v2, v5

    const-string v0, "Strong"

    aput-object v0, v2, v4

    new-array v3, v3, [Ljava/lang/String;

    const-string v0, "One pass over background apps"

    aput-object v0, v3, v5

    const-string v0, "Two passes, so apps that restart right away are cleared too"

    aput-object v0, v3, v4

    const-string v0, "ramMode"

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$92;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$92;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1934
    return-void
.end method

.method public pickRamWatch()V
    .locals 8

    .prologue
    const/4 v0, 0x2

    const/4 v4, 0x1

    const/4 v7, 0x0

    .line 932
    const-string v1, "RAM watchdog"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->RAM_WATCH:[Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v5, "No automatic cleaning outside games"

    aput-object v5, v3, v7

    const-string v5, "Adaptive: cleans background apps when free RAM runs low, sooner while you scroll or watch in heavy apps like TikTok, even if they are not selected as games"

    aput-object v5, v3, v4

    const-string v5, "Cleans background apps every 5 minutes while the screen is on"

    aput-object v5, v3, v0

    const-string v5, "ramWatch"

    const-string v6, "ramAlways"

    invoke-static {p0, v6, v7}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_0

    :goto_0
    invoke-static {p0, v5, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$31;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$31;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 939
    return-void

    :cond_0
    move v0, v4

    .line 932
    goto :goto_0
.end method

.method public pickRefresh()V
    .locals 0

    invoke-static {p0}, Lcom/x4d/magisk/GameTune;->pickRefresh(Lcom/x4d/magisk/MainActivity;)V

    return-void
.end method

.method public pickSaverLvl()V
    .locals 11

    .prologue
    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x5

    const/4 v5, 0x0

    .line 990
    new-array v6, v7, [I

    fill-array-data v6, :array_0

    .line 991
    const-string v0, "saverLvl"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    move v0, v5

    move v4, v5

    .line 993
    :goto_0
    array-length v2, v6

    if-ge v0, v2, :cond_1

    .line 994
    aget v2, v6, v0

    if-ne v2, v1, :cond_0

    move v4, v0

    .line 993
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 998
    :cond_1
    const-string v1, "Auto-start at"

    new-array v2, v7, [Ljava/lang/String;

    const-string v0, "System default"

    aput-object v0, v2, v5

    const-string v0, "15%"

    aput-object v0, v2, v8

    const-string v0, "20%"

    aput-object v0, v2, v9

    const-string v0, "30%"

    aput-object v0, v2, v10

    const/4 v0, 0x4

    const-string v3, "50%"

    aput-object v3, v2, v0

    new-array v3, v7, [Ljava/lang/String;

    const-string v0, "Keep the phone\'s own setting"

    aput-object v0, v3, v5

    const-string v0, "Start the saver at 15% battery"

    aput-object v0, v3, v8

    const-string v0, "Start the saver at 20% battery"

    aput-object v0, v3, v9

    const-string v0, "Start the saver at 30% battery"

    aput-object v0, v3, v10

    const/4 v0, 0x4

    const-string v5, "Start the saver at 50% battery"

    aput-object v5, v3, v0

    new-instance v5, Lcom/x4d/magisk/MainActivity$34;

    invoke-direct {v5, p0, v6}, Lcom/x4d/magisk/MainActivity$34;-><init>(Lcom/x4d/magisk/MainActivity;[I)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1006
    return-void

    .line 990
    nop

    :array_0
    .array-data 4
        0x0
        0xf
        0x14
        0x1e
        0x32
    .end array-data
.end method

.method public pickTheme()V
    .locals 0

    invoke-static {p0}, Lcom/x4d/magisk/Theme;->pick(Landroid/app/Activity;)V

    return-void
.end method

.method public pickThermal()V
    .locals 6

    .prologue
    .line 1630
    const-string v1, "Thermal Config"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->THERMAL:[Ljava/lang/String;

    sget-object v3, Lcom/x4d/magisk/MainActivity;->THERMAL_SUB:[Ljava/lang/String;

    const-string v0, "thermal"

    const/4 v4, 0x1

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$66;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$66;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1637
    return-void
.end method

.method public pickTouch()V
    .locals 6

    .prologue
    .line 1679
    const-string v1, "Touchscreen mode"

    sget-object v2, Lcom/x4d/magisk/MainActivity;->TOUCH:[Ljava/lang/String;

    sget-object v3, Lcom/x4d/magisk/MainActivity;->TOUCH_SUB:[Ljava/lang/String;

    const-string v0, "touch"

    const/4 v4, 0x0

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Lcom/x4d/magisk/MainActivity$70;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/MainActivity$70;-><init>(Lcom/x4d/magisk/MainActivity;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V

    .line 1686
    return-void
.end method

.method public refresh()V
    .locals 12

    .prologue
    const v5, -0xad0030

    const/4 v1, 0x2

    const/16 v4, -0x37a9

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1942
    const-string v0, "master"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    .line 1943
    const-string v0, "manual"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v7

    .line 1944
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    .line 1945
    if-nez v6, :cond_0

    const-string v8, "ovl"

    invoke-static {p0, v8, v3}, Lcom/x4d/magisk/XiaomiPerf;->keep(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_1

    :cond_0
    sget-boolean v8, Lcom/x4d/magisk/GuardService;->running:Z

    if-nez v8, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, p0, Lcom/x4d/magisk/MainActivity;->lastKick:J

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x1f40

    cmp-long v8, v8, v10

    if-lez v8, :cond_1

    .line 1946
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, p0, Lcom/x4d/magisk/MainActivity;->lastKick:J

    .line 1947
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 1949
    :cond_1
    if-nez v6, :cond_2

    if-eqz v0, :cond_5

    .line 1950
    :cond_2
    if-eqz v0, :cond_4

    move v0, v1

    .line 1954
    :goto_0
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orb:Lcom/x4d/magisk/OrbView;

    invoke-virtual {v8, v0}, Lcom/x4d/magisk/OrbView;->setState(I)V

    .line 1955
    if-nez v0, :cond_6

    .line 1956
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    const-string v8, "Watchdog is off"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1957
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    const-string v8, "Turn it on, then pick your games"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1983
    :goto_1
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->masterLabel:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Watchdog: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v6, :cond_d

    const-string v0, "ON"

    :goto_2
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1984
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->masterBtn:Lcom/x4d/magisk/GlassLayout;

    invoke-virtual {v0, v6}, Lcom/x4d/magisk/GlassLayout;->setActive(Z)V

    .line 1985
    iget-object v6, p0, Lcom/x4d/magisk/MainActivity;->boostLabel:Landroid/widget/TextView;

    if-eqz v7, :cond_e

    const-string v0, "Boost now: ON"

    :goto_3
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1986
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->boostBtn:Lcom/x4d/magisk/GlassLayout;

    invoke-virtual {v0, v7}, Lcom/x4d/magisk/GlassLayout;->setActive(Z)V

    .line 1987
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v6

    .line 1988
    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->shzVal:Landroid/widget/TextView;

    .line 1989
    if-ne v6, v1, :cond_10

    .line 1990
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->viaRoot()Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "Root"

    .line 1994
    :goto_4
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1995
    iget-object v7, p0, Lcom/x4d/magisk/MainActivity;->shzVal:Landroid/widget/TextView;

    .line 1996
    if-ne v6, v1, :cond_12

    move v0, v5

    .line 2001
    :goto_5
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2002
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->secure(Landroid/content/Context;)Z

    move-result v1

    .line 2003
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v6

    .line 2004
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->battery(Landroid/content/Context;)Z

    move-result v7

    .line 2005
    if-eqz v1, :cond_14

    if-eqz v6, :cond_14

    if-nez v7, :cond_14

    .line 2006
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    const-string v5, "Battery restricted"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2007
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2020
    :goto_6
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->settingUp:Z

    if-nez v0, :cond_3

    .line 2021
    iget-object v4, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    if-eqz v1, :cond_19

    if-eqz v6, :cond_19

    if-eqz v7, :cond_19

    const-string v0, "Permissions ready"

    :goto_7
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/x4d/magisk/MainActivity;->setLabel(Lcom/x4d/magisk/GlassLayout;Ljava/lang/String;)V

    .line 2023
    :cond_3
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    if-eqz v1, :cond_1a

    if-eqz v6, :cond_1a

    if-eqz v7, :cond_1a

    :goto_8
    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setActive(Z)V

    .line 2024
    iget v0, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1d

    .line 2025
    const-string v0, "sessions"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 2026
    const-string v1, "lastGame"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2027
    iget-object v2, p0, Lcom/x4d/magisk/MainActivity;->statView:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sessions: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\nLast: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 freed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "lastFreedMb"

    invoke-static {p0, v1, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2028
    const/16 v0, 0x8

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->recent(I)Ljava/util/List;

    move-result-object v1

    .line 2029
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2030
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 2031
    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2032
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_a

    :cond_4
    move v0, v2

    .line 1950
    goto/16 :goto_0

    :cond_5
    move v0, v3

    .line 1952
    goto/16 :goto_0

    .line 1958
    :cond_6
    if-ne v0, v2, :cond_9

    .line 1959
    invoke-static {p0}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 1960
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    const-string v9, "Watching for your games"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1961
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    .line 1962
    if-nez v0, :cond_7

    .line 1963
    const-string v0, "Pick games in the Games tab"

    .line 1967
    :goto_b
    invoke-static {p0, v0}, Lcom/x4d/magisk/XiaomiPerf;->sub(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 1965
    :cond_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    if-ne v0, v2, :cond_8

    const-string v0, " game selected"

    :goto_c
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_8
    const-string v0, " games selected"

    goto :goto_c

    .line 1969
    :cond_9
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->orbTitle:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Boosting "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/x4d/magisk/Boost;->activeLabel:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1970
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v8

    .line 1971
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "RAM freed "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v10, Lcom/x4d/magisk/Boost;->freedBytes:J

    invoke-static {v10, v11}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1972
    sget v9, Lcom/x4d/magisk/Boost;->stopped:I

    if-lez v9, :cond_a

    .line 1973
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "  \u00b7  "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v9, Lcom/x4d/magisk/Boost;->stopped:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " apps stopped"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1975
    :cond_a
    const/4 v9, 0x0

    cmpl-float v9, v8, v9

    if-lez v9, :cond_b

    .line 1976
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "  \u00b7  "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "\u00b0C"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1978
    :cond_b
    sget-boolean v8, Lcom/x4d/magisk/Boost;->cooling:Z

    if-eqz v8, :cond_c

    .line 1979
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "  \u00b7  cooling"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1981
    :cond_c
    iget-object v8, p0, Lcom/x4d/magisk/MainActivity;->orbSub:Landroid/widget/TextView;

    invoke-static {p0, v0}, Lcom/x4d/magisk/XiaomiPerf;->sub(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 1983
    :cond_d
    const-string v0, "OFF"

    goto/16 :goto_2

    .line 1985
    :cond_e
    const-string v0, "Boost now"

    goto/16 :goto_3

    .line 1990
    :cond_f
    const-string v0, "Connected"

    goto/16 :goto_4

    .line 1992
    :cond_10
    if-ne v6, v2, :cond_11

    const-string v0, "Needs permission"

    goto/16 :goto_4

    :cond_11
    const-string v0, "Not running"

    goto/16 :goto_4

    .line 1999
    :cond_12
    if-ne v6, v2, :cond_13

    move v0, v4

    goto/16 :goto_5

    :cond_13
    const v0, -0x944b

    goto/16 :goto_5

    .line 2008
    :cond_14
    if-eqz v1, :cond_15

    if-eqz v6, :cond_15

    .line 2009
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    const-string v4, "Ready"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2010
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_6

    .line 2012
    :cond_15
    if-nez v1, :cond_16

    if-eqz v6, :cond_18

    .line 2013
    :cond_16
    if-nez v1, :cond_17

    const-string v0, "Needs secure settings"

    .line 2017
    :goto_d
    iget-object v5, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2018
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->saVal:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_6

    .line 2013
    :cond_17
    const-string v0, "Needs usage access"

    goto :goto_d

    .line 2015
    :cond_18
    const-string v0, "Setup needed"

    goto :goto_d

    .line 2021
    :cond_19
    const-string v0, "Review permissions"

    goto/16 :goto_7

    :cond_1a
    move v2, v3

    .line 2023
    goto/16 :goto_8

    .line 2027
    :cond_1b
    const-string v0, ""

    goto/16 :goto_9

    .line 2034
    :cond_1c
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->logView:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "Nothing yet. Open a selected game."

    :goto_e
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2036
    :cond_1d
    return-void

    .line 2034
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_e
.end method

.method public refreshConfig()V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x0

    .line 1594
    const-string v0, "refresh"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 1595
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->vRefresh:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_0

    const-string v0, "Auto"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u203a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1596
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tFrame:Lcom/x4d/magisk/Toggle;

    const-string v1, "frameCtl"

    invoke-static {p0, v1, v5}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v5}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1597
    const-string v0, "thermal"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1598
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->vThermal:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/x4d/magisk/MainActivity;->THERMAL:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u203a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1599
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->tAuto:Lcom/x4d/magisk/Toggle;

    const-string v2, "autoOpt"

    invoke-static {p0, v2, v5}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v5}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1600
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->autoDesc:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Eases off above "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/x4d/magisk/Boost;->THERMAL_LIMIT:[I

    aget v0, v3, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u00b0C and returns to full speed once cooled"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1601
    const-string v0, "fps"

    const/16 v1, 0x3c

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 1602
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->vFps:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_1

    const-string v0, "Off"

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u203a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1603
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vDriver:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/x4d/magisk/MainActivity;->DRIVER:[Ljava/lang/String;

    const-string v3, "driver"

    invoke-static {p0, v3, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u203a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1604
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vDns:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/x4d/magisk/Boost;->DNS_LABEL:[Ljava/lang/String;

    sget-object v3, Lcom/x4d/magisk/Boost;->DNS_LABEL:[Ljava/lang/String;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    const-string v4, "dns"

    invoke-static {p0, v4, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u203a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1605
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vTouch:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/x4d/magisk/MainActivity;->TOUCH:[Ljava/lang/String;

    const-string v3, "touch"

    invoke-static {p0, v3, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u203a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1606
    return-void

    .line 1595
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " Hz"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 1602
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " FPS"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1
.end method

.method public refreshWatchToggles()V
    .locals 8

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 1888
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tRam:Lcom/x4d/magisk/Toggle;

    const-string v3, "ram"

    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1889
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tBatt:Lcom/x4d/magisk/Toggle;

    const-string v3, "batt"

    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1890
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tPerf:Lcom/x4d/magisk/Toggle;

    const-string v3, "perf"

    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1891
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tBoot:Lcom/x4d/magisk/Toggle;

    const-string v3, "boot"

    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1892
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tOvl:Lcom/x4d/magisk/Toggle;

    const-string v3, "ovl"

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1893
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlTarget:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/x4d/magisk/MainActivity;->OVL_TARGET:[Ljava/lang/String;

    const-string v6, "ovlTarget"

    invoke-static {p0, v6, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    aget-object v5, v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  \u203a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1895
    const-string v0, "ovlPkgs"

    const-string v3, ""

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v3, v4

    move v0, v4

    :goto_0
    if-ge v3, v6, :cond_1

    aget-object v7, v5, v3

    .line 1896
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_0

    .line 1897
    add-int/lit8 v0, v0, 0x1

    .line 1895
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1900
    :cond_1
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vOvlApps:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_2

    const-string v0, "None"

    :goto_1
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "  \u203a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1901
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vMod:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/x4d/magisk/ModuleInstaller;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  \u203a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1902
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vRamWatch:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/x4d/magisk/MainActivity;->RAM_WATCH:[Ljava/lang/String;

    const-string v7, "ramWatch"

    const-string v0, "ramAlways"

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    :goto_2
    invoke-static {p0, v7, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget-object v0, v6, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "  \u203a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1903
    const-string v0, "keepMin"

    const/16 v3, 0xf

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 1904
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vKeep:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_4

    const-string v0, "Off"

    :goto_3
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "  \u203a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1905
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tSaver:Lcom/x4d/magisk/Toggle;

    const-string v3, "saver"

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1906
    const-string v0, "saverLvl"

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 1907
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->vSaverLvl:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_5

    const-string v0, "System default"

    :goto_4
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "  \u203a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1908
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->tAdaptive:Lcom/x4d/magisk/Toggle;

    const-string v3, "adaptive"

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3, v4}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 1909
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlMode:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/x4d/magisk/MainActivity;->OVL_MODE:[Ljava/lang/String;

    const-string v6, "ovlMode"

    invoke-static {p0, v6, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget-object v1, v5, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  \u203a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1910
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->vOvlPos:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/x4d/magisk/MainActivity;->OVL_POS:[Ljava/lang/String;

    const/4 v5, 0x3

    const-string v6, "ovlPos"

    invoke-static {p0, v6, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  \u203a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1911
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->vRamMode:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ramMode"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_6

    const-string v0, "Strong"

    :goto_5
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u203a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1912
    return-void

    .line 1900
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " selected"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3
    move v0, v2

    .line 1902
    goto/16 :goto_2

    .line 1904
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Last "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " min"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3

    .line 1907
    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "%"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    .line 1911
    :cond_6
    const-string v0, "Standard"

    goto :goto_5
.end method

.method public runCleanRam()V
    .locals 3

    .prologue
    .line 753
    const-string v0, "Cleaning RAM\u2026"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->startClean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 754
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 755
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$22;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$22;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 762
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 764
    :cond_0
    return-void
.end method

.method public runDeepClean()V
    .locals 3

    .prologue
    .line 767
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    if-eqz v0, :cond_0

    .line 768
    const-string v0, "Already cleaning\u2026"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 780
    :goto_0
    return-void

    .line 769
    :cond_0
    const-string v0, "deepOk"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 770
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "Deep clean"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cleans background apps and caches, and removes old temp files, thumbnails, trash and empty folders from your storage. Your photos, videos and documents are never touched."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Deep clean"

    new-instance v2, Lcom/x4d/magisk/MainActivity$23;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$23;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    const/4 v0, 0x0

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 776
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 778
    :cond_1
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->doDeepClean()V

    goto :goto_0
.end method

.method public runJunkClean()V
    .locals 3

    .prologue
    .line 807
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->cleaning:Z

    if-eqz v0, :cond_0

    .line 808
    const-string v0, "Already cleaning\u2026"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 852
    :goto_0
    return-void

    .line 811
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 812
    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->hasStorage(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 813
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 814
    const-string v1, "Granting storage access\u2026"

    invoke-direct {p0, v1}, Lcom/x4d/magisk/MainActivity;->startClean(Ljava/lang/String;)Z

    .line 815
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$25;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$25;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 831
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 834
    :cond_1
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->askAllFiles()V

    goto :goto_0

    .line 838
    :cond_2
    const-string v0, "Scanning storage\u2026"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->startClean(Ljava/lang/String;)Z

    .line 839
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/MainActivity$26;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$26;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 851
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0
.end method

.method public runSigner()V
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 1047
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    if-eqz v0, :cond_0

    .line 1071
    :goto_0
    return-void

    .line 1050
    :cond_0
    const-string v0, "signerOk"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1051
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "Shizuku Signer"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "This gives each app you switch on the system permissions it asks for, for good. They keep working with Shizuku off and after a restart. Only sign apps you trust. Switch an app off to take them back."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Continue"

    new-instance v2, Lcom/x4d/magisk/MainActivity$36;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/MainActivity$36;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    const/4 v0, 0x0

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 1057
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 1060
    :cond_1
    new-instance v0, Lcom/x4d/magisk/SignerScreen;

    new-instance v1, Lcom/x4d/magisk/MainActivity$37;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$37;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/x4d/magisk/SignerScreen;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 1069
    iput-object v0, p0, Lcom/x4d/magisk/MainActivity;->signerScreen:Lcom/x4d/magisk/SignerScreen;

    .line 1070
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method public saverApply(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 964
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 965
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$33;

    invoke-direct {v2, p0, v0, p1}, Lcom/x4d/magisk/MainActivity$33;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 976
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 977
    return-void
.end method

.method public saverToggled(Z)V
    .locals 2

    .prologue
    .line 980
    const-string v0, "saver"

    invoke-static {p0, v0, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 981
    const-string v0, "saverTouched"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 982
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/Saver;->gamingBlocksSaver(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 983
    const-string v0, "Battery saver will turn on when the game ends."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 987
    :goto_0
    return-void

    .line 985
    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "Battery saver on."

    :goto_1
    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->saverApply(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "Battery saver off."

    goto :goto_1
.end method

.method public say(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 351
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 353
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->msg:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 354
    return-void
.end method

.method public scanGames()V
    .locals 3

    .prologue
    .line 1464
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->showAll:Z

    .line 1465
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$53;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$53;-><init>(Lcom/x4d/magisk/MainActivity;Z)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1481
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1482
    return-void
.end method

.method public setup()V
    .locals 3

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 1212
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->standalone(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 1213
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->battery(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1214
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->askBattery()V

    .line 1215
    const-string v0, "Choose Allow so Android never restricts the watchdog."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1269
    :goto_0
    return-void

    .line 1218
    :cond_0
    const-string v0, "Already set up. The watchdog keeps working with Shizuku off."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0

    .line 1222
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    .line 1223
    if-ne v0, v1, :cond_2

    .line 1224
    iput-boolean v2, p0, Lcom/x4d/magisk/MainActivity;->settingUp:Z

    .line 1225
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    const-string v1, "Setting up\u2026"

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/MainActivity;->setLabel(Lcom/x4d/magisk/GlassLayout;Ljava/lang/String;)V

    .line 1226
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->setupBtn:Lcom/x4d/magisk/GlassLayout;

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->setBusy(Z)V

    .line 1227
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/MainActivity$46;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/MainActivity$46;-><init>(Lcom/x4d/magisk/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1252
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 1255
    :cond_2
    if-ne v0, v2, :cond_3

    .line 1256
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->requestPermission()V

    .line 1257
    const-string v0, "Allow X4D Magisk in the Shizuku popup."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0

    .line 1258
    :cond_3
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1259
    const-string v0, "Shizuku isn\'t running. Opening Usage access so games can still be detected."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1261
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1262
    :catch_0
    move-exception v0

    goto :goto_0

    .line 1264
    :cond_4
    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->openShizuku(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1265
    const-string v0, "Start Shizuku, come back and tap again."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0

    .line 1267
    :cond_5
    const-string v0, "Install and start Shizuku, then tap again."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public showAppDialog(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/Games$App;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 1104
    .line 1105
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1106
    const-string v1, "ovlPkgs"

    const-string v3, ""

    invoke-static {p0, v1, v3}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v0

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v5, v3, v1

    .line 1107
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 1108
    invoke-virtual {v2, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1106
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1111
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v3, v1, [Ljava/lang/String;

    .line 1112
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Z

    move v1, v0

    .line 1115
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 1116
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/Games$App;

    iget-object v0, v0, Lcom/x4d/magisk/Games$App;->label:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/Games$App;

    iget-object v0, v0, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    .line 1117
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/Games$App;

    iget-object v0, v0, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    aput-boolean v0, v4, v1

    .line 1118
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    .line 1148
    goto :goto_1

    .line 1120
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "Apps to track"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/MainActivity$41;

    invoke-direct {v1, p0, p1, v2}, Lcom/x4d/magisk/MainActivity$41;-><init>(Lcom/x4d/magisk/MainActivity;Ljava/util/List;Ljava/util/LinkedHashSet;)V

    invoke-virtual {v0, v3, v4, v1}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Done"

    new-instance v3, Lcom/x4d/magisk/MainActivity$40;

    invoke-direct {v3, p0, v2}, Lcom/x4d/magisk/MainActivity$40;-><init>(Lcom/x4d/magisk/MainActivity;Ljava/util/LinkedHashSet;)V

    .line 1130
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    const/4 v0, 0x0

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 1145
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1146
    return-void
.end method

.method public showTab(I)V
    .locals 9

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v8, 0x0

    .line 371
    iget v0, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    if-eq p1, v0, :cond_3

    .line 372
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    iget v3, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    aget-object v4, v0, v3

    .line 373
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->page:[Landroid/view/View;

    aget-object v5, v0, p1

    .line 374
    iget v0, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    if-le p1, v0, :cond_4

    move v0, v1

    .line 375
    :goto_0
    iput p1, p0, Lcom/x4d/magisk/MainActivity;->cur:I

    .line 376
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity;->nav:Lcom/x4d/magisk/NavBar;

    invoke-virtual {v3, p1, v2}, Lcom/x4d/magisk/NavBar;->select(IZ)V

    .line 377
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 378
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 379
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    if-eqz v0, :cond_5

    const/high16 v3, -0x3df00000    # -36.0f

    :goto_1
    invoke-direct {p0, v3}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v6, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v6, 0xb4

    invoke-virtual {v3, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v6, Lcom/x4d/magisk/MainActivity$6;

    invoke-direct {v6, p0, v4}, Lcom/x4d/magisk/MainActivity$6;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/view/View;)V

    invoke-virtual {v3, v6}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 386
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 387
    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 388
    invoke-virtual {v5, v8}, Landroid/view/View;->setAlpha(F)V

    .line 389
    if-eqz v0, :cond_6

    const/high16 v0, 0x42600000    # 56.0f

    :goto_2
    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 390
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x230

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v2, Lcom/x4d/magisk/UI;->SPRING:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 391
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity;->cols:[Landroid/widget/LinearLayout;

    aget-object v0, v0, p1

    invoke-direct {p0, v0}, Lcom/x4d/magisk/MainActivity;->enter(Landroid/widget/LinearLayout;)V

    .line 392
    if-ne p1, v1, :cond_0

    .line 393
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->scanGames()V

    .line 395
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 396
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refreshConfig()V

    .line 398
    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 399
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 401
    :cond_2
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refresh()V

    .line 403
    :cond_3
    return-void

    :cond_4
    move v0, v2

    .line 374
    goto/16 :goto_0

    .line 379
    :cond_5
    const/high16 v3, 0x42100000    # 36.0f

    goto :goto_1

    .line 389
    :cond_6
    const/high16 v0, -0x3da00000    # -56.0f

    goto :goto_2
.end method

.method public startOverlay()V
    .locals 3

    .prologue
    .line 703
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 704
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 705
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 706
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/MainActivity$20;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$20;-><init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 711
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 712
    const-string v0, "Stats overlay on. Once granted, it also works with Shizuku off."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 718
    :goto_0
    return-void

    .line 713
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/LocalShell;->dumpGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 714
    const-string v0, "Stats overlay on. Reading FPS on its own, no Shizuku needed."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0

    .line 716
    :cond_1
    const-string v0, "Overlay on. Display rate works now. Run Review permissions once with Shizuku to read app FPS without it."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public toggleBoost()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 626
    const-string v0, "manual"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    .line 627
    :goto_0
    const-string v3, "manual"

    invoke-static {p0, v3, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 628
    if-eqz v0, :cond_0

    const-string v3, "master"

    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    .line 629
    const-string v2, "master"

    .line 630
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->askNotifications()V

    .line 632
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 633
    if-eqz v0, :cond_2

    const-string v0, "Manual boost on until you switch it off."

    :goto_1
    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 634
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refresh()V

    .line 635
    return-void

    :cond_1
    move v0, v2

    .line 626
    goto :goto_0

    .line 633
    :cond_2
    const-string v0, "Manual boost off."

    goto :goto_1
.end method

.method public toggleMaster()V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 602
    const-string v0, "master"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 603
    :goto_0
    const-string v2, "master"

    invoke-static {p0, v2, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 604
    if-eqz v0, :cond_2

    .line 605
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->askNotifications()V

    .line 606
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 607
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity;->askBattery()V

    .line 608
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 609
    const-string v0, "Auto-detect needs Usage access or Shizuku. Tap Review permissions."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 622
    :goto_1
    invoke-virtual {p0}, Lcom/x4d/magisk/MainActivity;->refresh()V

    .line 623
    return-void

    :cond_0
    move v0, v1

    .line 602
    goto :goto_0

    .line 611
    :cond_1
    const-string v0, "Watchdog on. Open a selected game and it boosts automatically."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_1

    .line 614
    .line 615
    :cond_2
    const-string v0, "ovl"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/XiaomiPerf;->keep(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 616
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 620
    :goto_2
    const-string v0, "Watchdog off. Everything was restored."

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_1

    .line 618
    :cond_3
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->stop(Landroid/content/Context;)V

    goto :goto_2
.end method

.method public updateGamesSub()V
    .locals 4

    .prologue
    .line 1450
    const/4 v0, 0x0

    .line 1451
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    .line 1454
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1460
    iget-object v2, p0, Lcom/x4d/magisk/MainActivity;->gamesSub:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity;->showAll:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " apps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity;->picked:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selected"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1461
    return-void

    .line 1457
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/Games$App;

    iget-boolean v0, v0, Lcom/x4d/magisk/Games$App;->game:Z

    if-eqz v0, :cond_1

    add-int/lit8 v0, v1, 0x1

    :goto_2
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_2

    .line 1460
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " games detected"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
