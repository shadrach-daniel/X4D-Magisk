.class public Lcom/x4d/magisk/X4dShizukuProvider;
.super Lrikka/shizuku/ShizukuProvider;
.source "X4dShizukuProvider.java"


# static fields
.field private static final BINDER:Ljava/lang/String; = "moe.shizuku.privileged.api.intent.extra.BINDER"

.field private static final TOKEN:Ljava/lang/String; = "shizuku:user-service-arg-token"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lrikka/shizuku/ShizukuProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 4

    const-string v0, "sendBinder"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/X4dBridge;->auto(Landroid/content/Context;)V

    .line 15
    :cond_0
    const-string v0, "moe.shizuku.privileged.api.intent.extra.BINDER"

    const-string v1, "shizuku:user-service-arg-token"

    if-eqz p3, :cond_4

    const-string v2, "sendUserService"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 p0, 0x0

    .line 17
    :try_start_0
    const-class p1, Lmoe/shizuku/api/BinderContainer;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 18
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 19
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Lmoe/shizuku/api/BinderContainer;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 20
    iget-object p3, p2, Lmoe/shizuku/api/BinderContainer;->binder:Landroid/os/IBinder;

    if-eqz p3, :cond_3

    const/4 p3, 0x0

    :goto_0
    const/16 v2, 0x32

    if-ge p3, v2, :cond_1

    .line 21
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v2

    if-nez v2, :cond_1

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 22
    :cond_1
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result p3

    if-nez p3, :cond_2

    return-object p0

    .line 23
    :cond_2
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 24
    invoke-virtual {p3, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    iget-object p1, p2, Lmoe/shizuku/api/BinderContainer;->binder:Landroid/os/IBinder;

    invoke-static {p1, p3}, Lrikka/shizuku/Shizuku;->attachUserService(Landroid/os/IBinder;Landroid/os/Bundle;)V

    .line 26
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 27
    new-instance p2, Lmoe/shizuku/api/BinderContainer;

    invoke-static {}, Lrikka/shizuku/Shizuku;->getBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-direct {p2, p3}, Lmoe/shizuku/api/BinderContainer;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_3
    return-object p0

    .line 15
    :cond_4
    invoke-super {p0, p1, p2, p3}, Lrikka/shizuku/ShizukuProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
