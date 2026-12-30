.class public final Lcom/x4d/magisk/ModuleInstaller;
.super Ljava/lang/Object;
.source "ModuleInstaller.java"


# static fields
.field public static final DIR:Ljava/lang/String; = "/data/adb/modules/x4d_watchdog"

.field private static final FILES:[Ljava/lang/String;

.field private static volatile checkedAt:J

.field private static volatile installedVer:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 13
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "module.prop"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "service.sh"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "watchdog.sh"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "uninstall.sh"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "games.txt"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/ModuleInstaller;->FILES:[Ljava/lang/String;

    .line 14
    const/4 v0, -0x2

    sput v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    .line 15
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/x4d/magisk/ModuleInstaller;->checkedAt:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .prologue
    .line 11
    sput p0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    return p0
.end method

.method private static bundledVersion(Landroid/content/Context;)I
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 22
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "module/module.prop"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 23
    const/16 v2, 0x800

    new-array v2, v2, [B

    .line 24
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 25
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 26
    new-instance v1, Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    const-string v5, "UTF-8"

    invoke-direct {v1, v2, v4, v3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    .line 27
    const-string v5, "versionCode="

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 28
    const/16 v1, 0xc

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 33
    :cond_0
    :goto_1
    return v0

    .line 26
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 32
    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method private static ensureRoot()Z
    .locals 1

    .prologue
    .line 106
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    const/4 v0, 0x1

    .line 109
    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    move-result v0

    goto :goto_0
.end method

.method public static install(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 113
    invoke-static {}, Lcom/x4d/magisk/ModuleInstaller;->ensureRoot()Z

    move-result v0

    if-nez v0, :cond_0

    .line 114
    const-string v0, "Root wasn\'t granted. Allow X4D Magisk in your root manager, then try again."

    .line 124
    :goto_0
    return-object v0

    .line 116
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/ModuleInstaller;->stage(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mkdir -p /data/adb/modules/x4d_watchdog\nfor f in module.prop service.sh watchdog.sh uninstall.sh; do cp -f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/$f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/$f; done\n[ -f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/games.txt ] || cp -f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/games.txt "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/games.txt\nchmod 0755 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/service.sh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/watchdog.sh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/uninstall.sh\nchmod 0644 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/module.prop "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/games.txt\necho debug.graphics.game_default_frame_rate.disabled=true > /data/adb/modules/x4d_watchdog/system.prop\nchmod 0644 /data/adb/modules/x4d_watchdog/system.prop\nchown -R 0:0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>/dev/null\nrestorecon -R "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>/dev/null\nrm -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/disable "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/remove\nOLD=$(cat /data/adb/x4d_state/pid 2>/dev/null); [ -n \"$OLD\" ] && kill $OLD 2>/dev/null\nnohup sh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/watchdog.sh >/dev/null 2>&1 &\nsleep 1\n[ -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/adb/modules/x4d_watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/module.prop ] && echo INSTALLED_OK\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 118
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/x4d/magisk/ModuleInstaller;->checkedAt:J

    .line 119
    const-string v1, "INSTALLED_OK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    invoke-static {p0}, Lcom/x4d/magisk/ModuleInstaller;->bundledVersion(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    .line 121
    invoke-static {p0}, Lcom/x4d/magisk/ModuleLink;->export(Landroid/content/Context;)V

    .line 122
    const-string v0, "Boot module installed and running. It also starts on every boot."

    goto/16 :goto_0

    .line 124
    :cond_1
    const-string v0, "Install failed. Your root manager may be blocking /data/adb."

    goto/16 :goto_0
.end method

.method public static isInstalled()Z
    .locals 1

    .prologue
    .line 54
    sget v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static label(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 38
    invoke-static {p0}, Lcom/x4d/magisk/ModuleLink;->alive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    const-string v0, "Running"

    .line 50
    :goto_0
    return-object v0

    .line 41
    :cond_0
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-nez v0, :cond_1

    .line 42
    const-string v0, "Root needed"

    goto :goto_0

    .line 44
    :cond_1
    sget v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_2

    .line 45
    const-string v0, "Checking\u2026"

    goto :goto_0

    .line 47
    :cond_2
    sget v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 48
    const-string v0, "Not installed"

    goto :goto_0

    .line 50
    :cond_3
    sget v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    invoke-static {p0}, Lcom/x4d/magisk/ModuleInstaller;->bundledVersion(Landroid/content/Context;)I

    move-result v1

    if-ge v0, v1, :cond_4

    const-string v0, "Update available"

    goto :goto_0

    :cond_4
    const-string v0, "Installed"

    goto :goto_0
.end method

.method public static refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4

    .prologue
    .line 58
    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/x4d/magisk/ModuleInstaller;->checkedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f40

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/x4d/magisk/ModuleInstaller;->checkedAt:J

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/ModuleInstaller$1;

    invoke-direct {v1, p1}, Lcom/x4d/magisk/ModuleInstaller$1;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 76
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 78
    :cond_0
    return-void
.end method

.method public static remove(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 128
    invoke-static {}, Lcom/x4d/magisk/ModuleInstaller;->ensureRoot()Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    const-string v0, "Root wasn\'t granted. Allow X4D Magisk in your root manager, then try again."

    .line 137
    :goto_0
    return-object v0

    .line 131
    :cond_0
    const-string v0, "[ -f /data/adb/modules/x4d_watchdog/uninstall.sh ] && sh /data/adb/modules/x4d_watchdog/uninstall.sh\nrm -rf /data/adb/modules/x4d_watchdog /data/adb/x4d_state\n[ -d /data/adb/modules/x4d_watchdog ] || echo REMOVED_OK\n"

    invoke-static {v0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/x4d/magisk/ModuleInstaller;->checkedAt:J

    .line 133
    const-string v1, "REMOVED_OK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 134
    const/4 v0, -0x1

    sput v0, Lcom/x4d/magisk/ModuleInstaller;->installedVer:I

    .line 135
    const-string v0, "Boot module removed. Everything was restored."

    goto :goto_0

    .line 137
    :cond_1
    const-string v0, "Couldn\'t remove the module."

    goto :goto_0
.end method

.method private static stage(Landroid/content/Context;)Ljava/io/File;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 81
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "module"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 83
    sget-object v3, Lcom/x4d/magisk/ModuleInstaller;->FILES:[Ljava/lang/String;

    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_1

    aget-object v5, v3, v0

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "module/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 85
    new-instance v7, Ljava/io/FileOutputStream;

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 86
    const/16 v5, 0x1000

    new-array v5, v5, [B

    .line 88
    :goto_1
    invoke-virtual {v6, v5}, Ljava/io/InputStream;->read([B)I

    move-result v8

    .line 89
    if-gtz v8, :cond_0

    .line 94
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 95
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 83
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {v7, v5, v1, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 97
    :cond_1
    invoke-virtual {v2, v9, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 98
    invoke-virtual {v2, v9, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 99
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_2
    if-ge v0, v4, :cond_2

    aget-object v5, v3, v0

    .line 100
    invoke-virtual {v5, v9, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 99
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 102
    :cond_2
    return-object v2
.end method
