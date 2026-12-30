.class Lcom/x4d/magisk/ConnCard$9;
.super Ljava/lang/Thread;
.source "ConnCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->switchLadb(Z)V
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
    .line 304
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    iput-boolean p2, p0, Lcom/x4d/magisk/ConnCard$9;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 307
    const/4 v0, 0x0

    .line 309
    :try_start_0
    iget-boolean v1, p0, Lcom/x4d/magisk/ConnCard$9;->val$on:Z

    if-eqz v1, :cond_2

    .line 310
    const-string v1, "off"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/x4d/magisk/ConnCard;->access$1100(Ljava/lang/String;Z)V

    .line 311
    const/4 v1, 0x0

    sput-boolean v1, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 312
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v1}, Lcom/x4d/magisk/ConnCard;->access$1500(Lcom/x4d/magisk/ConnCard;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->access$700()Z

    move-result v1

    if-nez v1, :cond_0

    .line 313
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v1}, Lcom/x4d/magisk/ConnCard;->access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v3}, Lcom/x4d/magisk/ConnCard;->access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;

    move-result-object v3

    const-class v4, Lcom/x4d/magisk/AdbActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 330
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v1, v5}, Lcom/x4d/magisk/ConnCard;->access$802(Lcom/x4d/magisk/ConnCard;Z)Z

    .line 331
    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v1, v0}, Lcom/x4d/magisk/ConnCard;->access$900(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V

    .line 332
    return-void

    .line 315
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 316
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$9;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "adb_wifi_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 317
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 319
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    .line 320
    sget-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    goto :goto_0

    .line 323
    :cond_2
    const-string v0, "off"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->access$1100(Ljava/lang/String;Z)V

    .line 324
    const/16 v0, 0x8

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "disconnect"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    .line 325
    const-string v0, "LADB off. It stays off until you switch it on."
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 327
    :catch_0
    move-exception v0

    .line 328
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
