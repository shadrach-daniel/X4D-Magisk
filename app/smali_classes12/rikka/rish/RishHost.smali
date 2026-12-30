.class public Lrikka/rish/RishHost;
.super Ljava/lang/Object;
.source "RishHost.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RishHost"


# instance fields
.field private final args:[Ljava/lang/String;

.field private final dir:Ljava/lang/String;

.field private final env:[Ljava/lang/String;

.field private exitCode:I

.field private pid:I

.field private ptmx:I

.field private final stderr:I

.field private final stdin:I

.field private final stdout:I

.field private final tty:B


# direct methods
.method public static synthetic $r8$lambda$5LwlRH0d9EGympdFR6LRMW37V9w(Lrikka/rish/RishHost;)V
    .locals 0

    invoke-direct {p0}, Lrikka/rish/RishHost;->lambda$start$0()V

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;BLandroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    .line 63
    iput v0, p0, Lrikka/rish/RishHost;->exitCode:I

    .line 70
    iput-object p1, p0, Lrikka/rish/RishHost;->args:[Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lrikka/rish/RishHost;->env:[Ljava/lang/String;

    .line 72
    iput-object p3, p0, Lrikka/rish/RishHost;->dir:Ljava/lang/String;

    .line 73
    iput-byte p4, p0, Lrikka/rish/RishHost;->tty:B

    .line 74
    invoke-static {p5}, Lrikka/rish/RishHost;->detachFd(Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    iput p1, p0, Lrikka/rish/RishHost;->stdin:I

    .line 75
    invoke-static {p6}, Lrikka/rish/RishHost;->detachFd(Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    iput p1, p0, Lrikka/rish/RishHost;->stdout:I

    .line 76
    invoke-static {p7}, Lrikka/rish/RishHost;->detachFd(Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    iput p1, p0, Lrikka/rish/RishHost;->stderr:I

    return-void
.end method

.method private static createCBytesForString(Ljava/lang/String;)[B
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 38
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 39
    array-length v0, p0

    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [B

    .line 40
    array-length v2, p0

    const/4 v3, 0x0

    invoke-static {p0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 43
    aput-byte v3, v1, v0

    return-object v1
.end method

.method private static createCBytesForStringArray([Ljava/lang/String;)[B
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 17
    :cond_0
    array-length v0, p0

    new-array v1, v0, [[B

    const/4 v2, 0x0

    move v4, v0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 20
    aget-object v5, p0, v3

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    aput-object v5, v1, v3

    .line 21
    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 23
    :cond_1
    new-array p0, v4, [B

    move v3, v2

    move v4, v3

    :goto_1
    if-ge v3, v0, :cond_2

    .line 25
    aget-object v5, v1, v3

    .line 26
    array-length v6, v5

    invoke-static {v5, v2, p0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 27
    array-length v5, v5

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-object p0
.end method

.method private static detachFd(Landroid/os/ParcelFileDescriptor;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 51
    :cond_0
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p0

    return p0
.end method

.method private synthetic lambda$start$0()V
    .locals 1

    .line 99
    iget v0, p0, Lrikka/rish/RishHost;->pid:I

    invoke-static {v0}, Lrikka/rish/RishHost;->waitFor(I)I

    move-result v0

    iput v0, p0, Lrikka/rish/RishHost;->exitCode:I

    return-void
.end method

.method private static native setWindowSize(IJ)V
.end method

.method private static native start([BI[BI[BBIII)[I
.end method

.method private static native waitFor(I)I
.end method


# virtual methods
.method public getExitCode()I
    .locals 0

    .line 107
    iget p0, p0, Lrikka/rish/RishHost;->exitCode:I

    return p0
.end method

.method public getPid()I
    .locals 0

    .line 103
    iget p0, p0, Lrikka/rish/RishHost;->pid:I

    return p0
.end method

.method public setWindowSize(J)V
    .locals 2

    .line 111
    const-string v0, "RishHost"

    const-string v1, "setWindowSize"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget p0, p0, Lrikka/rish/RishHost;->ptmx:I

    invoke-static {p0, p1, p2}, Lrikka/rish/RishHost;->setWindowSize(IJ)V

    return-void
.end method

.method public start()V
    .locals 10

    .line 83
    const-string v0, "RishHost"

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    iget-object v0, p0, Lrikka/rish/RishHost;->args:[Ljava/lang/String;

    invoke-static {v0}, Lrikka/rish/RishHost;->createCBytesForStringArray([Ljava/lang/String;)[B

    move-result-object v1

    .line 87
    iget-object v0, p0, Lrikka/rish/RishHost;->env:[Ljava/lang/String;

    invoke-static {v0}, Lrikka/rish/RishHost;->createCBytesForStringArray([Ljava/lang/String;)[B

    move-result-object v3

    .line 88
    iget-object v0, p0, Lrikka/rish/RishHost;->dir:Ljava/lang/String;

    invoke-static {v0}, Lrikka/rish/RishHost;->createCBytesForString(Ljava/lang/String;)[B

    move-result-object v5

    .line 90
    iget-object v0, p0, Lrikka/rish/RishHost;->args:[Ljava/lang/String;

    array-length v2, v0

    .line 92
    iget-object v0, p0, Lrikka/rish/RishHost;->env:[Ljava/lang/String;

    if-eqz v0, :cond_0

    array-length v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    move v4, v0

    iget-byte v6, p0, Lrikka/rish/RishHost;->tty:B

    iget v7, p0, Lrikka/rish/RishHost;->stdin:I

    iget v8, p0, Lrikka/rish/RishHost;->stdout:I

    iget v9, p0, Lrikka/rish/RishHost;->stderr:I

    .line 90
    invoke-static/range {v1 .. v9}, Lrikka/rish/RishHost;->start([BI[BI[BBIII)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 96
    aget v1, v0, v1

    iput v1, p0, Lrikka/rish/RishHost;->pid:I

    const/4 v1, 0x1

    .line 97
    aget v0, v0, v1

    iput v0, p0, Lrikka/rish/RishHost;->ptmx:I

    .line 99
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lrikka/rish/RishHost$0;

    invoke-direct {v1, p0}, Lrikka/rish/RishHost$0;-><init>(Lrikka/rish/RishHost;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
