.class Lcom/x4d/magisk/ChargeService$2;
.super Ljava/lang/Object;
.source "ChargeService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ChargeService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ChargeService;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ChargeService;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 73
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    const-string v1, "boost"

    invoke-static {v0, v1}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 74
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->restore()V

    .line 75
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->stopSelf()V

    .line 80
    :cond_0
    :goto_0
    return-void

    .line 76
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {v0}, Lcom/x4d/magisk/ChargeService;->access$000(Lcom/x4d/magisk/ChargeService;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 77
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->restore()V

    .line 78
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$2;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->apply()V

    goto :goto_0
.end method
