.class Lcom/x4d/magisk/ModuleScreen$13;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->runTask(Lcom/x4d/magisk/ModuleScreen$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;

.field final synthetic val$task:Lcom/x4d/magisk/ModuleScreen$Task;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 506
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$13;->val$task:Lcom/x4d/magisk/ModuleScreen$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 511
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$13;->val$task:Lcom/x4d/magisk/ModuleScreen$Task;

    invoke-interface {v0}, Lcom/x4d/magisk/ModuleScreen$Task;->run()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 513
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "Something went wrong."

    .line 516
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v1}, Lcom/x4d/magisk/ModuleScreen;->access$1100(Lcom/x4d/magisk/ModuleScreen;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/ModuleScreen$13$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/ModuleScreen$13$1;-><init>(Lcom/x4d/magisk/ModuleScreen$13;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
