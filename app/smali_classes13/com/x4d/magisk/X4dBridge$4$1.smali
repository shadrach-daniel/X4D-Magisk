.class Lcom/x4d/magisk/X4dBridge$4$1;
.super Ljava/lang/Object;
.source "X4dBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dBridge$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dBridge$4;

.field final synthetic val$result:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dBridge$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 201
    iput-object p1, p0, Lcom/x4d/magisk/X4dBridge$4$1;->this$0:Lcom/x4d/magisk/X4dBridge$4;

    iput-object p2, p0, Lcom/x4d/magisk/X4dBridge$4$1;->val$result:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 204
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->val$result:Ljava/lang/String;

    const-string v1, "Success"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->this$0:Lcom/x4d/magisk/X4dBridge$4;

    iget-object v1, v0, Lcom/x4d/magisk/X4dBridge$4;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->this$0:Lcom/x4d/magisk/X4dBridge$4;

    iget-boolean v0, v0, Lcom/x4d/magisk/X4dBridge$4;->val$remove:Z

    if-eqz v0, :cond_0

    const-string v0, "Bridge removed."

    :goto_0
    invoke-static {v1, v0}, Lcom/x4d/magisk/X4dBridge;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 211
    :goto_1
    return-void

    .line 206
    :cond_0
    const-string v0, "Done. Force stop the other app, then open it again."

    goto :goto_0

    .line 208
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->this$0:Lcom/x4d/magisk/X4dBridge$4;

    iget-object v1, v0, Lcom/x4d/magisk/X4dBridge$4;->val$a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->this$0:Lcom/x4d/magisk/X4dBridge$4;

    iget-boolean v0, v0, Lcom/x4d/magisk/X4dBridge$4;->val$remove:Z

    if-eqz v0, :cond_2

    const-string v0, "Remove failed: "

    :goto_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 209
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->val$result:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "no output from the shell"

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 208
    invoke-static {v1, v0}, Lcom/x4d/magisk/X4dBridge;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "Install failed: "

    goto :goto_2

    .line 209
    :cond_3
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4$1;->val$result:Ljava/lang/String;

    goto :goto_3
.end method
