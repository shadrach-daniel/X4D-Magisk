.class Lcom/x4d/magisk/GameTune$2$1$1;
.super Lcom/x4d/magisk/GameTune$Job;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$2$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/GameTune$2$1;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$2$1;I)V
    .locals 1

    .prologue
    .line 142
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$2$1$1;->this$1:Lcom/x4d/magisk/GameTune$2$1;

    iput p2, p0, Lcom/x4d/magisk/GameTune$2$1$1;->val$i:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/GameTune$Job;-><init>(Lcom/x4d/magisk/GameTune$1;)V

    return-void
.end method


# virtual methods
.method run()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 144
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1$1;->this$1:Lcom/x4d/magisk/GameTune$2$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    const-string v1, "downscale"

    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$200()[I

    move-result-object v2

    iget v3, p0, Lcom/x4d/magisk/GameTune$2$1$1;->val$i:I

    aget v2, v2, v3

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 145
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1$1;->this$1:Lcom/x4d/magisk/GameTune$2$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/x4d/magisk/GameTune$2$1$1$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/GameTune$2$1$1$1;-><init>(Lcom/x4d/magisk/GameTune$2$1$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 151
    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$200()[I

    move-result-object v0

    iget v1, p0, Lcom/x4d/magisk/GameTune$2$1$1;->val$i:I

    aget v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1$1;->this$1:Lcom/x4d/magisk/GameTune$2$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/GameTune;->access$300(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 152
    if-eqz v0, :cond_2

    const-string v1, "Exception"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Failed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 153
    :cond_0
    const-string v0, "The phone refused the downscale setting"

    .line 155
    :goto_1
    return-object v0

    .line 151
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1$1;->this$1:Lcom/x4d/magisk/GameTune$2$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/GameTune;->access$400(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 155
    :cond_2
    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$200()[I

    move-result-object v0

    iget v1, p0, Lcom/x4d/magisk/GameTune$2$1$1;->val$i:I

    aget v0, v0, v1

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Downscale "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$000()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/x4d/magisk/GameTune$2$1$1;->val$i:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sent. Close and reopen the game."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, "Downscale off"

    goto :goto_1
.end method
