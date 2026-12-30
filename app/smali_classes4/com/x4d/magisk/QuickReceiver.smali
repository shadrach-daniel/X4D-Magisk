.class public Lcom/x4d/magisk/QuickReceiver;
.super Landroid/content/BroadcastReceiver;
.source "QuickReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    .line 11
    if-eqz p2, :cond_0

    const-string v0, "k"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 12
    :goto_0
    invoke-virtual {p0}, Lcom/x4d/magisk/QuickReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v1

    .line 13
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/x4d/magisk/QuickReceiver$1;

    invoke-direct {v3, p0, v0, p1, v1}, Lcom/x4d/magisk/QuickReceiver$1;-><init>(Lcom/x4d/magisk/QuickReceiver;Ljava/lang/String;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 28
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 29
    return-void

    .line 11
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
