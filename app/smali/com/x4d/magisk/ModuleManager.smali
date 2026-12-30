.class public final Lcom/x4d/magisk/ModuleManager;
.super Ljava/lang/Object;
.source "ModuleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/ModuleManager$Mod;,
        Lcom/x4d/magisk/ModuleManager$Picked;
    }
.end annotation


# static fields
.field public static final BASE:Ljava/lang/String; = "/data/adb/modules"

.field private static final BUILTIN:Ljava/lang/String; = "x4d_watchdog"

.field private static final MAX_BYTES:I = 0x4000000

.field private static final ROOT_FILES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 27
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "service.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "post-fs-data.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "uninstall.sh"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "module.prop"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "system.prop"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/x4d/magisk/ModuleManager;->ROOT_FILES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    return-void
.end method

.method private static base(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 327
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 328
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[^a-z0-9._-]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "custom_module"

    :cond_1
    return-object v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 312
    if-nez p0, :cond_1

    .line 313
    const-string v0, "script.sh"

    .line 323
    :cond_0
    :goto_0
    return-object v0

    .line 315
    :cond_1
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 316
    if-ltz v0, :cond_2

    .line 317
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 319
    :cond_2
    const-string v0, "[^A-Za-z0-9._-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 320
    :goto_1
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 321
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 323
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "script.sh"

    goto :goto_0
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4

    .prologue
    .line 362
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 372
    :cond_0
    :goto_0
    return-void

    .line 365
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 366
    if-eqz v1, :cond_2

    .line 367
    array-length v2, v1

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v2, :cond_2

    aget-object v3, v1, v0

    .line 368
    invoke-static {v3}, Lcom/x4d/magisk/ModuleManager;->deleteTree(Ljava/io/File;)V

    .line 367
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 371
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    goto :goto_0
.end method

.method private static head(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "B=/data/adb/modules; I="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; D=$B/$I; [ -d \"$D\" ] || { echo missing; exit 1; }; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static importPicked(Landroid/content/Context;Ljava/util/List;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ModuleManager$Picked;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 134
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    const-string v0, "Nothing selected."

    .line 162
    :goto_0
    return-object v0

    .line 137
    :cond_0
    invoke-static {}, Lcom/x4d/magisk/ModuleManager;->root()Z

    move-result v0

    if-nez v0, :cond_1

    .line 138
    const-string v0, "Root is needed to add modules."

    goto :goto_0

    .line 140
    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v4, "mm_stage"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-static {v3}, Lcom/x4d/magisk/ModuleManager;->deleteTree(Ljava/io/File;)V

    .line 142
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 143
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v1, :cond_3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ModuleManager$Picked;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleManager$Picked;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v4, ".zip"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ModuleManager$Picked;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleManager$Picked;->data:[B

    invoke-static {v0}, Lcom/x4d/magisk/ModuleManager;->isZip([B)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v0, v1

    .line 144
    :goto_1
    if-eqz v0, :cond_4

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ModuleManager$Picked;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleManager$Picked;->data:[B

    invoke-static {v0, v3}, Lcom/x4d/magisk/ModuleManager;->stageZip([BLjava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 145
    :goto_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    new-instance v1, Ljava/io/File;

    const-string v4, "customize.sh"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 147
    const-string v1, " Its customize.sh was not run, so modules that rely on an install step may not work."

    .line 148
    :goto_3
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 149
    const-string v4, "[A-Za-z0-9._/-]+"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 150
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Unsafe cache path."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move v0, v2

    .line 143
    goto :goto_1

    .line 144
    :cond_4
    invoke-static {p1, v3}, Lcom/x4d/magisk/ModuleManager;->stageScripts(Ljava/util/List;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 147
    :cond_5
    const-string v1, ""

    goto :goto_3

    .line 152
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "B=/data/adb/modules; I="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "; D=$B/$I; S="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "; pkill -f \"$D/\" >/dev/null 2>&1; mkdir -p \"$B\" && rm -rf \"$D\" && mkdir -p \"$D\" && cp -r \"$S/.\" \"$D/\" || { echo fail; exit 1; }; chown -R 0:0 \"$D\" 2>/dev/null; find \"$D\" -type d -exec chmod 755 {} \\; ; find \"$D\" -type f -exec chmod 755 {} \\; ; chcon -R u:object_r:system_file:s0 \"$D\" 2>/dev/null; rm -f \"$D/disable\" \"$D/remove\"; [ -f \"$D/service.sh\" ] && (nohup sh \"$D/service.sh\" >/dev/null 2>&1 </dev/null &); echo ok"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 157
    invoke-static {v2}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 158
    invoke-static {v3}, Lcom/x4d/magisk/ModuleManager;->deleteTree(Ljava/io/File;)V

    .line 159
    const-string v3, "ok"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 160
    const-string v0, "Couldn\'t copy the module into /data/adb/modules."

    goto/16 :goto_0

    .line 162
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Added \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" and started it."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0
.end method

.method private static isZip([B)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 166
    if-eqz p0, :cond_0

    array-length v2, p0

    const/4 v3, 0x4

    if-le v2, v3, :cond_0

    aget-byte v2, p0, v1

    const/16 v3, 0x50

    if-ne v2, v3, :cond_0

    aget-byte v2, p0, v0

    const/16 v3, 0x4b

    if-ne v2, v3, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public static list()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ModuleManager$Mod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v10, 0x7

    const/4 v9, 0x1

    const/4 v2, 0x0

    .line 58
    const-string v0, "for d in /data/adb/modules/*/; do [ -d \"$d\" ] || continue; i=${d%/}; i=${i##*/}; p=\"$d/module.prop\"; g() { grep -m1 \"^$1=\" \"$p\" 2>/dev/null | cut -d= -f2- | tr -d \'\\r\'; }; o=0; [ -f \"$d/disable\" ] && o=1; r=0; [ -f \"$d/remove\" ] && r=1; echo \"$i|$(g name)|$(g version)|$(g author)|$o|$r|$(g description)\"; done"

    .line 63
    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 64
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 65
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v1, v2

    :goto_0
    if-ge v1, v5, :cond_3

    aget-object v0, v4, v1

    .line 66
    const-string v6, "\\|"

    invoke-virtual {v0, v6, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 67
    array-length v0, v6

    if-lt v0, v10, :cond_0

    aget-object v0, v6, v2

    invoke-static {v0}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "x4d_watchdog"

    aget-object v7, v6, v2

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 65
    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 70
    :cond_1
    new-instance v7, Lcom/x4d/magisk/ModuleManager$Mod;

    invoke-direct {v7}, Lcom/x4d/magisk/ModuleManager$Mod;-><init>()V

    .line 71
    aget-object v0, v6, v2

    iput-object v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->id:Ljava/lang/String;

    .line 72
    aget-object v0, v6, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    aget-object v0, v6, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_2
    iput-object v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->name:Ljava/lang/String;

    .line 73
    const/4 v0, 0x2

    aget-object v0, v6, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->version:Ljava/lang/String;

    .line 74
    const/4 v0, 0x3

    aget-object v0, v6, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->author:Ljava/lang/String;

    .line 75
    const-string v0, "1"

    const/4 v8, 0x4

    aget-object v8, v6, v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->disabled:Z

    .line 76
    const-string v0, "1"

    const/4 v8, 0x5

    aget-object v8, v6, v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->removing:Z

    .line 77
    const/4 v0, 0x6

    aget-object v0, v6, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/x4d/magisk/ModuleManager$Mod;->desc:Ljava/lang/String;

    .line 78
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 72
    :cond_2
    aget-object v0, v6, v2

    goto :goto_2

    .line 80
    :cond_3
    new-instance v0, Lcom/x4d/magisk/ModuleManager$1;

    invoke-direct {v0}, Lcom/x4d/magisk/ModuleManager$1;-><init>()V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 86
    return-object v3
.end method

.method public static ok(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 49
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-gt v0, v1, :cond_0

    const-string v0, "[A-Za-z0-9._-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static propValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .prologue
    .line 333
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_1

    aget-object v3, v1, v0

    .line 334
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 335
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 336
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 339
    :goto_1
    return-object v0

    .line 333
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 339
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 343
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 344
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 345
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 347
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 348
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 350
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 351
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static remove(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 116
    invoke-static {p0}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    const-string v0, "Bad module id."

    .line 129
    :goto_0
    return-object v0

    .line 119
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/ModuleManager;->head(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 120
    if-eqz p1, :cond_1

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "rm -f \"$D/remove\"; echo ok"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 125
    :goto_1
    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 126
    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 127
    const-string v0, "Couldn\'t change that module."

    goto :goto_0

    .line 123
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "touch \"$D/remove\"; touch \"$D/disable\"; pkill -f \"$D/\" >/dev/null 2>&1; echo ok"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 129
    :cond_2
    if-eqz p1, :cond_3

    const-string v0, "Kept. Switch it on when you want it."

    goto :goto_0

    :cond_3
    const-string v0, "Stopped. It is deleted on the next reboot."

    goto :goto_0
.end method

.method public static root()Z
    .locals 1

    .prologue
    .line 53
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static setEnabled(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 96
    invoke-static {p0}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    const-string v0, "Bad module id."

    .line 111
    :goto_0
    return-object v0

    .line 99
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/ModuleManager;->head(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    if-eqz p1, :cond_1

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "rm -f \"$D/disable\"; if ! pgrep -f \"$D/\" >/dev/null 2>&1; then [ -f \"$D/service.sh\" ] && (nohup sh \"$D/service.sh\" >/dev/null 2>&1 </dev/null &); fi; echo ok"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    :goto_1
    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 108
    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 109
    const-string v0, "Couldn\'t change that module."

    goto :goto_0

    .line 105
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "touch \"$D/disable\"; pkill -f \"$D/\" >/dev/null 2>&1; echo ok"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 111
    :cond_2
    if-eqz p1, :cond_3

    const-string v0, "Module on and started. Reboot if it changes system files."

    goto :goto_0

    .line 112
    :cond_3
    const-string v0, "Module off and stopped. It stays off after a reboot."

    goto :goto_0
.end method

.method private static stageScripts(Ljava/util/List;Ljava/io/File;)Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ModuleManager$Picked;",
            ">;",
            "Ljava/io/File;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 234
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 235
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 236
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ModuleManager$Picked;

    .line 237
    iget-object v4, v0, Lcom/x4d/magisk/ModuleManager$Picked;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/x4d/magisk/ModuleManager;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 238
    new-instance v5, Ljava/lang/String;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleManager$Picked;->data:[B

    const-string v6, "UTF-8"

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v0, "\r\n"

    const-string v6, "\n"

    invoke-virtual {v5, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "\r"

    const-string v6, "\n"

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 243
    :cond_0
    const-string v0, "module.prop"

    invoke-interface {v9, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v11

    .line 244
    if-ltz v11, :cond_13

    .line 245
    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "id"

    invoke-static {v0, v2}, Lcom/x4d/magisk/ModuleManager;->propValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 247
    :goto_1
    invoke-static {v0}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 249
    const-string v0, "/data/adb/modules/([A-Za-z0-9._-]+)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    move v2, v3

    .line 250
    :goto_2
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    if-nez v1, :cond_2

    .line 251
    sget-object v0, Lcom/x4d/magisk/ModuleManager;->ROOT_FILES:Ljava/util/Set;

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 252
    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_12

    .line 254
    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 250
    :goto_3
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_2

    :cond_1
    move-object v1, v0

    .line 259
    :cond_2
    if-nez v1, :cond_11

    .line 260
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 261
    sget-object v4, Lcom/x4d/magisk/ModuleManager;->ROOT_FILES:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 262
    invoke-static {v0}, Lcom/x4d/magisk/ModuleManager;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 267
    :goto_4
    if-nez v0, :cond_10

    .line 268
    const-string v0, "custom_module"

    move-object v2, v0

    .line 270
    :goto_5
    invoke-static {v2}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "x4d_watchdog"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 271
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Couldn\'t work out a safe module id."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 273
    :cond_5
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 274
    new-instance v7, Ljava/io/File;

    const-string v0, "service.d"

    invoke-direct {v7, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 275
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 277
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move v4, v3

    move v5, v3

    .line 278
    :goto_6
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_9

    .line 279
    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 280
    sget-object v1, Lcom/x4d/magisk/ModuleManager;->ROOT_FILES:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 281
    new-instance v13, Ljava/io/File;

    if-eqz v3, :cond_8

    move-object v1, v6

    :goto_7
    invoke-direct {v13, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v13, v1}, Lcom/x4d/magisk/ModuleManager;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 282
    const-string v1, "service.sh"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "post-fs-data.sh"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    :cond_6
    move v1, v8

    .line 285
    :goto_8
    if-nez v3, :cond_7

    const-string v3, ".sh"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 286
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 278
    :cond_7
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    move v5, v1

    goto :goto_6

    :cond_8
    move-object v1, v7

    .line 281
    goto :goto_7

    .line 289
    :cond_9
    if-nez v5, :cond_c

    .line 290
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 291
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "No script (.sh) found in what you picked."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 293
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "#!/system/bin/sh\nMODDIR=${0%/*}\n"

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 294
    const-string v0, "until [ \"$(getprop sys.boot_completed)\" = \"1\" ]; do sleep 3; done\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 296
    const-string v4, "sh \"$MODDIR/service.d/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\" &\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 298
    :cond_b
    new-instance v0, Ljava/io/File;

    const-string v3, "service.sh"

    invoke-direct {v0, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleManager;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 300
    :cond_c
    if-gez v11, :cond_d

    .line 301
    new-instance v0, Ljava/io/File;

    const-string v1, "module.prop"

    invoke-direct {v0, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "id="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nname="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x5f

    const/16 v4, 0x20

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nversion=v1\nversionCode=1\nauthor=You\ndescription=Added with X4D Module Manager.\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleManager;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 304
    :cond_d
    invoke-virtual {v7}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v7}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_e

    .line 305
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 307
    :cond_e
    return-object v2

    :cond_f
    move v1, v5

    goto/16 :goto_8

    :cond_10
    move-object v2, v0

    goto/16 :goto_5

    :cond_11
    move-object v0, v1

    goto/16 :goto_4

    :cond_12
    move-object v0, v1

    goto/16 :goto_3

    :cond_13
    move-object v0, v1

    goto/16 :goto_1
.end method

.method private static stageZip([BLjava/io/File;)Ljava/lang/String;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 170
    new-instance v4, Ljava/io/File;

    const-string v0, "_raw"

    invoke-direct {v4, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 172
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    .line 173
    new-instance v6, Ljava/util/zip/ZipInputStream;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v6, v0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 175
    const-wide/16 v2, 0x0

    .line 177
    const/16 v0, 0x4000

    new-array v7, v0, [B

    move v0, v1

    .line 178
    :cond_0
    :goto_0
    invoke-virtual {v6}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 179
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    .line 180
    const-string v10, "META-INF/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    add-int/lit8 v0, v0, 0x1

    const/16 v10, 0x1388

    if-gt v0, v10, :cond_0

    .line 183
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v4, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 184
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    sget-object v12, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 187
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 188
    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 191
    :cond_1
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 192
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 194
    :goto_1
    invoke-virtual {v6, v7}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_3

    .line 195
    int-to-long v10, v9

    add-long/2addr v2, v10

    .line 196
    const-wide/32 v10, 0x4000000

    cmp-long v10, v2, v10

    if-lez v10, :cond_2

    .line 197
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 198
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Zip is too big."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 200
    :cond_2
    invoke-virtual {v8, v7, v1, v9}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 202
    :cond_3
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    goto :goto_0

    .line 204
    :cond_4
    invoke-virtual {v6}, Ljava/util/zip/ZipInputStream;->close()V

    .line 205
    const/4 v2, 0x0

    .line 206
    new-instance v0, Ljava/io/File;

    const-string v3, "module.prop"

    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    move-object v0, v4

    .line 219
    :cond_5
    :goto_2
    if-nez v0, :cond_8

    .line 220
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "No module.prop in this zip, so it isn\'t a module."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_6
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 210
    if-eqz v3, :cond_b

    .line 211
    array-length v4, v3

    :goto_3
    if-ge v1, v4, :cond_b

    aget-object v0, v3, v1

    .line 212
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_7

    new-instance v5, Ljava/io/File;

    const-string v6, "module.prop"

    invoke-direct {v5, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_5

    .line 211
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 222
    :cond_8
    new-instance v1, Ljava/io/File;

    const-string v2, "module.prop"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/x4d/magisk/ModuleManager;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-static {v1, v2}, Lcom/x4d/magisk/ModuleManager;->propValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-static {v1}, Lcom/x4d/magisk/ModuleManager;->ok(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 224
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "The module.prop has no valid id."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 226
    :cond_9
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 228
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Couldn\'t prepare the module."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 230
    :cond_a
    return-object v1

    :cond_b
    move-object v0, v2

    goto :goto_2
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 355
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 356
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 357
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 358
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 359
    return-void
.end method
