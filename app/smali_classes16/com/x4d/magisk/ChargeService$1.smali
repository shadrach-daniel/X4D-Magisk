.class Lcom/x4d/magisk/ChargeService$1;
.super Landroid/content/BroadcastReceiver;
.source "ChargeService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ChargeService;->onCreate()V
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
    .line 44
    iput-object p1, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 47
    const-string v0, "plugged"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    .line 48
    :goto_0
    iget-object v3, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {v3}, Lcom/x4d/magisk/ChargeService;->access$000(Lcom/x4d/magisk/ChargeService;)I

    move-result v3

    if-eq v0, v3, :cond_3

    .line 49
    iget-object v2, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {v2, v0}, Lcom/x4d/magisk/ChargeService;->access$002(Lcom/x4d/magisk/ChargeService;I)I

    .line 50
    if-ne v0, v1, :cond_2

    .line 51
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->apply()V

    .line 63
    :cond_0
    :goto_1
    return-void

    :cond_1
    move v0, v2

    .line 47
    goto :goto_0

    .line 53
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->restore()V

    goto :goto_1

    .line 55
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v3, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {v3}, Lcom/x4d/magisk/ChargeService;->access$100(Lcom/x4d/magisk/ChargeService;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x2710

    cmp-long v3, v4, v6

    if-ltz v3, :cond_0

    .line 56
    iget-object v3, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/x4d/magisk/ChargeService;->access$102(Lcom/x4d/magisk/ChargeService;J)J

    .line 57
    if-ne v0, v1, :cond_4

    .line 58
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-static {v0}, Lcom/x4d/magisk/ChargeService;->access$200(Lcom/x4d/magisk/ChargeService;)V

    goto :goto_1

    .line 59
    :cond_4
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    const-string v1, "x4dsaved"

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/ChargeService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService$1;->this$0:Lcom/x4d/magisk/ChargeService;

    invoke-virtual {v0}, Lcom/x4d/magisk/ChargeService;->restore()V

    goto :goto_1
.end method
