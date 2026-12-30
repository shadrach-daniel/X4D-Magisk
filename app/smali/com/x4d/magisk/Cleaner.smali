.class public final Lcom/x4d/magisk/Cleaner;
.super Ljava/lang/Object;
.source "Cleaner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/Cleaner$Scan;,
        Lcom/x4d/magisk/Cleaner$Deep;
    }
.end annotation


# static fields
.field public static final CATS:[Ljava/lang/String;

.field private static final DAY:J = 0x5265c00L

.field private static final HOUR:J = 0x36ee80L

.field private static final KEEP_TOP:[Ljava/lang/String;

.field private static final TMP_EXT:[Ljava/lang/String;

.field private static visited:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 23
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Temp & log files"

    aput-object v1, v0, v3

    const-string v1, "Thumbnails"

    aput-object v1, v0, v4

    const-string v1, "Trash (7+ days)"

    aput-object v1, v0, v5

    const-string v1, "Empty folders"

    aput-object v1, v0, v6

    const-string v1, "Old installers (.apk)"

    aput-object v1, v0, v7

    sput-object v0, Lcom/x4d/magisk/Cleaner;->CATS:[Ljava/lang/String;

    .line 24
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ".tmp"

    aput-object v1, v0, v3

    const-string v1, ".temp"

    aput-object v1, v0, v4

    const-string v1, ".log"

    aput-object v1, v0, v5

    const-string v1, ".cache"

    aput-object v1, v0, v6

    const-string v1, ".chk"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, ".dmp"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Cleaner;->TMP_EXT:[Ljava/lang/String;

    .line 25
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Android"

    aput-object v1, v0, v3

    const-string v1, "DCIM"

    aput-object v1, v0, v4

    const-string v1, "Pictures"

    aput-object v1, v0, v5

    const-string v1, "Movies"

    aput-object v1, v0, v6

    const-string v1, "Music"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Download"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Documents"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Podcasts"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Alarms"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Notifications"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Ringtones"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Audiobooks"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Recordings"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Cleaner;->KEEP_TOP:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    return-void
.end method

.method private static availRam(Landroid/content/Context;)J
    .locals 2

    .prologue
    .line 75
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 76
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 77
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 78
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    return-wide v0
.end method

.method public static cleanCaches(Landroid/content/Context;)J
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 123
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->freeDisk()J

    move-result-wide v0

    .line 124
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 126
    :try_start_0
    const-string v2, "pm trim-caches 999G 2>/dev/null"

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4}, Lcom/x4d/magisk/Cleaner;->deleteTree(Ljava/io/File;Z)V

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4}, Lcom/x4d/magisk/Cleaner;->deleteTree(Ljava/io/File;Z)V

    .line 132
    const-wide/16 v2, 0x384

    invoke-static {v2, v3}, Lcom/x4d/magisk/Cleaner;->sleep(J)V

    .line 133
    const-wide/16 v2, 0x0

    invoke-static {}, Lcom/x4d/magisk/Cleaner;->freeDisk()J

    move-result-wide v4

    sub-long v0, v4, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0

    .line 127
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public static cleanRam(Landroid/content/Context;)J
    .locals 2

    .prologue
    .line 119
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->killNow(Landroid/content/Context;I)J

    move-result-wide v0

    return-wide v0
.end method

.method private static collect(Ljava/io/File;Ljava/util/List;[JZJI)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;[JZJI)V"
        }
    .end annotation

    .prologue
    .line 188
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v10

    .line 189
    if-eqz v10, :cond_0

    const/16 v2, 0xa

    move/from16 v0, p6

    if-le v0, v2, :cond_1

    .line 206
    :cond_0
    return-void

    .line 192
    :cond_1
    sget v2, Lcom/x4d/magisk/Cleaner;->visited:I

    .line 193
    add-int/lit8 v3, v2, 0x1

    sput v3, Lcom/x4d/magisk/Cleaner;->visited:I

    .line 194
    const v3, 0x61a80

    if-gt v2, v3, :cond_0

    .line 195
    array-length v11, v10

    const/4 v2, 0x0

    move v9, v2

    :goto_0
    if-ge v9, v11, :cond_0

    aget-object v2, v10, v9

    .line 196
    invoke-static {v2}, Lcom/x4d/magisk/Cleaner;->isLink(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 197
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 198
    add-int/lit8 v8, p6, 0x1

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide/from16 v6, p4

    invoke-static/range {v2 .. v8}, Lcom/x4d/magisk/Cleaner;->collect(Ljava/io/File;Ljava/util/List;[JZJI)V

    .line 195
    :cond_2
    :goto_1
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    goto :goto_0

    .line 199
    :cond_3
    if-eqz p3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long v4, p4, v4

    const-wide/32 v6, 0x240c8400

    cmp-long v3, v4, v6

    if-lez v3, :cond_2

    .line 200
    :cond_4
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    const/4 v3, 0x0

    const/4 v4, 0x0

    aget-wide v4, p2, v4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    aput-wide v4, p2, v3

    goto :goto_1
.end method

.method public static deepClean(Landroid/content/Context;)Lcom/x4d/magisk/Cleaner$Deep;
    .locals 10

    .prologue
    const-wide/16 v8, 0x0

    const/4 v1, 0x1

    .line 366
    new-instance v2, Lcom/x4d/magisk/Cleaner$Deep;

    invoke-direct {v2}, Lcom/x4d/magisk/Cleaner$Deep;-><init>()V

    .line 367
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    move v0, v1

    :goto_0
    iput-boolean v0, v2, Lcom/x4d/magisk/Cleaner$Deep;->shell:Z

    .line 368
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->availRam(Landroid/content/Context;)J

    move-result-wide v4

    .line 369
    iget-boolean v0, v2, Lcom/x4d/magisk/Cleaner$Deep;->shell:Z

    if-eqz v0, :cond_0

    .line 370
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->forceStopRunning(Landroid/content/Context;)I

    move-result v0

    iput v0, v2, Lcom/x4d/magisk/Cleaner$Deep;->stopped:I

    .line 372
    :cond_0
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/x4d/magisk/Boost;->killNow(Landroid/content/Context;I)J

    .line 373
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->availRam(Landroid/content/Context;)J

    move-result-wide v6

    sub-long v4, v6, v4

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/x4d/magisk/Cleaner$Deep;->ram:J

    .line 374
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->freeDisk()J

    move-result-wide v4

    .line 375
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->cleanCaches(Landroid/content/Context;)J

    .line 376
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->hasStorage(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 377
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->scanJunk()Lcom/x4d/magisk/Cleaner$Scan;

    move-result-object v0

    const/4 v3, 0x5

    new-array v3, v3, [Z

    fill-array-data v3, :array_0

    invoke-static {v0, v3}, Lcom/x4d/magisk/Cleaner;->deleteJunk(Lcom/x4d/magisk/Cleaner$Scan;[Z)J

    .line 378
    iput-boolean v1, v2, Lcom/x4d/magisk/Cleaner$Deep;->junk:Z

    .line 380
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->freeDisk()J

    move-result-wide v0

    sub-long/2addr v0, v4

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, v2, Lcom/x4d/magisk/Cleaner$Deep;->disk:J

    .line 381
    return-object v2

    .line 367
    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    .line 377
    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
    .end array-data
.end method

.method private static deleteAll(Ljava/util/List;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;)J"
        }
    .end annotation

    .prologue
    .line 296
    const-wide/16 v0, 0x0

    .line 297
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    .line 300
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 301
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 302
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    add-long/2addr v0, v2

    :goto_1
    move-wide v2, v0

    .line 306
    goto :goto_0

    :cond_0
    move-wide v0, v2

    .line 302
    goto :goto_1

    .line 304
    :cond_1
    return-wide v2
.end method

.method public static deleteJunk(Lcom/x4d/magisk/Cleaner$Scan;[Z)J
    .locals 8

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 310
    aget-boolean v0, p1, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->tmp:Ljava/util/List;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->deleteAll(Ljava/util/List;)J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 311
    :cond_0
    aget-boolean v0, p1, v1

    if-eqz v0, :cond_1

    .line 312
    iget-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->thumbs:Ljava/util/List;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->deleteAll(Ljava/util/List;)J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 314
    :cond_1
    const/4 v0, 0x2

    aget-boolean v0, p1, v0

    if-eqz v0, :cond_2

    .line 315
    iget-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->trash:Ljava/util/List;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->deleteAll(Ljava/util/List;)J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 317
    :cond_2
    const/4 v0, 0x4

    aget-boolean v0, p1, v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->apks:Ljava/util/List;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->deleteAll(Ljava/util/List;)J

    move-result-wide v6

    add-long/2addr v4, v6

    move-wide v6, v4

    .line 318
    :goto_0
    const/4 v0, 0x3

    aget-boolean v0, p1, v0

    if-eqz v0, :cond_3

    .line 319
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    new-array v3, v1, [I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Cleaner;->prune(Ljava/io/File;ZZ[IJ)Z

    .line 321
    :cond_3
    return-wide v6

    :cond_4
    move-wide v6, v4

    .line 317
    goto :goto_0
.end method

.method private static deleteTree(Ljava/io/File;Z)V
    .locals 5

    .prologue
    .line 137
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 139
    if-eqz v1, :cond_0

    .line 140
    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    .line 141
    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/x4d/magisk/Cleaner;->deleteTree(Ljava/io/File;Z)V

    .line 140
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 144
    :cond_0
    if-eqz p1, :cond_1

    .line 145
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 148
    :cond_1
    return-void
.end method

.method private static ext(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 168
    array-length v2, p1

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, p1, v1

    .line 169
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 170
    const/4 v0, 0x1

    .line 173
    :cond_0
    return v0

    .line 168
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static forceStopRunning(Landroid/content/Context;)I
    .locals 7

    .prologue
    const/4 v2, 0x0

    .line 345
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->runningPkgs()Ljava/util/Set;

    move-result-object v3

    .line 346
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v0, "{ "

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 348
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->cleanTargets(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 349
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 350
    :cond_0
    const-string v6, "am force-stop "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "; "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    add-int/lit8 v0, v1, 0x1

    :goto_1
    move v1, v0

    .line 356
    goto :goto_0

    :cond_1
    move v0, v1

    .line 353
    goto :goto_1

    .line 357
    :cond_2
    const-string v0, "am kill-all; } 2>/dev/null"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 361
    :goto_2
    return v1

    .line 360
    :catch_0
    move-exception v0

    move v1, v2

    .line 361
    goto :goto_2
.end method

.method private static freeDisk()J
    .locals 2

    .prologue
    .line 71
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public static grantStorage(Landroid/content/Context;)Z
    .locals 3

    .prologue
    .line 103
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{ appops set "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MANAGE_EXTERNAL_STORAGE allow; pm grant "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " android.permission.WRITE_EXTERNAL_STORAGE; pm grant "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " android.permission.READ_EXTERNAL_STORAGE; } 2>/dev/null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    :goto_0
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->hasStorage(Landroid/content/Context;)Z

    move-result v0

    return v0

    .line 105
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static hasStorage(Landroid/content/Context;)Z
    .locals 3

    .prologue
    .line 89
    const/4 v0, 0x0

    .line 91
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    .line 92
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    .line 98
    :cond_0
    :goto_0
    return v0

    .line 93
    :cond_1
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-nez v1, :cond_0

    .line 94
    const/4 v0, 0x1

    goto :goto_0

    .line 96
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static isLink(Ljava/io/File;)Z
    .locals 1

    .prologue
    .line 152
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 154
    :goto_0
    return v0

    .line 153
    :catch_0
    move-exception v0

    .line 154
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static protectedTop(Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 159
    sget-object v2, Lcom/x4d/magisk/Cleaner;->KEEP_TOP:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    .line 160
    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 161
    const/4 v0, 0x1

    .line 164
    :cond_0
    return v0

    .line 159
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static prune(Ljava/io/File;ZZ[IJ)Z
    .locals 12

    .prologue
    .line 262
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 263
    if-nez v8, :cond_1

    .line 264
    const/4 v6, 0x0

    .line 292
    :cond_0
    return v6

    .line 266
    :cond_1
    const/4 v6, 0x1

    .line 267
    array-length v9, v8

    .line 268
    const/4 v0, 0x0

    move v7, v0

    .line 269
    :goto_0
    if-ge v7, v9, :cond_0

    .line 270
    aget-object v0, v8, v7

    .line 271
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->isLink(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 272
    if-eqz p1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Cleaner;->protectedTop(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 273
    const/4 v0, 0x0

    .line 289
    :goto_1
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    move v6, v0

    .line 291
    goto :goto_0

    .line 275
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    .line 276
    const/4 v1, 0x0

    move v2, p2

    move-object v3, p3

    move-wide/from16 v4, p4

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Cleaner;->prune(Ljava/io/File;ZZ[IJ)Z

    move-result v1

    if-eqz v1, :cond_4

    sub-long v2, p4, v10

    const-wide/32 v4, 0x36ee80

    cmp-long v1, v2, v4

    if-lez v1, :cond_4

    .line 277
    if-nez p2, :cond_3

    .line 278
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 280
    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x0

    aget v1, p3, v1

    add-int/lit8 v1, v1, 0x1

    aput v1, p3, v0

    move v0, v6

    .line 281
    goto :goto_1

    .line 283
    :cond_4
    const/4 v0, 0x0

    goto :goto_1

    .line 287
    :cond_5
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private static runningPkgs()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 325
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 327
    :try_start_0
    const-string v1, "ps -A -o NAME 2>/dev/null"

    invoke-static {v1}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v0

    :goto_0
    if-ge v1, v4, :cond_2

    aget-object v0, v3, v1

    .line 328
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "NAME"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 330
    const/16 v5, 0x3a

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 331
    if-lez v5, :cond_0

    .line 332
    const/4 v6, 0x0

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 334
    :cond_0
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 327
    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 337
    :catch_0
    move-exception v0

    .line 339
    :cond_2
    return-object v2
.end method

.method public static scanJunk()Lcom/x4d/magisk/Cleaner$Scan;
    .locals 11

    .prologue
    const/4 v10, 0x1

    const/4 v1, 0x0

    .line 177
    new-instance v2, Lcom/x4d/magisk/Cleaner$Scan;

    invoke-direct {v2}, Lcom/x4d/magisk/Cleaner$Scan;-><init>()V

    .line 178
    sput v1, Lcom/x4d/magisk/Cleaner;->visited:I

    .line 179
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 180
    const-string v3, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Cleaner;->walk(Ljava/io/File;ILcom/x4d/magisk/Cleaner$Scan;Ljava/lang/String;J)V

    .line 181
    new-array v7, v10, [I

    .line 182
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    move-object v4, v0

    move v5, v10

    move v6, v10

    invoke-static/range {v4 .. v9}, Lcom/x4d/magisk/Cleaner;->prune(Ljava/io/File;ZZ[IJ)Z

    .line 183
    aget v0, v7, v1

    iput v0, v2, Lcom/x4d/magisk/Cleaner$Scan;->emptyDirs:I

    .line 184
    return-object v2
.end method

.method private static sleep(J)V
    .locals 2

    .prologue
    .line 83
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    :goto_0
    return-void

    .line 84
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static systemCacheIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2

    .prologue
    .line 111
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.os.storage.action.CLEAR_APP_CACHE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 115
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static walk(Ljava/io/File;ILcom/x4d/magisk/Cleaner$Scan;Ljava/lang/String;J)V
    .locals 12

    .prologue
    .line 209
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 210
    if-eqz v8, :cond_0

    const/16 v0, 0xe

    if-le p1, v0, :cond_1

    .line 258
    :cond_0
    return-void

    .line 213
    :cond_1
    sget v0, Lcom/x4d/magisk/Cleaner;->visited:I

    .line 214
    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/x4d/magisk/Cleaner;->visited:I

    .line 215
    const v1, 0x61a80

    if-gt v0, v1, :cond_0

    .line 216
    array-length v9, v8

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    if-ge v7, v9, :cond_0

    aget-object v0, v8, v7

    .line 217
    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->isLink(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 218
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 219
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 220
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 221
    if-nez p1, :cond_2

    const-string v2, "Android"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 222
    :cond_2
    const-string v2, ".thumbnails"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "lost.dir"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 223
    :cond_3
    const/4 v1, 0x1

    new-array v2, v1, [J

    .line 224
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbs:Ljava/util/List;

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-wide/from16 v4, p4

    invoke-static/range {v0 .. v6}, Lcom/x4d/magisk/Cleaner;->collect(Ljava/io/File;Ljava/util/List;[JZJI)V

    .line 225
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbB:J

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbB:J

    .line 216
    :cond_4
    :goto_1
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_0

    .line 226
    :cond_5
    const-string v2, ".trash"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, ".recycle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "recyclebin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 227
    :cond_6
    const/4 v1, 0x1

    new-array v2, v1, [J

    .line 228
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->trash:Ljava/util/List;

    const/4 v3, 0x1

    const/4 v6, 0x0

    move-wide/from16 v4, p4

    invoke-static/range {v0 .. v6}, Lcom/x4d/magisk/Cleaner;->collect(Ljava/io/File;Ljava/util/List;[JZJI)V

    .line 229
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->trashB:J

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->trashB:J

    goto :goto_1

    .line 231
    :cond_7
    add-int/lit8 v1, p1, 0x1

    .line 232
    if-eqz p1, :cond_8

    move-object v3, p3

    :cond_8
    move-object v2, p2

    move-wide/from16 v4, p4

    .line 235
    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/Cleaner;->walk(Ljava/io/File;ILcom/x4d/magisk/Cleaner$Scan;Ljava/lang/String;J)V

    goto :goto_1

    .line 239
    :cond_9
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 240
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long v4, p4, v4

    .line 241
    const-string v6, ".trashed-"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    const-wide/32 v10, 0x240c8400

    cmp-long v6, v4, v10

    if-lez v6, :cond_a

    .line 242
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->trash:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->trashB:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->trashB:J

    goto :goto_1

    .line 244
    :cond_a
    const-string v6, "thumbdata"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 245
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbB:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->thumbB:J

    goto :goto_1

    .line 247
    :cond_b
    sget-object v6, Lcom/x4d/magisk/Cleaner;->TMP_EXT:[Ljava/lang/String;

    invoke-static {v1, v6}, Lcom/x4d/magisk/Cleaner;->ext(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    const-wide/32 v10, 0x5265c00

    cmp-long v4, v4, v10

    if-lez v4, :cond_c

    .line 248
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->tmp:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->tmpB:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->tmpB:J

    goto/16 :goto_1

    .line 250
    :cond_c
    const-string v4, ".apk"

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "Download"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "Bluetooth"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 251
    :cond_d
    iget-object v1, p2, Lcom/x4d/magisk/Cleaner$Scan;->apks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    iget-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->apkB:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/x4d/magisk/Cleaner$Scan;->apkB:J

    goto/16 :goto_1
.end method
