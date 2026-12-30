.class Lcom/x4d/magisk/A11yCard$5;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->loadState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 207
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$5;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 209
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$5;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->seed(Landroid/content/Context;)V

    .line 210
    const/4 v0, 0x0

    .line 212
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ScriptRunner;->runningPaths()Ljava/util/Set;

    move-result-object v1

    const-string v2, "/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh"

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 216
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$5;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/A11yCard$5$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/A11yCard$5$1;-><init>(Lcom/x4d/magisk/A11yCard$5;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 221
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$5;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$600(Lcom/x4d/magisk/A11yCard;)V

    .line 222
    return-void

    .line 213
    :catch_0
    move-exception v1

    goto :goto_0
.end method
