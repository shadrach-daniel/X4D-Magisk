.class Lcom/x4d/magisk/ScriptGuard$1;
.super Ljava/lang/Object;
.source "ScriptGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/ScriptGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ScriptGuard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ScriptGuard;)V
    .locals 0

    .prologue
    .line 33
    iput-object p1, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v0, 0x1

    .line 36
    .line 38
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v1}, Lcom/x4d/magisk/ScriptKeeper;->sweep(Landroid/content/Context;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 41
    :goto_0
    if-gtz v1, :cond_0

    .line 42
    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-virtual {v1, v0}, Lcom/x4d/magisk/ScriptGuard;->stopForeground(Z)V

    .line 43
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-virtual {v0}, Lcom/x4d/magisk/ScriptGuard;->stopSelf()V

    .line 55
    :goto_1
    return-void

    .line 39
    :catch_0
    move-exception v1

    move v1, v0

    goto :goto_0

    .line 46
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v2}, Lcom/x4d/magisk/ScriptGuard;->access$000(Lcom/x4d/magisk/ScriptGuard;)I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 47
    iget-object v2, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v2, v1}, Lcom/x4d/magisk/ScriptGuard;->access$002(Lcom/x4d/magisk/ScriptGuard;I)I

    .line 49
    :try_start_1
    iget-object v2, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v2}, Lcom/x4d/magisk/ScriptGuard;->access$200(Lcom/x4d/magisk/ScriptGuard;)Landroid/app/NotificationManager;

    move-result-object v2

    const/16 v3, 0x10f8

    iget-object v4, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v4, v1}, Lcom/x4d/magisk/ScriptGuard;->access$100(Lcom/x4d/magisk/ScriptGuard;I)Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 53
    :cond_1
    :goto_2
    sget-boolean v1, Lcom/x4d/magisk/ScriptKeeper;->pending:Z

    if-eqz v1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v1}, Lcom/x4d/magisk/ScriptGuard;->access$300(Lcom/x4d/magisk/ScriptGuard;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x2bf20

    cmp-long v1, v2, v4

    if-gez v1, :cond_2

    .line 54
    :goto_3
    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard$1;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v1}, Lcom/x4d/magisk/ScriptGuard;->access$400(Lcom/x4d/magisk/ScriptGuard;)Landroid/os/Handler;

    move-result-object v2

    if-eqz v0, :cond_3

    const-wide/16 v0, 0x1388

    :goto_4
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 53
    :cond_2
    const/4 v0, 0x0

    goto :goto_3

    .line 54
    :cond_3
    const-wide/16 v0, 0x7530

    goto :goto_4

    .line 50
    :catch_1
    move-exception v1

    goto :goto_2
.end method
