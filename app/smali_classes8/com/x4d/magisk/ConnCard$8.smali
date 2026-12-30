.class Lcom/x4d/magisk/ConnCard$8;
.super Ljava/lang/Thread;
.source "ConnCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->switchShizuku(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;Z)V
    .locals 0

    .prologue
    .line 257
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$8;->this$0:Lcom/x4d/magisk/ConnCard;

    iput-boolean p2, p0, Lcom/x4d/magisk/ConnCard$8;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 260
    .line 262
    :try_start_0
    const-string v2, "shizukuOff"

    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard$8;->val$on:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v2, v0}, Lcom/x4d/magisk/ConnCard;->access$1100(Ljava/lang/String;Z)V

    .line 263
    iget-boolean v0, p0, Lcom/x4d/magisk/ConnCard$8;->val$on:Z

    if-eqz v0, :cond_1

    .line 264
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$8;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$1200(Lcom/x4d/magisk/ConnCard;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 272
    :goto_1
    iget-object v2, p0, Lcom/x4d/magisk/ConnCard$8;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v2, v1}, Lcom/x4d/magisk/ConnCard;->access$1402(Lcom/x4d/magisk/ConnCard;Z)Z

    .line 273
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$8;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v1, v0}, Lcom/x4d/magisk/ConnCard;->access$900(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V

    .line 274
    return-void

    :cond_0
    move v0, v1

    .line 262
    goto :goto_0

    .line 266
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$8;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$1300(Lcom/x4d/magisk/ConnCard;)V

    .line 267
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->access$200()I

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Shizuku stopped."

    goto :goto_1

    :cond_2
    const-string v0, "Could not stop it. If it was started with root, stop it in the Shizuku app."
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 269
    :catch_0
    move-exception v0

    .line 270
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
