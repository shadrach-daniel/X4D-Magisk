.class public final Lcom/x4d/magisk/Adaptive;
.super Ljava/lang/Object;
.source "Adaptive.java"


# static fields
.field private static final CAT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final HEAVY:[Ljava/lang/String;

.field private static final KNOWN:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static backoff:I

.field private static fgPkg:Ljava/lang/String;

.field private static fgSince:J

.field private static lastSweep:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v0, 0x0

    .line 18
    const/16 v1, 0x19

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "com.zhiliaoapp.musically"

    aput-object v2, v1, v0

    const-string v2, "com.ss.android.ugc.trill"

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v3, "com.ss.android.ugc.aweme"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "com.zhiliaoapp.musically.go"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "com.instagram.android"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "com.instagram.barcelona"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "com.facebook.katana"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "com.facebook.lite"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "com.google.android.youtube"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "com.twitter.android"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "com.snapchat.android"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "com.reddit.frontpage"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "com.pinterest"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "tv.twitch.android.app"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "com.netflix.mediaclient"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "com.android.chrome"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "org.mozilla.firefox"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "com.brave.browser"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "com.microsoft.emmx"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "com.opera.browser"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "com.sec.android.app.sbrowser"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "com.mi.globalbrowser"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "com.kwai.video"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "com.lemon.lvoverseas"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "com.facebook.orca"

    aput-object v3, v1, v2

    sput-object v1, Lcom/x4d/magisk/Adaptive;->HEAVY:[Ljava/lang/String;

    .line 27
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/x4d/magisk/Adaptive;->KNOWN:Ljava/util/Set;

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/x4d/magisk/Adaptive;->CAT:Ljava/util/Map;

    .line 32
    sput v4, Lcom/x4d/magisk/Adaptive;->backoff:I

    .line 35
    :goto_0
    sget-object v1, Lcom/x4d/magisk/Adaptive;->HEAVY:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/x4d/magisk/Adaptive;->KNOWN:Ljava/util/Set;

    sget-object v2, Lcom/x4d/magisk/Adaptive;->HEAVY:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 36
    :cond_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static level(Landroid/content/Context;Ljava/lang/String;J)I
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 42
    sget-object v0, Lcom/x4d/magisk/Adaptive;->KNOWN:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 57
    :cond_0
    :goto_0
    return v2

    .line 43
    :cond_1
    sget-object v0, Lcom/x4d/magisk/Adaptive;->CAT:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 44
    if-nez v0, :cond_3

    .line 47
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->category:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 48
    if-eq v0, v2, :cond_2

    const/4 v3, 0x4

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    if-nez v0, :cond_5

    :cond_2
    move v0, v2

    .line 53
    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 54
    sget-object v3, Lcom/x4d/magisk/Adaptive;->CAT:Ljava/util/Map;

    invoke-interface {v3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_0

    .line 57
    const-wide/32 v2, 0x1d4c0

    cmp-long v0, p2, v2

    if-lez v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    move v2, v1

    goto :goto_0

    .line 50
    :catch_0
    move-exception v0

    move v0, v1

    .line 52
    goto :goto_1

    .line 51
    :catch_1
    move-exception v0

    move v0, v1

    goto :goto_1

    :cond_5
    move v0, v1

    goto :goto_1
.end method

.method public static tick(Landroid/content/Context;)Z
    .locals 14

    .prologue
    const/4 v5, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 66
    :try_start_0
    const-string v2, "ramAdaptive"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 101
    :cond_0
    :goto_0
    return v0

    .line 67
    :cond_1
    const-string v2, "ram"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    const-string v3, "ramWatch"

    const-string v2, "ramAlways"

    const/4 v4, 0x0

    invoke-static {p0, v2, v4}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v5

    :goto_1
    invoke-static {p0, v3, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 69
    if-ne v2, v1, :cond_0

    .line 70
    invoke-static {p0}, Lcom/x4d/magisk/Detect;->foreground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 71
    if-eqz v6, :cond_0

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 73
    sget-object v2, Lcom/x4d/magisk/Adaptive;->fgPkg:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 74
    sput-object v6, Lcom/x4d/magisk/Adaptive;->fgPkg:Ljava/lang/String;

    .line 75
    sput-wide v8, Lcom/x4d/magisk/Adaptive;->fgSince:J

    .line 77
    :cond_2
    sget-wide v2, Lcom/x4d/magisk/Adaptive;->fgSince:J

    sub-long v2, v8, v2

    invoke-static {p0, v6, v2, v3}, Lcom/x4d/magisk/Adaptive;->level(Landroid/content/Context;Ljava/lang/String;J)I

    move-result v7

    .line 78
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->ramFreePct(Landroid/content/Context;)I

    move-result v10

    .line 81
    const/16 v2, 0xc

    if-ge v10, v2, :cond_5

    const/16 v4, 0x64

    const-wide/16 v2, 0x61a8

    .line 85
    :goto_2
    sget v11, Lcom/x4d/magisk/Adaptive;->backoff:I

    int-to-long v12, v11

    mul-long/2addr v2, v12

    .line 86
    if-ge v10, v4, :cond_3

    sget-wide v12, Lcom/x4d/magisk/Adaptive;->lastSweep:J

    sub-long v12, v8, v12

    cmp-long v2, v12, v2

    if-lez v2, :cond_3

    .line 87
    sput-wide v8, Lcom/x4d/magisk/Adaptive;->lastSweep:J

    .line 88
    sget-wide v2, Lcom/x4d/magisk/Boost;->freedBytes:J

    .line 89
    invoke-static {p0, v6}, Lcom/x4d/magisk/Boost;->sweep(Landroid/content/Context;Ljava/lang/String;)V

    .line 90
    sget-wide v8, Lcom/x4d/magisk/Boost;->freedBytes:J

    sub-long/2addr v8, v2

    .line 91
    const-wide/32 v2, 0x1400000

    cmp-long v2, v8, v2

    if-gez v2, :cond_8

    .line 92
    const/4 v2, 0x4

    sget v3, Lcom/x4d/magisk/Adaptive;->backoff:I

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sput v2, Lcom/x4d/magisk/Adaptive;->backoff:I

    .line 96
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Adaptive clean \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-ne v7, v5, :cond_9

    const-string v2, "heavy app"

    :goto_4
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 free "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "% \u00b7 freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 97
    invoke-static {v8, v9}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    :cond_3
    move v0, v1

    .line 99
    goto/16 :goto_0

    :cond_4
    move v2, v1

    .line 68
    goto/16 :goto_1

    .line 82
    :cond_5
    if-ne v7, v5, :cond_6

    const/16 v4, 0x23

    const-wide/32 v2, 0xea60

    goto :goto_2

    .line 83
    :cond_6
    if-ne v7, v1, :cond_7

    const/16 v4, 0x1c

    const-wide/32 v2, 0x124f8

    goto :goto_2

    .line 84
    :cond_7
    const/16 v4, 0x14

    const-wide/32 v2, 0x15f90

    goto/16 :goto_2

    .line 94
    :cond_8
    const/4 v2, 0x1

    sput v2, Lcom/x4d/magisk/Adaptive;->backoff:I

    goto :goto_3

    .line 100
    :catch_0
    move-exception v1

    goto/16 :goto_0

    .line 96
    :cond_9
    if-ne v7, v1, :cond_a

    const-string v2, "long session"

    goto :goto_4

    :cond_a
    const-string v2, "app"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4
.end method
