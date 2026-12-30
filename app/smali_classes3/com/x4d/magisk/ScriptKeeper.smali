.class public final Lcom/x4d/magisk/ScriptKeeper;
.super Ljava/lang/Object;
.source "ScriptKeeper.java"


# static fields
.field static final DIR:Ljava/lang/String; = "/storage/emulated/0/mtcapsule-watchdog-module"

.field private static final FALLBACK_LOG:Ljava/lang/String; = "/storage/emulated/0/Android/media/com.x4d.magisk"

.field private static final HIDDEN:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field static final PREFIX:Ljava/lang/String; = "mf_on_"

.field private static final TMP:Ljava/lang/String; = "/data/local/tmp/x4d_keeper"

.field static volatile app:Landroid/content/Context;

.field private static volatile lastRunning:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile pending:Z

.field private static phantomDone:Z

.field private static wroteKeeper:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->LOCK:Ljava/lang/Object;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "customize.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "service.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "post-fs-data.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "uninstall.sh"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->HIDDEN:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    return-void
.end method

.method private static bootId()Ljava/lang/String;
    .locals 6

    .prologue
    .line 116
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    const-string v0, "/proc/sys/kernel/random/boot_id"

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    const/16 v0, 0x40

    :try_start_1
    new-array v0, v0, [B

    .line 119
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    .line 120
    if-lez v2, :cond_0

    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "UTF-8"

    invoke-direct {v3, v0, v4, v2, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 121
    :goto_0
    const-string v2, "[0-9a-fA-F-]+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v2

    if-eqz v2, :cond_1

    .line 125
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 129
    :goto_1
    return-object v0

    .line 120
    :cond_0
    :try_start_3
    const-string v0, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 125
    :cond_1
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    .line 129
    :goto_2
    const-string v0, "boot"

    goto :goto_1

    .line 125
    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 126
    throw v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_0

    .line 127
    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method static enabled(Landroid/content/Context;)Ljava/util/Set;
    .locals 5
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
    .line 51
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    .line 52
    const-string v0, "x4d"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 53
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 54
    const-string v4, "mf_on_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    const-string v0, "mf_on_"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {v0}, Lcom/x4d/magisk/ScriptKeeper;->visible(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 57
    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 61
    :cond_1
    return-object v2
.end method

.method private static keeperSrc(Landroid/content/Context;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 154
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->mediaDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "keeper.sh"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 155
    sget-boolean v1, Lcom/x4d/magisk/ScriptKeeper;->wroteKeeper:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_2

    .line 156
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "keeper.sh"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 157
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 159
    const/16 v3, 0x1000

    :try_start_0
    new-array v3, v3, [B

    .line 161
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    .line 162
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 165
    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 166
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 167
    throw v0

    .line 165
    :cond_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 166
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 168
    invoke-virtual {v0, v7, v6}, Ljava/io/File;->setReadable(ZZ)Z

    .line 169
    sput-boolean v7, Lcom/x4d/magisk/ScriptKeeper;->wroteKeeper:Z

    .line 171
    :cond_2
    return-object v0
.end method

.method private static launchIfDown(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3

    .prologue
    .line 192
    if-eqz p2, :cond_0

    const-string v0, ""

    .line 193
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "n="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; P=\"$D/$n\"; if "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "[ -f \"$P\" ] && ! pgrep -f \"[/]${P#/}\" >/dev/null 2>&1; then (nohup $SS sh \"$K\" \"$P\" \"$n\" \"$S\" "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 195
    invoke-static {p1}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " >/dev/null 2>&1 </dev/null &); fi; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 193
    return-object v0

    .line 192
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ ! -f \"$S/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".off\" ] && [ ! -f \"$S/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".done\" ] && "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private static logFile(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 149
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->mediaDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "keeper.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static mediaDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .prologue
    .line 133
    const/4 v0, 0x0

    .line 135
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getExternalMediaDirs()[Ljava/io/File;

    move-result-object v1

    .line 136
    if-eqz v1, :cond_0

    array-length v2, v1

    if-lez v2, :cond_0

    .line 137
    const/4 v2, 0x0

    aget-object v0, v1, v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    :cond_0
    :goto_0
    if-nez v0, :cond_1

    .line 142
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Android/media/com.x4d.magisk"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 144
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 145
    return-object v0

    .line 139
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static onPref(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 65
    if-eqz p1, :cond_0

    .line 67
    :try_start_0
    const-string v0, "mf_on_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->remember(Landroid/content/Context;)V

    .line 69
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptKeeper;->enabled(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 70
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptGuard;->ensure(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :cond_0
    :goto_0
    return-void

    .line 73
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static prelude(Landroid/content/Context;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 180
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->viaRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "r"

    .line 181
    :goto_0
    invoke-static {}, Lcom/x4d/magisk/ScriptKeeper;->bootId()Ljava/lang/String;

    move-result-object v1

    .line 182
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->keeperSrc(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 183
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "T="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/data/local/tmp/x4d_keeper"

    invoke-static {v4}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "; K=\"$T/keeper-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".sh\"; S=\"$T/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\"; D="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-static {v3}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "; mkdir -p \"$S\" 2>/dev/null; chmod 777 \"$T\" \"$S\" 2>/dev/null; cp -f "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 185
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \"$K\" 2>/dev/null; chmod 755 \"$K\" 2>/dev/null; for o in \"$T\"/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-*; do [ -d \"$o\" ] && [ \"$o\" != \"$S\" ] && rm -rf \"$o\"; done; SS=; command -v setsid >/dev/null 2>&1 && SS=setsid; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    return-object v0

    .line 180
    :cond_0
    const-string v0, "s"

    goto :goto_0
.end method

.method static q(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static relaxPhantomKiller(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 327
    sget-boolean v0, Lcom/x4d/magisk/ScriptKeeper;->phantomDone:Z

    if-eqz v0, :cond_1

    .line 345
    :cond_0
    :goto_0
    return-void

    .line 331
    :cond_1
    :try_start_0
    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    .line 332
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "settings_enable_monitor_phantom_procs"

    const-string v2, "false"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 337
    :cond_2
    :goto_1
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 338
    const-string v0, "settings put global settings_enable_monitor_phantom_procs false >/dev/null 2>&1; device_config set_sync_disabled_for_tests persistent >/dev/null 2>&1; device_config put activity_manager max_phantom_processes 2147483647 >/dev/null 2>&1; echo ok"

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 341
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/ScriptKeeper;->phantomDone:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 343
    :catch_0
    move-exception v0

    goto :goto_0

    .line 334
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method private static remember(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 90
    if-eqz v0, :cond_0

    move-object p0, v0

    .line 93
    :cond_0
    sput-object p0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    .line 94
    return-void
.end method

.method public static resume(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 80
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->remember(Landroid/content/Context;)V

    .line 81
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptKeeper;->enabled(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/x4d/magisk/ScriptGuard;->alive:Z

    if-nez v0, :cond_0

    .line 82
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptGuard;->ensure(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    :cond_0
    :goto_0
    return-void

    .line 84
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static running(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "n="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; P=\"$D/$n\"; pgrep -f \"[/]${P#/}\" >/dev/null 2>&1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static runningSet()Ljava/util/Set;
    .locals 6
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
    .line 304
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    .line 305
    if-eqz v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ScriptKeeper;->shellReady()Z

    move-result v0

    if-nez v0, :cond_1

    .line 306
    :cond_0
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;

    .line 321
    :goto_0
    return-object v0

    .line 309
    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "D="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-static {v1}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; for f in \"$D\"/*.sh; do [ -f \"$f\" ] || continue; if pgrep -f \"[/]${f#/}\" >/dev/null 2>&1; then echo \"$f\"; fi; done"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 311
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 312
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v3, :cond_3

    aget-object v4, v2, v1

    .line 313
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 314
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 315
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 312
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 318
    :cond_3
    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 320
    :catch_0
    move-exception v0

    .line 321
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;

    goto :goto_0
.end method

.method static safeName(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 43
    if-eqz p0, :cond_0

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

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".sh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static shellReady()Z
    .locals 3

    .prologue
    const/4 v2, 0x2

    .line 100
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    .line 101
    if-eq v0, v2, :cond_0

    .line 103
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeAsync()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    :cond_0
    :goto_0
    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    .line 104
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    .line 205
    sget-object v1, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    .line 206
    if-nez v1, :cond_0

    .line 207
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Not ready yet. Open X4D and try again."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_0
    invoke-static {p1}, Lcom/x4d/magisk/ScriptKeeper;->safeName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 210
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Bad script name."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 212
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ScriptKeeper;->shellReady()Z

    move-result v0

    if-nez v0, :cond_3

    .line 213
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 214
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->requestPermission()V

    .line 216
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Start Shizuku (or use root) first. Scripts need shell access to run properly."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 219
    :cond_3
    sget-object v2, Lcom/x4d/magisk/ScriptKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 220
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/x4d/magisk/ScriptKeeper;->prelude(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "rm -f \"$S/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".off\" \"$S/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".done\"; "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 222
    invoke-static {v1}, Lcom/x4d/magisk/ScriptKeeper;->logFile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {p1, v3, v4}, Lcom/x4d/magisk/ScriptKeeper;->launchIfDown(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "sleep 2; if "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 223
    invoke-static {p1}, Lcom/x4d/magisk/ScriptKeeper;->running(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; then echo UP; else echo DOWN; fi"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 224
    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 225
    const-string v3, "UP"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " is running and will be restarted if it stops."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 226
    :goto_0
    invoke-static {v1}, Lcom/x4d/magisk/ScriptKeeper;->relaxPhantomKiller(Landroid/content/Context;)V

    .line 227
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    invoke-static {v1}, Lcom/x4d/magisk/ScriptGuard;->ensure(Landroid/content/Context;)V

    .line 229
    return-object v0

    .line 225
    :cond_4
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ran and finished."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 227
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static stop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 233
    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    .line 234
    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/x4d/magisk/ScriptKeeper;->safeName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 235
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Not ready yet. Open X4D and try again."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ScriptKeeper;->shellReady()Z

    move-result v1

    if-nez v1, :cond_2

    .line 238
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Start Shizuku (or use root) to stop "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". It may still be running."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 240
    :cond_2
    sget-object v1, Lcom/x4d/magisk/ScriptKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 241
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/x4d/magisk/ScriptKeeper;->prelude(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "n="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 242
    invoke-static {p1}, Lcom/x4d/magisk/ScriptKeeper;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; touch \"$S/$n.off\"; rm -f \"$S/$n.done\"; P=\"$D/$n\"; pkill -f \"[/]${P#/}\" >/dev/null 2>&1; sleep 1; pgrep -f \"[/]${P#/}\" >/dev/null 2>&1 && pkill -9 -f \"[/]${P#/}\" >/dev/null 2>&1; echo ok"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    new-instance v0, Ljava/util/HashSet;

    sget-object v2, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 247
    new-instance v2, Ljava/io/File;

    const-string v3, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 248
    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->lastRunning:Ljava/util/Set;

    .line 249
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stopped."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 249
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static sweep(Landroid/content/Context;)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 255
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->enabled(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v3

    .line 256
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 257
    sput-boolean v0, Lcom/x4d/magisk/ScriptKeeper;->pending:Z

    .line 287
    :goto_0
    return v0

    .line 260
    :cond_0
    sget-object v4, Lcom/x4d/magisk/ScriptKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 262
    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->logFile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 264
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v2, v0

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 265
    new-instance v8, Ljava/io/File;

    const-string v9, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-direct {v8, v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_1

    move v0, v1

    :goto_2
    move v2, v0

    .line 270
    goto :goto_1

    .line 268
    :cond_1
    const/4 v8, 0x0

    invoke-static {v0, v6, v8}, Lcom/x4d/magisk/ScriptKeeper;->launchIfDown(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v2

    goto :goto_2

    .line 271
    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_3

    .line 272
    sput-boolean v2, Lcom/x4d/magisk/ScriptKeeper;->pending:Z

    .line 273
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    monitor-exit v4

    goto :goto_0

    .line 286
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 275
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/ScriptKeeper;->shellReady()Z

    move-result v0

    if-nez v0, :cond_4

    .line 276
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/ScriptKeeper;->pending:Z

    .line 277
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 280
    :cond_4
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->prelude(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "echo ok"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 281
    sput-boolean v2, Lcom/x4d/magisk/ScriptKeeper;->pending:Z

    .line 282
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->relaxPhantomKiller(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 286
    :goto_3
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 287
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    goto/16 :goto_0

    .line 283
    :catch_0
    move-exception v0

    .line 284
    const/4 v0, 0x1

    :try_start_4
    sput-boolean v0, Lcom/x4d/magisk/ScriptKeeper;->pending:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3
.end method

.method static sweepAsync(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 291
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/ScriptKeeper$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ScriptKeeper$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 299
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 300
    return-void
.end method

.method static visible(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 47
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->safeName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/x4d/magisk/ScriptKeeper;->HIDDEN:Ljava/util/Set;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
