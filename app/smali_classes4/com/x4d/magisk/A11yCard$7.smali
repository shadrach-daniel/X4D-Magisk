.class Lcom/x4d/magisk/A11yCard$7;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->onSwitch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 259
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    iput-boolean p2, p0, Lcom/x4d/magisk/A11yCard$7;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 262
    .line 264
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->seed(Landroid/content/Context;)V

    .line 265
    iget-boolean v0, p0, Lcom/x4d/magisk/A11yCard$7;->val$on:Z

    if-eqz v0, :cond_2

    .line 266
    const-string v0, "/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh"

    const-string v1, "accessibility-watchdog.sh"

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 267
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->watched()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 268
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Now tap Choose apps to pick what to watch."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :cond_0
    :goto_0
    move v1, v2

    .line 277
    :goto_1
    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v3}, Lcom/x4d/magisk/A11yCard;->access$802(Lcom/x4d/magisk/A11yCard;Z)Z

    .line 279
    if-nez v1, :cond_1

    .line 280
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "accessibility-watchdog.sh"

    invoke-static {v4}, Lcom/x4d/magisk/ScriptRunner;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-boolean v5, p0, Lcom/x4d/magisk/A11yCard$7;->val$on:Z

    if-nez v5, :cond_4

    :goto_2
    invoke-static {v1, v4, v2}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 281
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/A11yCard$7$1;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/A11yCard$7$1;-><init>(Lcom/x4d/magisk/A11yCard$7;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 287
    :cond_1
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1, v0}, Lcom/x4d/magisk/A11yCard;->access$900(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V

    .line 288
    return-void

    .line 271
    :cond_2
    :try_start_1
    const-string v0, "/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh"

    const-string v1, "accessibility-watchdog.sh"

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->stop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_0

    .line 273
    :catch_0
    move-exception v0

    .line 275
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_3
    move v1, v3

    goto :goto_1

    :cond_3
    const-string v0, "Something went wrong."

    goto :goto_3

    :cond_4
    move v2, v3

    .line 280
    goto :goto_2
.end method
