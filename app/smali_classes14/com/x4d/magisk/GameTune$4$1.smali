.class Lcom/x4d/magisk/GameTune$4$1;
.super Lcom/x4d/magisk/GameTune$Job;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$4;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GameTune$4;

.field final synthetic val$hz:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$4;I)V
    .locals 1

    .prologue
    .line 203
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iput p2, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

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
    const/4 v0, 0x0

    .line 205
    iget-object v1, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iget-object v1, v1, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    const-string v2, "forceFps"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    .line 206
    :cond_0
    iget v1, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

    if-lez v1, :cond_2

    iget-object v0, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    iget v1, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/Hz;->force(Landroid/content/Context;I)V

    .line 208
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    const-string v1, "forceFps"

    iget v2, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 209
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/GameTune;->access$300(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 210
    iget v0, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Refresh rate set to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/x4d/magisk/GameTune$4$1;->val$hz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    .line 207
    :cond_2
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/GameTune$4$1;->this$0:Lcom/x4d/magisk/GameTune$4;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/Hz;->release(Landroid/content/Context;)V

    goto :goto_0

    .line 210
    :cond_3
    const-string v0, "Refresh rate back to Auto"

    goto :goto_1
.end method
