.class public Lmoe/shizuku/manager/shell/Shell;
.super Lrikka/rish/Rish;
.source "Shell.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lrikka/rish/Rish;-><init>()V

    return-void
.end method

.method static synthetic lambda$main$0([Ljava/lang/String;)V
    .locals 4

    .line 45
    invoke-static {}, Lrikka/shizuku/Shizuku;->getVersion()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    .line 47
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Rish requires server 12 (running "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 48
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    const/4 v0, 0x1

    .line 49
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 51
    :cond_0
    new-instance v0, Lmoe/shizuku/manager/shell/Shell;

    invoke-direct {v0}, Lmoe/shizuku/manager/shell/Shell;-><init>()V

    invoke-virtual {v0, p0}, Lmoe/shizuku/manager/shell/Shell;->start([Ljava/lang/String;)V

    return-void
.end method

.method public static main([Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 1

    .line 42
    const-string p3, "moe.shizuku.server.IShizukuService"

    const/16 v0, 0x7530

    invoke-static {p2, p3, v0}, Lrikka/rish/RishConfig;->init(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 43
    invoke-static {p2, p1}, Lrikka/shizuku/Shizuku;->onBinderReceived(Landroid/os/IBinder;Ljava/lang/String;)V

    .line 44
    new-instance p1, Lmoe/shizuku/manager/shell/Shell$0;

    invoke-direct {p1, p0}, Lmoe/shizuku/manager/shell/Shell$0;-><init>([Ljava/lang/String;)V

    invoke-static {p1}, Lrikka/shizuku/Shizuku;->addBinderReceivedListenerSticky(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)V

    return-void
.end method


# virtual methods
.method public requestPermission(Ljava/lang/Runnable;)V
    .locals 1

    .line 16
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result v0

    if-nez v0, :cond_0

    .line 17
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 18
    :cond_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->shouldShowRequestPermissionRationale()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 19
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string p1, "Permission denied"

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 20
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    const/4 p0, 0x1

    .line 21
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void

    .line 23
    :cond_1
    new-instance v0, Lmoe/shizuku/manager/shell/Shell$1;

    invoke-direct {v0, p0, p1}, Lmoe/shizuku/manager/shell/Shell$1;-><init>(Lmoe/shizuku/manager/shell/Shell;Ljava/lang/Runnable;)V

    invoke-static {v0}, Lrikka/shizuku/Shizuku;->addRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V

    const/4 p0, 0x0

    .line 37
    invoke-static {p0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V

    return-void
.end method
