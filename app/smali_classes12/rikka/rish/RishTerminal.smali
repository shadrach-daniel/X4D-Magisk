.class public Lrikka/rish/RishTerminal;
.super Ljava/lang/Object;
.source "RishTerminal.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RishTerminal"


# instance fields
.field private final argv:[Ljava/lang/String;

.field private exitCode:I

.field private stderr:[Ljava/io/FileDescriptor;

.field private stdin:[Ljava/io/FileDescriptor;

.field private stdout:[Ljava/io/FileDescriptor;

.field private final tty:B

.field private ttyFd:I


# direct methods
.method public static synthetic $r8$lambda$Jb-5GKw2TrarzzzZszQ-q_2eavg(Lrikka/rish/RishTerminal;)V
    .locals 0

    invoke-direct {p0}, Lrikka/rish/RishTerminal;->lambda$start$0()V

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Lrikka/rish/RishTerminal;->ttyFd:I

    .line 42
    iput-object p1, p0, Lrikka/rish/RishTerminal;->argv:[Ljava/lang/String;

    .line 43
    invoke-static {}, Lrikka/rish/RishTerminal;->prepare()B

    move-result p1

    iput-byte p1, p0, Lrikka/rish/RishTerminal;->tty:B

    .line 45
    invoke-direct {p0}, Lrikka/rish/RishTerminal;->createHost()V

    return-void
.end method

.method public static closeFd([Ljava/io/FileDescriptor;I)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 30
    :cond_0
    aget-object p0, p0, p1

    invoke-static {p0}, Lrikka/rish/FileDescriptors;->closeSilently(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method private createHost()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 49
    const-string v0, "RishTerminal"

    const-string v1, "createHost"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 51
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 53
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 54
    invoke-static {}, Ljava/lang/System;->getenv()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 55
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 57
    new-array v4, v3, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 59
    new-instance v4, Ljava/io/File;

    const-string v5, ""

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 62
    :try_start_0
    invoke-static {}, Lrikka/rish/RishConfig;->getInterfaceToken()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 63
    iget-byte v6, p0, Lrikka/rish/RishTerminal;->tty:B

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeByte(B)V

    .line 64
    invoke-static {}, Landroid/system/Os;->pipe()[Ljava/io/FileDescriptor;

    move-result-object v6

    iput-object v6, p0, Lrikka/rish/RishTerminal;->stdin:[Ljava/io/FileDescriptor;

    .line 65
    aget-object v6, v6, v3

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeFileDescriptor(Ljava/io/FileDescriptor;)V

    .line 66
    invoke-static {}, Landroid/system/Os;->pipe()[Ljava/io/FileDescriptor;

    move-result-object v6

    iput-object v6, p0, Lrikka/rish/RishTerminal;->stdout:[Ljava/io/FileDescriptor;

    .line 67
    aget-object v6, v6, v5

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeFileDescriptor(Ljava/io/FileDescriptor;)V

    .line 68
    iget-byte v6, p0, Lrikka/rish/RishTerminal;->tty:B

    and-int/lit8 v6, v6, 0x4

    if-nez v6, :cond_1

    .line 69
    invoke-static {}, Landroid/system/Os;->pipe()[Ljava/io/FileDescriptor;

    move-result-object v6

    iput-object v6, p0, Lrikka/rish/RishTerminal;->stderr:[Ljava/io/FileDescriptor;

    .line 70
    aget-object v6, v6, v5

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeFileDescriptor(Ljava/io/FileDescriptor;)V

    .line 72
    :cond_1
    iget-object v6, p0, Lrikka/rish/RishTerminal;->argv:[Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    invoke-static {}, Lrikka/rish/RishConfig;->getBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v3}, Lrikka/rish/RishConfig;->getTransactionCode(I)I

    move-result v4

    invoke-interface {v2, v4, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 76
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 79
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 81
    iget-object v0, p0, Lrikka/rish/RishTerminal;->stdin:[Ljava/io/FileDescriptor;

    invoke-static {v0, v3}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    .line 82
    iget-object v0, p0, Lrikka/rish/RishTerminal;->stdout:[Ljava/io/FileDescriptor;

    invoke-static {v0, v5}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    .line 83
    iget-object p0, p0, Lrikka/rish/RishTerminal;->stderr:[Ljava/io/FileDescriptor;

    invoke-static {p0, v5}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    return-void

    :catchall_0
    move-exception v2

    .line 78
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 79
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 81
    iget-object v0, p0, Lrikka/rish/RishTerminal;->stdin:[Ljava/io/FileDescriptor;

    invoke-static {v0, v3}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    .line 82
    iget-object v0, p0, Lrikka/rish/RishTerminal;->stdout:[Ljava/io/FileDescriptor;

    invoke-static {v0, v5}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    .line 83
    iget-object p0, p0, Lrikka/rish/RishTerminal;->stderr:[Ljava/io/FileDescriptor;

    invoke-static {p0, v5}, Lrikka/rish/RishTerminal;->closeFd([Ljava/io/FileDescriptor;I)V

    .line 84
    throw v2
.end method

.method public static getFd([Ljava/io/FileDescriptor;I)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 23
    :cond_0
    aget-object p0, p0, p1

    invoke-static {p0}, Lrikka/rish/FileDescriptors;->getFd(Ljava/io/FileDescriptor;)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$start$0()V
    .locals 4

    .line 95
    :goto_0
    const-string v0, "waitForWindowSizeChange"

    const-string v1, "RishTerminal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    :try_start_0
    iget v0, p0, Lrikka/rish/RishTerminal;->ttyFd:I

    invoke-static {v0}, Lrikka/rish/RishTerminal;->waitForWindowSizeChange(I)J

    move-result-wide v2

    .line 99
    invoke-direct {p0, v2, v3}, Lrikka/rish/RishTerminal;->setWindowSize(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 101
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private static native prepare()B
.end method

.method private requestExitCode()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 126
    const-string p0, "RishTerminal"

    const-string v0, "requestExitCode"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p0

    .line 129
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 132
    :try_start_0
    invoke-static {}, Lrikka/rish/RishConfig;->getInterfaceToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 133
    invoke-static {}, Lrikka/rish/RishConfig;->getBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Lrikka/rish/RishConfig;->getTransactionCode(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, p0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 134
    invoke-virtual {v0}, Landroid/os/Parcel;->readException()V

    .line 135
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    .line 138
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v1

    :catchall_0
    move-exception v1

    .line 137
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    .line 138
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 139
    throw v1
.end method

.method private setWindowSize(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 109
    const-string p0, "RishTerminal"

    const-string v0, "setWindowSize"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p0

    .line 112
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 115
    :try_start_0
    invoke-static {}, Lrikka/rish/RishConfig;->getInterfaceToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    .line 117
    invoke-static {}, Lrikka/rish/RishConfig;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p2}, Lrikka/rish/RishConfig;->getTransactionCode(I)I

    move-result p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {p1, p2, p0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 118
    invoke-virtual {v0}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    .line 121
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p1

    .line 120
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    .line 121
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 122
    throw p1
.end method

.method private static native start(BIII)I
.end method

.method private static native waitForProcessExit()V
.end method

.method private static native waitForWindowSizeChange(I)J
.end method


# virtual methods
.method public getExitCode()I
    .locals 0

    .line 156
    iget p0, p0, Lrikka/rish/RishTerminal;->exitCode:I

    return p0
.end method

.method public start()V
    .locals 5

    .line 88
    const-string v0, "RishTerminal"

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-byte v0, p0, Lrikka/rish/RishTerminal;->tty:B

    iget-object v1, p0, Lrikka/rish/RishTerminal;->stdin:[Ljava/io/FileDescriptor;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lrikka/rish/RishTerminal;->getFd([Ljava/io/FileDescriptor;I)I

    move-result v1

    iget-object v2, p0, Lrikka/rish/RishTerminal;->stdout:[Ljava/io/FileDescriptor;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lrikka/rish/RishTerminal;->getFd([Ljava/io/FileDescriptor;I)I

    move-result v2

    iget-object v4, p0, Lrikka/rish/RishTerminal;->stdout:[Ljava/io/FileDescriptor;

    invoke-static {v4, v3}, Lrikka/rish/RishTerminal;->getFd([Ljava/io/FileDescriptor;I)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lrikka/rish/RishTerminal;->start(BIII)I

    move-result v0

    iput v0, p0, Lrikka/rish/RishTerminal;->ttyFd:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 93
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lrikka/rish/RishTerminal$0;

    invoke-direct {v1, p0}, Lrikka/rish/RishTerminal$0;-><init>(Lrikka/rish/RishTerminal;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 104
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public waitFor()I
    .locals 2

    .line 143
    const-string v0, "waitFor"

    const-string v1, "RishTerminal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {}, Lrikka/rish/RishTerminal;->waitForProcessExit()V

    .line 147
    :try_start_0
    invoke-direct {p0}, Lrikka/rish/RishTerminal;->requestExitCode()I

    move-result v0

    iput v0, p0, Lrikka/rish/RishTerminal;->exitCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 149
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 150
    iput v0, p0, Lrikka/rish/RishTerminal;->exitCode:I

    return v0
.end method
