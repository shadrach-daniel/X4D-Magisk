.class Lcom/x4d/magisk/GameTune$3$1$1;
.super Lcom/x4d/magisk/GameTune$Job;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$3$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/GameTune$3$1;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$3$1;I)V
    .locals 1

    .prologue
    .line 173
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$3$1$1;->this$1:Lcom/x4d/magisk/GameTune$3$1;

    iput p2, p0, Lcom/x4d/magisk/GameTune$3$1$1;->val$i:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/GameTune$Job;-><init>(Lcom/x4d/magisk/GameTune$1;)V

    return-void
.end method


# virtual methods
.method run()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 175
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$3$1$1;->this$1:Lcom/x4d/magisk/GameTune$3$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/GameTune$3$1$1;->val$i:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/GameTune;->access$800(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 176
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$3$1$1;->this$1:Lcom/x4d/magisk/GameTune$3$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3;->val$a:Landroid/app/Activity;

    const-string v1, "render"

    iget v2, p0, Lcom/x4d/magisk/GameTune$3$1$1;->val$i:I

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 177
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$3$1$1;->this$1:Lcom/x4d/magisk/GameTune$3$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/x4d/magisk/GameTune$3$1$1$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/GameTune$3$1$1$1;-><init>(Lcom/x4d/magisk/GameTune$3$1$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rendering: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$700()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/x4d/magisk/GameTune$3$1$1;->val$i:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". Reopen the game."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
