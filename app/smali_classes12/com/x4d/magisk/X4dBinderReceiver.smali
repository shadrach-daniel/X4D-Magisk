.class public Lcom/x4d/magisk/X4dBinderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "X4dBinderReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 15
    const-string v0, "rikka.shizuku.intent.action.REQUEST_BINDER"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 16
    const-string v0, "data"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 17
    :cond_0
    const-string v0, "binder"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_2

    :cond_1
    return-void

    .line 19
    :cond_2
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dBinderReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    .line 20
    new-instance v1, Lcom/x4d/magisk/X4dBinderReceiver$1;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/x4d/magisk/X4dBinderReceiver$1;-><init>(Lcom/x4d/magisk/X4dBinderReceiver;Landroid/content/Context;Landroid/os/IBinder;Landroid/content/BroadcastReceiver$PendingResult;)V

    .line 35
    invoke-virtual {v1}, Lcom/x4d/magisk/X4dBinderReceiver$1;->start()V

    return-void
.end method
