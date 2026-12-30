.class Lcom/x4d/magisk/GuardService$2;
.super Ljava/lang/Object;
.source "GuardService.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 57
    iput-object p1, p0, Lcom/x4d/magisk/GuardService$2;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$2;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-virtual {v0}, Lcom/x4d/magisk/GuardService;->step()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$2;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$100(Lcom/x4d/magisk/GuardService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$2;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$200(Lcom/x4d/magisk/GuardService;)Landroid/os/Handler;

    move-result-object v2

    iget-object v0, p0, Lcom/x4d/magisk/GuardService$2;->this$0:Lcom/x4d/magisk/GuardService;

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->access$000(Lcom/x4d/magisk/GuardService;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x9c4

    :goto_1
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 67
    :cond_0
    return-void

    .line 65
    :cond_1
    const-wide/16 v0, 0x4e20

    goto :goto_1

    .line 62
    :catch_0
    move-exception v0

    goto :goto_0
.end method
