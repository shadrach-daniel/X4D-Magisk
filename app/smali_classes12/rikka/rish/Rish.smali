.class public Lrikka/rish/Rish;
.super Ljava/lang/Object;
.source "Rish.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RISH"


# direct methods
.method public static synthetic $r8$lambda$7O_uU57OxewbHzVMPxIlt0AmsUw(Lrikka/rish/Rish;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lrikka/rish/Rish;->lambda$startShell$0([Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$startShell$0([Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 17
    invoke-direct {p0, p1, v0}, Lrikka/rish/Rish;->startShell([Ljava/lang/String;Z)V

    return-void
.end method

.method private startShell([Ljava/lang/String;)V
    .locals 0

    .line 26
    :try_start_0
    new-instance p0, Lrikka/rish/RishTerminal;

    invoke-direct {p0, p1}, Lrikka/rish/RishTerminal;-><init>([Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0}, Lrikka/rish/RishTerminal;->start()V

    .line 28
    invoke-virtual {p0}, Lrikka/rish/RishTerminal;->waitFor()I

    move-result p0

    .line 29
    invoke-static {p0}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 31
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 32
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    const/4 p0, 0x1

    .line 33
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method private startShell([Ljava/lang/String;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 17
    new-instance p2, Lrikka/rish/Rish$0;

    invoke-direct {p2, p0, p1}, Lrikka/rish/Rish$0;-><init>(Lrikka/rish/Rish;[Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lrikka/rish/Rish;->requestPermission(Ljava/lang/Runnable;)V

    return-void

    .line 21
    :cond_0
    invoke-direct {p0, p1}, Lrikka/rish/Rish;->startShell([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public requestPermission(Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method public start([Ljava/lang/String;)V
    .locals 3

    .line 39
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "args: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RISH"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0}, Lrikka/rish/Rish;->startShell([Ljava/lang/String;Z)V

    return-void
.end method
