.class Lcom/x4d/magisk/QuickReceiver$1;
.super Ljava/lang/Object;
.source "QuickReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/QuickReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/QuickReceiver;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$k:Ljava/lang/String;

.field final synthetic val$pr:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/QuickReceiver;Ljava/lang/String;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 13
    iput-object p1, p0, Lcom/x4d/magisk/QuickReceiver$1;->this$0:Lcom/x4d/magisk/QuickReceiver;

    iput-object p2, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$k:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 16
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$k:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v0, "refresh"

    iget-object v1, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 17
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$k:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/QuickActions;->run(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/QuickWidgets;->refreshAll(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_3

    .line 25
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 27
    :goto_1
    return-void

    .line 19
    :catch_0
    move-exception v0

    .line 22
    :try_start_2
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/QuickWidgets;->refreshAll(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 25
    :goto_2
    iget-object v0, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    goto :goto_1

    .line 21
    :catchall_0
    move-exception v0

    .line 22
    :try_start_3
    iget-object v1, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/QuickWidgets;->refreshAll(Landroid/content/Context;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    .line 25
    :goto_3
    iget-object v1, p0, Lcom/x4d/magisk/QuickReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 26
    throw v0

    .line 23
    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    goto :goto_0
.end method
