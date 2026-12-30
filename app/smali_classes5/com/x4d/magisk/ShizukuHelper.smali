.class public final Lcom/x4d/magisk/ShizukuHelper;
.super Ljava/lang/Object;
.source "ShizukuHelper.java"


# static fields
.field public static final NOT_RUNNING:I = 0x0

.field public static final NO_PERMISSION:I = 0x1

.field public static final READY:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static exec(Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x3

    const/4 v6, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    .line 32
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->viaRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 42
    :goto_0
    return-object v0

    .line 33
    :cond_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->shizukuState()I

    move-result v0

    if-eq v0, v5, :cond_1

    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 34
    :cond_1
    const-class v0, Lrikka/shizuku/Shizuku;

    const-string v1, "newProcess"

    new-array v2, v7, [Ljava/lang/Class;

    const-class v3, [Ljava/lang/String;

    aput-object v3, v2, v6

    const-class v3, [Ljava/lang/String;

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 35
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 36
    new-array v1, v7, [Ljava/lang/Object;

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "sh"

    aput-object v3, v2, v6

    const-string v3, "-c"

    aput-object v3, v2, v4

    aput-object p0, v2, v5

    aput-object v2, v1, v6

    aput-object v8, v1, v4

    aput-object v8, v1, v5

    invoke-virtual {v0, v8, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Process;

    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 38
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 40
    :goto_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 41
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static execCount(Ljava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 45
    .line 46
    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    move v0, v2

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v2, v3, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_1
    return v0
.end method

.method public static openShizuku(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 28
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/AdbActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 29
    const/4 v0, 0x1

    return v0
.end method

.method public static requestPermission()V
    .locals 1

    .prologue
    .line 25
    const/16 v0, 0x3e9

    :try_start_0
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    :goto_0
    return-void

    .line 25
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static shizukuState()I
    .locals 1

    .prologue
    .line 15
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

    .line 17
    :goto_0
    return v0

    .line 15
    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 16
    :catch_0
    move-exception v0

    .line 17
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static state()I
    .locals 3

    .prologue
    const/4 v1, 0x2

    .line 20
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->shizukuState()I

    move-result v0

    .line 21
    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    return v0
.end method

.method public static viaRoot()Z
    .locals 2

    .prologue
    .line 23
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->shizukuState()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/x4d/magisk/RootShell;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
