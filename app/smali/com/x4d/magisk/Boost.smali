.class public final Lcom/x4d/magisk/Boost;
.super Ljava/lang/Object;
.source "Boost.java"


# static fields
.field public static final DNS_HOST:[Ljava/lang/String;

.field public static final DNS_LABEL:[Ljava/lang/String;

.field private static final HM:Ljava/text/SimpleDateFormat;

.field private static final KEEP:[Ljava/lang/String;

.field private static final LOG:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final THERMAL_LIMIT:[I

.field public static volatile activeLabel:Ljava/lang/String;

.field public static volatile activePkg:Ljava/lang/String;

.field public static volatile cooling:Z

.field public static volatile freedBytes:J

.field public static volatile stopped:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x3

    const/4 v3, 0x0

    .line 31
    const/4 v0, 0x0

    sput-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    .line 32
    const-string v0, ""

    sput-object v0, Lcom/x4d/magisk/Boost;->activeLabel:Ljava/lang/String;

    .line 33
    sput-boolean v3, Lcom/x4d/magisk/Boost;->cooling:Z

    .line 34
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/x4d/magisk/Boost;->freedBytes:J

    .line 35
    sput v3, Lcom/x4d/magisk/Boost;->stopped:I

    .line 36
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Open"

    aput-object v1, v0, v3

    const-string v1, "Open"

    aput-object v1, v0, v5

    const-string v1, "Open"

    aput-object v1, v0, v6

    const-string v1, "Open"

    aput-object v1, v0, v4

    const-string v1, "Open"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Open"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Open"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Boost;->DNS_LABEL:[Ljava/lang/String;

    .line 37
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v3

    const-string v1, ""

    aput-object v1, v0, v5

    const-string v1, ""

    aput-object v1, v0, v6

    const-string v1, "dns.google"

    aput-object v1, v0, v4

    const-string v1, "one.one.one.one"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "dns.quad9.net"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "dns.adguard-dns.com"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Boost;->DNS_HOST:[Ljava/lang/String;

    .line 38
    new-array v0, v4, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/x4d/magisk/Boost;->THERMAL_LIMIT:[I

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    .line 40
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/x4d/magisk/Boost;->HM:Ljava/text/SimpleDateFormat;

    .line 41
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "moe.shizuku.privileged.api"

    aput-object v1, v0, v3

    const-string v1, "com.discord"

    aput-object v1, v0, v5

    const-string v1, "com.whatsapp"

    aput-object v1, v0, v6

    const-string v1, "com.whatsapp.w4b"

    aput-object v1, v0, v4

    const-string v1, "org.telegram.messenger"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "org.thoughtcrime.securesms"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "com.google.android.apps.messaging"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "com.google.android.dialer"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.google.android.gm"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "com.samsung.android.messaging"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "com.samsung.android.incallui"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Boost;->KEEP:[Ljava/lang/String;

    return-void

    .line 38
    nop

    :array_0
    .array-data 4
        0x29
        0x2b
        0x2d
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method private static applyRefresh(Landroid/content/Context;I)V
    .locals 1

    invoke-static {p0}, Lcom/x4d/magisk/Auto;->capped(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lcom/x4d/magisk/Hz;->session(Landroid/content/Context;I)V

    invoke-static {p0, p1}, Lcom/x4d/magisk/GameHold;->apply(Landroid/content/Context;I)V

    return-void
.end method

.method private static avail(Landroid/content/Context;)J
    .locals 2

    .prologue
    .line 80
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 81
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 82
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 83
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    return-wide v0
.end method

.method public static declared-synchronized begin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 15

    .prologue
    .line 270
    const-class v5, Lcom/x4d/magisk/Boost;

    monitor-enter v5

    :try_start_0
    sget-object v2, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 271
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->end(Landroid/content/Context;)V

    .line 273
    :cond_0
    sput-object p1, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    .line 274
    sput-object p2, Lcom/x4d/magisk/Boost;->activeLabel:Ljava/lang/String;

    .line 275
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/x4d/magisk/Boost;->freedBytes:J

    .line 276
    const/4 v2, 0x0

    sput v2, Lcom/x4d/magisk/Boost;->stopped:I

    .line 277
    const/4 v2, 0x0

    sput-boolean v2, Lcom/x4d/magisk/Boost;->cooling:Z

    .line 278
    const-string v2, "sessions"

    const-string v3, "sessions"

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 279
    const-string v2, "thermal"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 280
    const-string v2, "perf"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    if-lt v6, v2, :cond_c

    const/4 v2, 0x1

    move v4, v2

    .line 281
    :goto_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_d

    const/4 v2, 0x1

    move v3, v2

    .line 282
    :goto_1
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 283
    if-nez v6, :cond_1

    .line 284
    const-string v2, "Daily mode \u00b7 no forced performance"

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 286
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Boost on \u00b7 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v3, :cond_e

    const-string v2, ""

    :goto_2
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    invoke-static/range {p0 .. p2}, Lcom/x4d/magisk/XiaomiPerf;->begin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    const-string v2, "refresh"

    const/4 v8, 0x0

    invoke-static {p0, v2, v8}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 288
    if-nez v2, :cond_2

    if-eqz v4, :cond_2

    .line 289
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxRefresh(Landroid/content/Context;)I

    move-result v2

    .line 291
    :cond_2
    if-lez v2, :cond_3

    .line 292
    invoke-static {p0, v2}, Lcom/x4d/magisk/Boost;->applyRefresh(Landroid/content/Context;I)V

    .line 294
    :cond_3
    if-eqz v4, :cond_4

    const-string v2, "1"

    const-string v8, "global"

    const-string v9, "low_power"

    invoke-static {p0, v8, v9}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 295
    const-string v2, "global"

    const-string v8, "low_power"

    const-string v9, "0"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 296
    const-string v2, "Battery saver switched off"

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 298
    :cond_4
    const-string v2, "dns"

    const/4 v8, 0x0

    invoke-static {p0, v2, v8}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 299
    const/4 v8, 0x1

    if-ne v2, v8, :cond_f

    .line 300
    const-string v2, "global"

    const-string v8, "private_dns_mode"

    const-string v9, "opportunistic"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 307
    :cond_5
    :goto_3
    const-string v2, "driver"

    const/4 v8, 0x0

    invoke-static {p0, v2, v8}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 308
    if-nez p3, :cond_6

    if-lez v2, :cond_6

    const-string v8, "[A-Za-z0-9._]+"

    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 309
    const-string v8, "global"

    const/4 v9, 0x1

    if-ne v2, v9, :cond_11

    const-string v2, "game_driver_opt_in_apps"

    :goto_4
    move-object/from16 v0, p1

    invoke-static {p0, v8, v2, v0}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 311
    :cond_6
    const-string v2, "touch"

    const/4 v8, 0x0

    invoke-static {p0, v2, v8}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 312
    const/4 v8, 0x1

    if-ne v2, v8, :cond_12

    .line 313
    const-string v2, "secure"

    const-string v8, "long_press_timeout"

    const-string v9, "300"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 314
    const-string v2, "secure"

    const-string v8, "multi_press_timeout"

    const-string v9, "220"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 319
    :cond_7
    :goto_5
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->protectedPkgs(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v8

    .line 320
    if-nez p3, :cond_8

    .line 321
    move-object/from16 v0, p1

    invoke-interface {v8, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 323
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 324
    if-eqz v3, :cond_1f

    .line 325
    const-string v2, "frameCtl"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    .line 326
    const-string v2, "fps"

    const/16 v10, 0x3c

    invoke-static {p0, v2, v10}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    .line 327
    if-nez p3, :cond_13

    const-string v2, "[A-Za-z0-9._]+"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    .line 328
    :goto_6
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "{\n"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 329
    if-eqz v2, :cond_a

    .line 330
    if-eqz v4, :cond_15

    const/4 v2, 0x1

    if-lt v6, v2, :cond_15

    .line 331
    const/16 v2, 0x21

    if-lt v7, v2, :cond_14

    if-eqz v3, :cond_14

    if-lez v10, :cond_14

    .line 332
    const-string v2, "cmd game set --mode performance --fps "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 336
    :goto_7
    const-string v2, "cmd game reset "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; cmd game mode standard "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    :cond_9
    :goto_8
    const-string v2, "am set-standby-bucket "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " active\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    :cond_a
    if-eqz v4, :cond_b

    const/4 v2, 0x2

    if-ne v6, v2, :cond_b

    .line 344
    const-string v2, "cmd power set-fixed-performance-mode-enabled true\n"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    const-string v2, "cmd power set-fixed-performance-mode-enabled false; "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    :cond_b
    const-string v2, "batt"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 348
    invoke-static {p0, v8}, Lcom/x4d/magisk/Boost;->targets(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 349
    const-string v7, "echo \"B:"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "=$(am get-standby-bucket "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")\"; am set-standby-bucket "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " restricted\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    .line 270
    :catchall_0
    move-exception v2

    monitor-exit v5

    throw v2

    .line 280
    :cond_c
    const/4 v2, 0x0

    move v4, v2

    goto/16 :goto_0

    .line 281
    :cond_d
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_1

    .line 286
    :cond_e
    :try_start_1
    const-string v2, " \u00b7 standalone"

    goto/16 :goto_2

    .line 301
    :cond_f
    const/4 v8, 0x2

    if-ne v2, v8, :cond_10

    .line 302
    const-string v2, "global"

    const-string v8, "private_dns_mode"

    const-string v9, "off"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_3

    .line 303
    :cond_10
    const/4 v8, 0x2

    if-le v2, v8, :cond_5

    sget-object v8, Lcom/x4d/magisk/Boost;->DNS_HOST:[Ljava/lang/String;

    array-length v8, v8

    if-ge v2, v8, :cond_5

    .line 304
    const-string v8, "global"

    const-string v9, "private_dns_specifier"

    sget-object v10, Lcom/x4d/magisk/Boost;->DNS_HOST:[Ljava/lang/String;

    aget-object v2, v10, v2

    invoke-static {p0, v8, v9, v2}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 305
    const-string v2, "global"

    const-string v8, "private_dns_mode"

    const-string v9, "hostname"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_3

    .line 309
    :cond_11
    const-string v2, "game_driver_opt_out_apps"

    goto/16 :goto_4

    .line 315
    :cond_12
    const/4 v8, 0x2

    if-ne v2, v8, :cond_7

    .line 316
    const-string v2, "secure"

    const-string v8, "long_press_timeout"

    const-string v9, "250"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 317
    const-string v2, "secure"

    const-string v8, "multi_press_timeout"

    const-string v9, "180"

    invoke-static {p0, v2, v8, v9}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_5

    .line 327
    :cond_13
    const/4 v2, 0x0

    goto/16 :goto_6

    .line 334
    :cond_14
    const-string v2, "cmd game mode performance "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    .line 337
    :cond_15
    const/16 v2, 0x21

    if-lt v7, v2, :cond_9

    if-eqz v3, :cond_9

    if-lez v10, :cond_9

    .line 338
    const-string v2, "cmd game set --mode standard --fps "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 339
    const-string v2, "cmd game reset "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 352
    :cond_16
    const-string v2, "} 2>/dev/null"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
    const/4 v2, 0x0

    .line 355
    :try_start_2
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "\n"

    invoke-virtual {v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v8, :cond_18

    aget-object v10, v7, v3

    .line 356
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 357
    const-string v11, "B:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_17

    const/16 v11, 0x3d

    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    const/4 v12, 0x3

    if-lt v11, v12, :cond_17

    .line 358
    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 359
    const-string v13, "[0-9]+"

    invoke-virtual {v12, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_17

    .line 360
    const-string v13, "am set-standby-bucket "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const/4 v14, 0x2

    invoke-virtual {v10, v14, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0x20

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "; "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    add-int/lit8 v2, v2, 0x1

    .line 355
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 365
    :cond_18
    if-lez v2, :cond_19

    .line 366
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Battery optimization \u00b7 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " apps limited"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 368
    :cond_19
    if-eqz v4, :cond_1a

    const/4 v2, 0x1

    if-lt v6, v2, :cond_1a

    .line 369
    const-string v2, "Performance game mode on"

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 371
    :cond_1a
    if-eqz v4, :cond_1b

    const/4 v2, 0x2

    if-ne v6, v2, :cond_1b

    .line 372
    const-string v2, "Fixed performance mode on"

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 377
    :cond_1b
    :goto_b
    if-eqz v4, :cond_1c

    .line 378
    :try_start_3
    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-static {p0, v6, v0, v1}, Lcom/x4d/magisk/Perf;->apply(Landroid/content/Context;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    :cond_1c
    const-string v2, "pending"

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    const-string v2, "ram"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 382
    if-eqz p3, :cond_1d

    .line 383
    const/16 p1, 0x0

    .line 385
    :cond_1d
    invoke-static/range {p0 .. p1}, Lcom/x4d/magisk/Boost;->isolate(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 396
    :cond_1e
    :goto_c
    monitor-exit v5

    return-void

    .line 374
    :catch_0
    move-exception v2

    .line 375
    :try_start_4
    const-string v2, "Shizuku step failed"

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    goto :goto_b

    .line 388
    :cond_1f
    const-string v2, "pending"

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    const-string v2, "ram"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 390
    if-eqz p3, :cond_20

    .line 391
    const/16 p1, 0x0

    .line 393
    :cond_20
    invoke-static/range {p0 .. p1}, Lcom/x4d/magisk/Boost;->isolate(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_c
.end method

.method public static cleanTargets(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 245
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->protectedPkgs(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->targets(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized end(Landroid/content/Context;)V
    .locals 8

    .prologue
    .line 399
    const-class v1, Lcom/x4d/magisk/Boost;

    monitor-enter v1

    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/XiaomiPerf;->revert(Landroid/content/Context;)V

    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 400
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->retry(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    :goto_0
    monitor-exit v1

    return-void

    .line 402
    :cond_0
    :try_start_1
    sget-object v0, Lcom/x4d/magisk/Boost;->activeLabel:Ljava/lang/String;

    .line 403
    sget-wide v2, Lcom/x4d/magisk/Boost;->freedBytes:J

    .line 404
    invoke-static {p0}, Lcom/x4d/magisk/Tweaks;->restoreAll(Landroid/content/Context;)Z

    .line 405
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->runPending(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/x4d/magisk/GameHold;->release(Landroid/content/Context;)V

    .line 406
    invoke-static {}, Lcom/x4d/magisk/Perf;->clear()V

    .line 407
    const-string v4, "lastGame"

    invoke-static {p0, v4, v0}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    const-string v4, "lastFreedMb"

    const-wide/32 v6, 0x100000

    div-long/2addr v2, v6

    long-to-int v2, v2

    invoke-static {p0, v4, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 409
    const/4 v2, 0x0

    sput-object v2, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    .line 410
    const/4 v2, 0x0

    sput-boolean v2, Lcom/x4d/magisk/Boost;->cooling:Z

    .line 411
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Boost off \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 settings restored"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 412
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 413
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/x4d/magisk/Boost$1;

    invoke-direct {v3, v0}, Lcom/x4d/magisk/Boost$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 418
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 399
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static isolate(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 214
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/x4d/magisk/Boost;->isolate(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 215
    return-void
.end method

.method private static isolate(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 10

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    .line 218
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->protectedPkgs(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 219
    if-eqz p1, :cond_0

    .line 220
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_0
    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->targets(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;

    move-result-object v5

    .line 223
    const-string v0, "ramMode"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_1

    move v2, v1

    .line 224
    :goto_0
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->avail(Landroid/content/Context;)J

    move-result-wide v6

    .line 225
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 226
    if-eqz v2, :cond_2

    const/4 v1, 0x2

    move v4, v1

    .line 227
    :goto_1
    if-ge v3, v4, :cond_5

    .line 228
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .line 229
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 230
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    move v2, v3

    .line 223
    goto :goto_0

    :cond_2
    move v4, v1

    .line 226
    goto :goto_1

    .line 232
    :cond_3
    add-int/lit8 v1, v3, 0x1

    if-ge v1, v4, :cond_4

    .line 233
    const-wide/16 v8, 0x4b0

    invoke-static {v8, v9}, Lcom/x4d/magisk/Boost;->sleep(J)V

    .line 227
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 236
    :cond_5
    const-wide/16 v0, 0x44c

    invoke-static {v0, v1}, Lcom/x4d/magisk/Boost;->sleep(J)V

    .line 237
    const-wide/16 v0, 0x0

    invoke-static {p0}, Lcom/x4d/magisk/Boost;->avail(Landroid/content/Context;)J

    move-result-wide v4

    sub-long/2addr v4, v6

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 238
    sget-wide v0, Lcom/x4d/magisk/Boost;->freedBytes:J

    add-long/2addr v0, v4

    sput-wide v0, Lcom/x4d/magisk/Boost;->freedBytes:J

    .line 239
    if-eqz p2, :cond_6

    const-wide/32 v0, 0x1900000

    cmp-long v0, v4, v0

    if-ltz v0, :cond_7

    .line 240
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_8

    const-string v0, "Strong clean"

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 freed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 242
    :cond_7
    return-void

    .line 240
    :cond_8
    const-string v0, "Standard clean"

    goto :goto_3
.end method

.method public static killNow(Landroid/content/Context;I)J
    .locals 8

    .prologue
    .line 249
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->protectedPkgs(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->targets(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;

    move-result-object v3

    .line 250
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->avail(Landroid/content/Context;)J

    move-result-wide v4

    .line 251
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 252
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_1

    .line 253
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 254
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 255
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    goto :goto_1

    .line 257
    :cond_0
    const-wide/16 v6, 0x44c

    invoke-static {v6, v7}, Lcom/x4d/magisk/Boost;->sleep(J)V

    .line 252
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    .line 259
    :cond_1
    const-wide/16 v0, 0x0

    invoke-static {p0}, Lcom/x4d/magisk/Boost;->avail(Landroid/content/Context;)J

    move-result-wide v2

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method static log(Ljava/lang/String;)V
    .locals 6

    .prologue
    .line 47
    sget-object v1, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    monitor-enter v1

    .line 48
    :try_start_0
    sget-object v0, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/x4d/magisk/Boost;->HM:Ljava/text/SimpleDateFormat;

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 49
    :goto_0
    sget-object v0, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v2, 0x28

    if-le v0, v2, :cond_0

    .line 50
    sget-object v0, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    sget-object v2, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 52
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    return-void
.end method

.method public static declared-synchronized maintain(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 443
    const-class v1, Lcom/x4d/magisk/Boost;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 444
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->reassert(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/x4d/magisk/XiaomiPerf;->tick(Landroid/content/Context;)V

    .line 445
    const-string v0, "ram"

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 446
    const-string v0, "manual"

    sget-object v2, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->isolate(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 449
    :cond_0
    monitor-exit v1

    return-void

    .line 446
    :cond_1
    :try_start_1
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 443
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static maxHz(Landroid/content/Context;)I
    .locals 1

    .prologue
    .line 98
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxRefresh(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method private static maxRefresh(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 102
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->rates(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 103
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 104
    const/4 v0, 0x0

    .line 106
    :goto_0
    return v0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method

.method static protectedPkgs(Landroid/content/Context;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 126
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 127
    sget-object v3, Lcom/x4d/magisk/Boost;->KEEP:[Ljava/lang/String;

    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_0

    aget-object v5, v3, v0

    .line 128
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 127
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 130
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.category.HOME"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 132
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 133
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 136
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "default_input_method"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    if-eqz v0, :cond_2

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_2

    .line 138
    const/4 v1, 0x0

    const/16 v3, 0x2f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    .line 143
    :cond_2
    :goto_2
    :try_start_1
    const-string v0, "telecom"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v0

    .line 144
    if-eqz v0, :cond_3

    .line 145
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    .line 150
    :cond_3
    :goto_3
    :try_start_2
    invoke-static {p0}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 151
    if-eqz v0, :cond_4

    .line 152
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 157
    :cond_4
    :goto_4
    :try_start_3
    invoke-static {p0}, Lcom/x4d/magisk/Detect;->foreground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 158
    if-eqz v0, :cond_5

    .line 159
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    .line 163
    :cond_5
    :goto_5
    const-string v0, "keepMin"

    const/16 v1, 0xf

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->recentPkgs(Landroid/content/Context;I)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 164
    return-object v2

    .line 161
    :catch_0
    move-exception v0

    goto :goto_5

    .line 154
    :catch_1
    move-exception v0

    goto :goto_4

    .line 147
    :catch_2
    move-exception v0

    goto :goto_3

    .line 140
    :catch_3
    move-exception v0

    goto :goto_2
.end method

.method public static ramFreePct(Landroid/content/Context;)I
    .locals 6

    .prologue
    .line 186
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 187
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 188
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 189
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    .line 190
    const/16 v0, 0x64

    .line 192
    :goto_0
    return v0

    :cond_0
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    div-long v0, v2, v0

    long-to-int v0, v0

    goto :goto_0
.end method

.method public static rates(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 87
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    .line 89
    :try_start_0
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_0

    aget-object v1, v3, v0

    .line 90
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 92
    :catch_0
    move-exception v0

    .line 94
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static reassert(Landroid/content/Context;)V
    .locals 5

    invoke-static/range {p0 .. p0}, Lcom/x4d/magisk/Auto;->capped(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .prologue
    :cond_0
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 452
    sget-boolean v2, Lcom/x4d/magisk/Boost;->cooling:Z

    if-nez v2, :cond_4

    .line 453
    const-string v2, "perf"

    invoke-static {p0, v2, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "thermal"

    invoke-static {p0, v2, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-lt v2, v0, :cond_5

    .line 454
    :goto_0
    const-string v2, "refresh"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 455
    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    .line 456
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxRefresh(Landroid/content/Context;)I

    move-result v1

    .line 458
    :cond_1
    if-lez v1, :cond_3

    .line 459
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 460
    const-string v3, "system"

    const-string v4, "peak_refresh_rate"

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "system"

    const-string v4, "min_refresh_rate"

    invoke-static {p0, v3, v4}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 461
    :cond_2
    invoke-static {p0, v1}, Lcom/x4d/magisk/Boost;->applyRefresh(Landroid/content/Context;I)V

    .line 462
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Refresh rate re-applied \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Hz"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 465
    :cond_3
    if-eqz v0, :cond_4

    const-string v0, "1"

    const-string v1, "global"

    const-string v2, "low_power"

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 466
    const-string v0, "global"

    const-string v1, "low_power"

    const-string v2, "0"

    invoke-static {p0, v0, v1, v2}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 467
    const-string v0, "Battery saver switched off again"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 470
    :cond_4
    return-void

    :cond_5
    move v0, v1

    .line 453
    goto :goto_0
.end method

.method public static recent(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 57
    sget-object v1, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    monitor-enter v1

    .line 58
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    const/4 v3, 0x0

    sget-object v4, Lcom/x4d/magisk/Boost;->LOG:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 59
    monitor-exit v1

    .line 60
    return-object v0

    .line 59
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method static recentPkgs(Landroid/content/Context;I)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 168
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 169
    if-lez p1, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move-object v0, v1

    .line 182
    :goto_0
    return-object v0

    .line 172
    :cond_1
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 174
    int-to-long v4, p1

    const-wide/32 v6, 0xea60

    mul-long/2addr v4, v6

    sub-long v4, v2, v4

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v0

    .line 175
    new-instance v2, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v2}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 176
    :cond_2
    :goto_1
    invoke-virtual {v0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 177
    invoke-virtual {v0, v2}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 178
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 179
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    move-object v0, v1

    .line 182
    goto :goto_0
.end method

.method public static declared-synchronized retry(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 434
    const-class v1, Lcom/x4d/magisk/Boost;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 435
    invoke-static {p0}, Lcom/x4d/magisk/Tweaks;->pendingRestore(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 436
    invoke-static {p0}, Lcom/x4d/magisk/Tweaks;->restoreAll(Landroid/content/Context;)Z

    .line 438
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->runPending(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/x4d/magisk/GameHold;->release(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 440
    :cond_1
    monitor-exit v1

    return-void

    .line 434
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static runPending(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 423
    const-string v0, "pending"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 424
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 426
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " } 2>/dev/null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 427
    const-string v0, "pending"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 431
    :cond_0
    :goto_0
    return-void

    .line 428
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static declared-synchronized setCooling(Landroid/content/Context;ZF)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    const/4 v8, 0x2

    const/4 v0, 0x1

    .line 473
    const-class v2, Lcom/x4d/magisk/Boost;

    monitor-enter v2

    .line 474
    :try_start_0
    const-class v3, Lcom/x4d/magisk/Boost;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 475
    :try_start_1
    const-class v4, Lcom/x4d/magisk/Boost;

    monitor-enter v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 476
    :try_start_2
    sget-object v5, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v5, :cond_2

    sget-boolean v5, Lcom/x4d/magisk/Boost;->cooling:Z

    if-eq p1, v5, :cond_2

    .line 477
    sput-boolean p1, Lcom/x4d/magisk/Boost;->cooling:Z

    .line 478
    invoke-static {p1}, Lcom/x4d/magisk/Perf;->ease(Z)V

    .line 479
    const-string v5, "thermal"

    const/4 v6, 0x1

    invoke-static {p0, v5, v6}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 480
    const-string v6, "perf"

    const/4 v7, 0x1

    invoke-static {p0, v6, v7}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_0

    if-lt v5, v0, :cond_0

    move v1, v0

    .line 483
    :cond_0
    if-eqz p1, :cond_3

    .line 484
    const/16 v0, 0x3c

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->applyRefresh(Landroid/content/Context;I)V

    .line 485
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v0

    if-ne v0, v8, :cond_1

    if-eqz v1, :cond_1

    if-ne v5, v8, :cond_1

    .line 487
    :try_start_3
    const-string v0, "cmd power set-fixed-performance-mode-enabled false 2>/dev/null"

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 491
    :cond_1
    :goto_0
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Phone is warm ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b0C) \u00b7 easing off"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 509
    :cond_2
    :goto_1
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 510
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 511
    monitor-exit v2

    return-void

    .line 493
    :cond_3
    :try_start_6
    const-string v0, "refresh"

    const/4 v6, 0x0

    invoke-static {p0, v0, v6}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 494
    if-nez v0, :cond_4

    if-eqz v1, :cond_4

    .line 495
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxRefresh(Landroid/content/Context;)I

    move-result v0

    .line 497
    :cond_4
    if-lez v0, :cond_5

    .line 498
    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->applyRefresh(Landroid/content/Context;I)V

    .line 500
    :cond_5
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result v0

    if-ne v0, v8, :cond_6

    if-eqz v1, :cond_6

    if-ne v5, v8, :cond_6

    .line 502
    :try_start_7
    const-string v0, "cmd power set-fixed-performance-mode-enabled true 2>/dev/null"

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 506
    :cond_6
    :goto_2
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cooled down ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b0C) \u00b7 full speed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    goto :goto_1

    .line 509
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :try_start_9
    throw v0

    .line 510
    :catchall_1
    move-exception v0

    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 473
    :catchall_2
    move-exception v0

    monitor-exit v2

    throw v0

    .line 503
    :catch_0
    move-exception v0

    goto :goto_2

    .line 488
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private static sleep(J)V
    .locals 2

    .prologue
    .line 65
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    :goto_0
    return-void

    .line 66
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static declared-synchronized sweep(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 263
    const-class v1, Lcom/x4d/magisk/Boost;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 264
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/x4d/magisk/Boost;->isolate(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    :cond_0
    monitor-exit v1

    return-void

    .line 263
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static targets(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 196
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 197
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 198
    invoke-virtual {v4, v3}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 199
    iget-object v7, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 200
    invoke-interface {p1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 201
    iget v1, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_2

    move v1, v2

    .line 202
    :goto_1
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_3

    move v0, v2

    .line 203
    :goto_2
    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v4, v7}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    :cond_1
    const-string v0, "[A-Za-z0-9._]+"

    invoke-virtual {v7, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    move v1, v3

    .line 201
    goto :goto_1

    :cond_3
    move v0, v3

    .line 202
    goto :goto_2

    .line 210
    :cond_4
    return-object v5
.end method

.method public static temperature(Landroid/content/Context;)F
    .locals 3

    .prologue
    .line 72
    const/4 v0, 0x0

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 73
    if-eqz v0, :cond_0

    const-string v1, "temperature"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_1

    .line 74
    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    .line 76
    :goto_0
    return v0

    :cond_1
    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    goto :goto_0
.end method
