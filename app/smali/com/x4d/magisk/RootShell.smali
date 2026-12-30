.class public final Lcom/x4d/magisk/RootShell;
.super Ljava/lang/Object;
.source "RootShell.java"


# static fields
.field private static volatile checkedAt:J

.field private static volatile probing:Z

.field private static volatile state:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 8
    sput v2, Lcom/x4d/magisk/RootShell;->state:I

    .line 9
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/x4d/magisk/RootShell;->checkedAt:J

    .line 10
    sput-boolean v2, Lcom/x4d/magisk/RootShell;->probing:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .prologue
    .line 7
    sput p0, Lcom/x4d/magisk/RootShell;->state:I

    return p0
.end method

.method static synthetic access$102(J)J
    .locals 0

    .prologue
    .line 7
    sput-wide p0, Lcom/x4d/magisk/RootShell;->checkedAt:J

    return-wide p0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .prologue
    .line 7
    sput-boolean p0, Lcom/x4d/magisk/RootShell;->probing:Z

    return p0
.end method

.method public static probeAsync()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 20
    sget v0, Lcom/x4d/magisk/RootShell;->state:I

    if-eq v0, v4, :cond_1

    sget-boolean v0, Lcom/x4d/magisk/RootShell;->probing:Z

    if-nez v0, :cond_1

    .line 21
    sget v0, Lcom/x4d/magisk/RootShell;->state:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/x4d/magisk/RootShell;->checkedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 22
    :cond_0
    sput-boolean v4, Lcom/x4d/magisk/RootShell;->probing:Z

    .line 23
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/RootShell$1;

    invoke-direct {v1}, Lcom/x4d/magisk/RootShell$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 34
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 37
    :cond_1
    return-void
.end method

.method public static probeBlocking()Z
    .locals 4

    .prologue
    const/4 v2, -0x1

    const/4 v0, 0x1

    .line 41
    :try_start_0
    const-string v1, "id"

    invoke-static {v1}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "uid=0"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    :goto_0
    sput v1, Lcom/x4d/magisk/RootShell;->state:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/x4d/magisk/RootShell;->checkedAt:J

    .line 46
    sget v1, Lcom/x4d/magisk/RootShell;->state:I

    if-ne v1, v0, :cond_1

    :goto_2
    return v0

    :cond_0
    move v1, v2

    .line 41
    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    .line 43
    sput v2, Lcom/x4d/magisk/RootShell;->state:I

    goto :goto_1

    .line 46
    :cond_1
    const/4 v0, 0x0

    goto :goto_2
.end method

.method public static ready()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 16
    sget v1, Lcom/x4d/magisk/RootShell;->state:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static run(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 50
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "su"

    aput-object v2, v1, v4

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 54
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 55
    if-eqz v3, :cond_0

    .line 56
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
