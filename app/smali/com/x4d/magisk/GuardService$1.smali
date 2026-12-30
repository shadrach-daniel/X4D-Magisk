.class Lcom/x4d/magisk/GuardService$1;
.super Landroid/content/BroadcastReceiver;
.source "GuardService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/GuardService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GuardService;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GuardService;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 50
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/x4d/magisk/GuardService;->access$002(Lcom/x4d/magisk/GuardService;Z)Z

    .line 51
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$000(Lcom/x4d/magisk/GuardService;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$100(Lcom/x4d/magisk/GuardService;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$200(Lcom/x4d/magisk/GuardService;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$200(Lcom/x4d/magisk/GuardService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v1}, Lcom/x4d/magisk/GuardService;->access$300(Lcom/x4d/magisk/GuardService;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 53
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$200(Lcom/x4d/magisk/GuardService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/GuardService$1;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v1}, Lcom/x4d/magisk/GuardService;->access$300(Lcom/x4d/magisk/GuardService;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 55
    :cond_0
    return-void
.end method
