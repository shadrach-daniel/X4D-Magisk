.class public final Lcom/x4d/magisk/ConnCard;
.super Ljava/lang/Object;
.source "ConnCard.java"


# static fields
.field private static final AMBER:I = -0x37a9

.field private static final DIM:I = -0x66000001

.field private static final GREEN:I = -0xad0030

.field private static final SHIZUKU_PKG:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field private static final START:Ljava/lang/String; = "p=$(pm path moe.shizuku.privileged.api | head -n1 | cut -d: -f2); [ -n \"$p\" ] || exit 0; f=$(ls ${p%/*}/lib/*/libshizuku.so 2>/dev/null | head -n1); if [ -n \"$f\" ]; then $f; else sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh; fi"

.field private static final STOP:Ljava/lang/String; = "p=$(pidof shizuku_server); [ -n \"$p\" ] && kill $p"


# instance fields
.field private final act:Landroid/app/Activity;

.field private volatile adbBusy:Z

.field private adbText:Landroid/widget/TextView;

.field private adbToggle:Lcom/x4d/magisk/Toggle;

.field private attached:Z

.field private volatile shzBusy:Z

.field private shzText:Landroid/widget/TextView;

.field private shzToggle:Lcom/x4d/magisk/Toggle;

.field private final ui:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/ConnCard;->ui:Landroid/os/Handler;

    .line 37
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    .line 38
    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/ConnCard;Z)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ConnCard;->switchShizuku(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/x4d/magisk/ConnCard;Z)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ConnCard;->switchLadb(Z)V

    return-void
.end method

.method static synthetic access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$1100(Ljava/lang/String;Z)V
    .locals 0

    .prologue
    .line 18
    invoke-static {p0, p1}, Lcom/x4d/magisk/ConnCard;->setFlag(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/x4d/magisk/ConnCard;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->startShizuku()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1300(Lcom/x4d/magisk/ConnCard;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->stopShizuku()V

    return-void
.end method

.method static synthetic access$1402(Lcom/x4d/magisk/ConnCard;Z)Z
    .locals 0

    .prologue
    .line 18
    iput-boolean p1, p0, Lcom/x4d/magisk/ConnCard;->shzBusy:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/x4d/magisk/ConnCard;)Z
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->paired()Z

    move-result v0

    return v0
.end method

.method static synthetic access$200()I
    .locals 1

    .prologue
    .line 18
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v0

    return v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/ConnCard;)Z
    .locals 1

    .prologue
    .line 18
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->attached:Z

    return v0
.end method

.method static synthetic access$302(Lcom/x4d/magisk/ConnCard;Z)Z
    .locals 0

    .prologue
    .line 18
    iput-boolean p1, p0, Lcom/x4d/magisk/ConnCard;->attached:Z

    return p1
.end method

.method static synthetic access$400(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->show()V

    return-void
.end method

.method static synthetic access$500(Lcom/x4d/magisk/ConnCard;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->findExistingLink()V

    return-void
.end method

.method static synthetic access$700()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 18
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->localLinkWorks()Z

    move-result v0

    return v0
.end method

.method static synthetic access$802(Lcom/x4d/magisk/ConnCard;Z)Z
    .locals 0

    .prologue
    .line 18
    iput-boolean p1, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    return p1
.end method

.method static synthetic access$900(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ConnCard;->done(Ljava/lang/String;)V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .prologue
    .line 86
    :try_start_0
    new-instance v0, Lcom/x4d/magisk/ConnCard;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/ConnCard;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, p1}, Lcom/x4d/magisk/ConnCard;->build(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :goto_0
    return-void

    .line 87
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static allowLadb()V
    .locals 2

    .prologue
    .line 66
    const-string v0, "off"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->setFlag(Ljava/lang/String;Z)V

    .line 67
    return-void
.end method

.method private build(Landroid/widget/LinearLayout;)V
    .locals 8

    .prologue
    const/4 v4, 0x1

    const/high16 v3, 0x41900000    # 18.0f

    const v7, -0xad0030

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v5, 0x0

    .line 122
    new-instance v0, Lcom/x4d/magisk/GlassLayout;

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {v0, v1, v2, v7}, Lcom/x4d/magisk/GlassLayout;-><init>(Landroid/content/Context;FI)V

    .line 123
    invoke-virtual {v0, v4}, Lcom/x4d/magisk/GlassLayout;->setCalm(Z)V

    .line 124
    invoke-virtual {v0, v4}, Lcom/x4d/magisk/GlassLayout;->setOrientation(I)V

    .line 125
    invoke-direct {p0, v3}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v1

    invoke-direct {p0, v6}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v3

    invoke-direct {p0, v6}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/x4d/magisk/GlassLayout;->setPadding(IIII)V

    .line 126
    new-instance v1, Lcom/x4d/magisk/Toggle;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-direct {v1, v2, v7}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    .line 127
    new-instance v1, Lcom/x4d/magisk/Toggle;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-direct {v1, v2, v7}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    .line 128
    const-string v1, "Shizuku"

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/x4d/magisk/ConnCard;->row(Landroid/widget/LinearLayout;Ljava/lang/String;Lcom/x4d/magisk/Toggle;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    .line 129
    const-string v1, "LADB"

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    const/16 v3, 0xe

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ConnCard;->row(Landroid/widget/LinearLayout;Ljava/lang/String;Lcom/x4d/magisk/Toggle;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    .line 130
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    new-instance v2, Lcom/x4d/magisk/ConnCard$1;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/ConnCard$1;-><init>(Lcom/x4d/magisk/ConnCard;)V

    invoke-virtual {v1, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 136
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    new-instance v2, Lcom/x4d/magisk/ConnCard$2;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/ConnCard$2;-><init>(Lcom/x4d/magisk/ConnCard;)V

    invoke-virtual {v1, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 142
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    new-instance v2, Lcom/x4d/magisk/ConnCard$3;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/ConnCard$3;-><init>(Lcom/x4d/magisk/ConnCard;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    new-instance v1, Lcom/x4d/magisk/ConnCard$4;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ConnCard$4;-><init>(Lcom/x4d/magisk/ConnCard;)V

    .line 156
    new-instance v2, Lcom/x4d/magisk/ConnCard$5;

    invoke-direct {v2, p0, v1}, Lcom/x4d/magisk/ConnCard$5;-><init>(Lcom/x4d/magisk/ConnCard;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/GlassLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 171
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 172
    invoke-direct {p0, v6}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v2

    invoke-virtual {v1, v5, v5, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 173
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    return-void
.end method

.method public static devCardAction(I)V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x5

    .line 76
    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    if-ne p0, v4, :cond_1

    .line 77
    :cond_0
    const-string v3, "off"

    if-ne p0, v4, :cond_2

    move v0, v1

    :goto_0
    invoke-static {v3, v0}, Lcom/x4d/magisk/ConnCard;->setFlag(Ljava/lang/String;Z)V

    .line 78
    const-string v0, "shizukuOff"

    if-ne p0, v4, :cond_3

    :goto_1
    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->setFlag(Ljava/lang/String;Z)V

    .line 80
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 77
    goto :goto_0

    :cond_3
    move v1, v2

    .line 78
    goto :goto_1
.end method

.method private done(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 244
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/ConnCard$7;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/ConnCard$7;-><init>(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 251
    return-void
.end method

.method private dp(F)I
    .locals 1

    .prologue
    .line 92
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private findExistingLink()V
    .locals 2

    .prologue
    .line 200
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    if-eqz v0, :cond_1

    .line 214
    :cond_0
    :goto_0
    return-void

    .line 201
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    .line 202
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    const-string v1, "Checking..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    new-instance v0, Lcom/x4d/magisk/ConnCard$6;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/ConnCard$6;-><init>(Lcom/x4d/magisk/ConnCard;)V

    .line 213
    invoke-virtual {v0}, Lcom/x4d/magisk/ConnCard$6;->start()V

    goto :goto_0
.end method

.method private static flag(Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 48
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->flags()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 49
    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static flags()Landroid/content/SharedPreferences;
    .locals 3

    .prologue
    .line 43
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v0

    .line 44
    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const-string v1, "ladb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_0
.end method

.method private installed()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 187
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "moe.shizuku.privileged.api"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/x4d/magisk/X4dBridge;->realShizuku(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    const/4 v0, 0x1

    .line 190
    :goto_0
    return v0

    .line 189
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private label(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 2

    .prologue
    .line 96
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 99
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    return-object v0
.end method

.method public static ladbOff()Z
    .locals 1

    .prologue
    .line 58
    const-string v0, "off"

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->flag(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static localLinkWorks()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v5, 0x8

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 218
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "connect"

    aput-object v1, v0, v2

    const-string v1, "localhost:5555"

    aput-object v1, v0, v3

    invoke-static {v5, v0}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    .line 219
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "-s"

    aput-object v1, v0, v2

    const-string v1, "localhost:5555"

    aput-object v1, v0, v3

    const-string v1, "shell"

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v2, "id"

    aput-object v2, v0, v1

    invoke-static {v5, v0}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "uid=2000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static markPaired()V
    .locals 2

    .prologue
    .line 71
    const-string v0, "paired"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->setFlag(Ljava/lang/String;Z)V

    .line 72
    return-void
.end method

.method private paired()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 195
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    const-string v1, "ladb"

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "paired"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private row(Landroid/widget/LinearLayout;Ljava/lang/String;Lcom/x4d/magisk/Toggle;I)Landroid/widget/TextView;
    .locals 8

    .prologue
    const/4 v7, -0x1

    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 106
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, p2, v2, v7}, Lcom/x4d/magisk/ConnCard;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 109
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 110
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    const-string v2, "Checking..."

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x66000001

    invoke-direct {p0, v2, v3, v4}, Lcom/x4d/magisk/ConnCard;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 112
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    int-to-float v3, p4

    invoke-direct {p0, v3}, Lcom/x4d/magisk/ConnCard;->dp(F)I

    move-result v3

    invoke-virtual {v1, v5, v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 117
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    return-object v2
.end method

.method private static setFlag(Ljava/lang/String;Z)V
    .locals 1

    .prologue
    .line 53
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->flags()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 54
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 55
    :cond_0
    return-void
.end method

.method public static shizukuOff()Z
    .locals 1

    .prologue
    .line 62
    const-string v0, "shizukuOff"

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->flag(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static shizukuState()I
    .locals 1

    .prologue
    .line 179
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x2

    .line 182
    :goto_0
    return v0

    .line 179
    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 180
    :catch_0
    move-exception v0

    .line 182
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private show()V
    .locals 6

    .prologue
    .line 229
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->shzBusy:Z

    if-nez v0, :cond_0

    .line 230
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v0

    .line 231
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Running"

    const v4, -0xad0030

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    .line 235
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    if-nez v0, :cond_1

    .line 236
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Off"

    const v4, -0x66000001

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    .line 241
    :cond_1
    :goto_1
    return-void

    .line 232
    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Running, not allowed. Tap here to allow."

    const/16 v4, -0x37a9

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    goto :goto_0

    .line 233
    :cond_3
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->shzToggle:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->installed()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v3, "Stopped"

    :goto_2
    const v4, -0x66000001

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    goto :goto_0

    :cond_4
    const-string v3, "Stopped"

    goto :goto_2

    .line 237
    :cond_5
    invoke-direct {p0}, Lcom/x4d/magisk/ConnCard;->paired()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Not paired. Switch on to set up."

    const/16 v4, -0x37a9

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    goto :goto_1

    .line 238
    :cond_6
    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Connected"

    const v4, -0xad0030

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    goto :goto_1

    .line 239
    :cond_7
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/x4d/magisk/ConnCard;->adbToggle:Lcom/x4d/magisk/Toggle;

    const-string v3, "Not connected. Check Wi-Fi."

    const/16 v4, -0x37a9

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/ConnCard;->state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V

    goto :goto_1
.end method

.method private startShizuku()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 279
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    const-string v0, "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"

    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    .line 289
    :goto_0
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x10

    if-ge v0, v1, :cond_4

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v1

    if-nez v1, :cond_4

    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 281
    :cond_0
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 282
    :cond_1
    const-string v0, "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"

    invoke-static {v0}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 284
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-static {v0, v1}, Lcom/x4d/magisk/X4dBridge;->realLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 285
    if-nez v0, :cond_3

    const-string v0, "Switch LADB on first, then use this switch."

    .line 290
    :goto_2
    return-object v0

    .line 286
    :cond_3
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 287
    const-string v0, "Tap Start in Shizuku. Or switch LADB on first, then use this switch."

    goto :goto_2

    .line 290
    :cond_4
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v0

    if-lez v0, :cond_5

    const-string v0, "Shizuku is running."

    goto :goto_2

    :cond_5
    const-string v0, "Start was sent. Open Shizuku if it stays stopped."

    goto :goto_2
.end method

.method private state(Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Ljava/lang/String;IZ)V
    .locals 1

    .prologue
    .line 223
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    invoke-virtual {p2}, Lcom/x4d/magisk/Toggle;->isOn()Z

    move-result v0

    if-eq v0, p5, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p2, p5, v0}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 226
    :cond_0
    return-void
.end method

.method private stopShizuku()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 294
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "p=$(pidof shizuku_server); [ -n \"$p\" ] && kill $p"

    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    .line 297
    :cond_0
    :goto_0
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_3

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v1

    if-lez v1, :cond_3

    const-wide/16 v2, 0x12c

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 295
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "p=$(pidof shizuku_server); [ -n \"$p\" ] && kill $p"

    invoke-static {v0}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 296
    :cond_2
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "p=$(pidof shizuku_server); [ -n \"$p\" ] && kill $p"

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 298
    :cond_3
    return-void
.end method

.method private switchLadb(Z)V
    .locals 2

    .prologue
    .line 301
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    if-eqz v0, :cond_0

    .line 334
    :goto_0
    return-void

    .line 302
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->adbBusy:Z

    .line 303
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->adbText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string v0, "Connecting..."

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    new-instance v0, Lcom/x4d/magisk/ConnCard$9;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/ConnCard$9;-><init>(Lcom/x4d/magisk/ConnCard;Z)V

    .line 333
    invoke-virtual {v0}, Lcom/x4d/magisk/ConnCard$9;->start()V

    goto :goto_0

    .line 303
    :cond_1
    const-string v0, "Disconnecting..."

    goto :goto_1
.end method

.method private switchShizuku(Z)V
    .locals 2

    .prologue
    .line 254
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->shzBusy:Z

    if-eqz v0, :cond_0

    .line 276
    :goto_0
    return-void

    .line 255
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/ConnCard;->shzBusy:Z

    .line 256
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard;->shzText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string v0, "Starting..."

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    new-instance v0, Lcom/x4d/magisk/ConnCard$8;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/ConnCard$8;-><init>(Lcom/x4d/magisk/ConnCard;Z)V

    .line 275
    invoke-virtual {v0}, Lcom/x4d/magisk/ConnCard$8;->start()V

    goto :goto_0

    .line 256
    :cond_1
    const-string v0, "Stopping..."

    goto :goto_1
.end method
