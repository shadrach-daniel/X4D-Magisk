.class public final Lcom/x4d/magisk/Games;
.super Ljava/lang/Object;
.source "Games.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/Games$App;
    }
.end annotation


# static fields
.field private static final KNOWN:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 14
    const/16 v0, 0x34

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.tencent.ig"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.tencent.tmgp."

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.tencent.lolm"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.tencent.iglite"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "com.tencent.KiHan"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "com.activision."

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "com.miHoYo."

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "com.HoYoverse."

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.hoyoverse."

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "com.supercell."

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "com.mobile.legends"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "com.moonton."

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "com.dts.freefire"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "com.garena."

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "com.pubg."

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "com.levelinfinite."

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "com.ea.game"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "com.gameloft."

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "com.netease."

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "com.riotgames."

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "com.epicgames."

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "com.roblox."

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "com.mojang."

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "com.king."

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "com.innersloth."

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "com.kiloo."

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "com.nianticlabs."

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "com.proximabeta."

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "com.krafton."

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "com.hypergryph."

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "com.kurogame."

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "com.sunborn."

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "com.firsttouchgames."

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "com.rovio."

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "com.ubisoft."

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "com.bandainamcoent."

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const-string v2, "com.square_enix."

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "com.sega."

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "com.nexon."

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const-string v2, "com.com2us."

    aput-object v2, v0, v1

    const/16 v1, 0x28

    const-string v2, "com.lilithgames."

    aput-object v2, v0, v1

    const/16 v1, 0x29

    const-string v2, "com.yostar."

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    const-string v2, "com.playrix."

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    const-string v2, "com.miniclip."

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    const-string v2, "com.zynga."

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    const-string v2, "com.outfit7."

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    const-string v2, "com.imangi."

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    const-string v2, "com.halfbrick."

    aput-object v2, v0, v1

    const/16 v1, 0x30

    const-string v2, "com.devsisters."

    aput-object v2, v0, v1

    const/16 v1, 0x31

    const-string v2, "com.wb.goog."

    aput-object v2, v0, v1

    const/16 v1, 0x32

    const-string v2, "com.fungames."

    aput-object v2, v0, v1

    const/16 v1, 0x33

    const-string v2, "com.igg."

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Games;->KNOWN:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static looksLikeGame(Landroid/content/pm/ApplicationInfo;)Z
    .locals 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 26
    iget v2, p0, Landroid/content/pm/ApplicationInfo;->category:I

    if-eqz v2, :cond_0

    iget v2, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v3, 0x2000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 34
    :cond_0
    :goto_0
    return v0

    .line 29
    :cond_1
    sget-object v3, Lcom/x4d/magisk/Games;->KNOWN:[Ljava/lang/String;

    array-length v4, v3

    move v2, v1

    :goto_1
    if-ge v2, v4, :cond_2

    aget-object v5, v3, v2

    .line 30
    iget-object v6, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 29
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    .line 34
    goto :goto_0
.end method

.method public static scan(Landroid/content/Context;Z)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z)",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/Games$App;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 39
    invoke-static {p0}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v6

    .line 40
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-virtual {v5, v3}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 42
    iget-object v9, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v5, v9}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 44
    iget v1, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_3

    move v1, v2

    .line 45
    :goto_1
    iget v4, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_4

    move v4, v2

    .line 46
    :goto_2
    if-eqz v1, :cond_1

    if-eqz v4, :cond_0

    .line 47
    :cond_1
    invoke-static {v0}, Lcom/x4d/magisk/Games;->looksLikeGame(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    .line 48
    if-nez v1, :cond_2

    if-eqz p1, :cond_0

    .line 49
    :cond_2
    new-instance v4, Lcom/x4d/magisk/Games$App;

    invoke-direct {v4}, Lcom/x4d/magisk/Games$App;-><init>()V

    .line 50
    iput-object v9, v4, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    .line 51
    iput-boolean v1, v4, Lcom/x4d/magisk/Games$App;->game:Z

    .line 52
    invoke-virtual {v5, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/x4d/magisk/Games$App;->label:Ljava/lang/String;

    .line 53
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    move v1, v3

    .line 44
    goto :goto_1

    :cond_4
    move v4, v3

    .line 45
    goto :goto_2

    .line 58
    :cond_5
    new-instance v0, Lcom/x4d/magisk/Games$1;

    invoke-direct {v0, v6}, Lcom/x4d/magisk/Games$1;-><init>(Ljava/util/Set;)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 71
    return-object v7
.end method
