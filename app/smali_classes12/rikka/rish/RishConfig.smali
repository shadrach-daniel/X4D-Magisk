.class public Lrikka/rish/RishConfig;
.super Ljava/lang/Object;
.source "RishConfig.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RISHConfig"

.field static final TRANSACTION_createHost:I = 0x0

.field static final TRANSACTION_getExitCode:I = 0x2

.field static final TRANSACTION_setWindowSize:I = 0x1

.field private static binder:Landroid/os/IBinder;

.field private static interfaceToken:Ljava/lang/String;

.field private static libraryPath:Ljava/lang/String;

.field private static transactionCodeStart:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getBinder()Landroid/os/IBinder;
    .locals 1

    .line 21
    sget-object v0, Lrikka/rish/RishConfig;->binder:Landroid/os/IBinder;

    return-object v0
.end method

.method static getInterfaceToken()Ljava/lang/String;
    .locals 1

    .line 25
    sget-object v0, Lrikka/rish/RishConfig;->interfaceToken:Ljava/lang/String;

    return-object v0
.end method

.method static getTransactionCode(I)I
    .locals 1

    .line 29
    sget v0, Lrikka/rish/RishConfig;->transactionCodeStart:I

    add-int/2addr v0, p0

    return v0
.end method

.method public static init(Landroid/os/IBinder;Ljava/lang/String;I)V
    .locals 3

    .line 53
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init (client) "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RISHConfig"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    sput-object p0, Lrikka/rish/RishConfig;->binder:Landroid/os/IBinder;

    .line 55
    sput-object p1, Lrikka/rish/RishConfig;->interfaceToken:Ljava/lang/String;

    .line 56
    sput p2, Lrikka/rish/RishConfig;->transactionCodeStart:I

    .line 57
    invoke-static {}, Lrikka/rish/RishConfig;->loadLibrary()V

    return-void
.end method

.method public static init(Ljava/lang/String;I)V
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init (server) "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RISHConfig"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    sput-object p0, Lrikka/rish/RishConfig;->interfaceToken:Ljava/lang/String;

    .line 48
    sput p1, Lrikka/rish/RishConfig;->transactionCodeStart:I

    .line 49
    invoke-static {}, Lrikka/rish/RishConfig;->loadLibrary()V

    return-void
.end method

.method private static loadLibrary()V
    .locals 2

    .line 38
    sget-object v0, Lrikka/rish/RishConfig;->libraryPath:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 39
    const-string v0, "rish"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void

    .line 41
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/librish.so"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->load(Ljava/lang/String;)V

    return-void
.end method

.method public static setLibraryPath(Ljava/lang/String;)V
    .locals 0

    .line 33
    sput-object p0, Lrikka/rish/RishConfig;->libraryPath:Ljava/lang/String;

    return-void
.end method
