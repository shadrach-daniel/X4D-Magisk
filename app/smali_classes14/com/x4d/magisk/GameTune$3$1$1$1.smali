.class Lcom/x4d/magisk/GameTune$3$1$1$1;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$3$1$1;->run()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/GameTune$3$1$1;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$3$1$1;)V
    .locals 0

    .prologue
    .line 177
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$3$1$1$1;->this$2:Lcom/x4d/magisk/GameTune$3$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 180
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$3$1$1$1;->this$2:Lcom/x4d/magisk/GameTune$3$1$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3$1$1;->this$1:Lcom/x4d/magisk/GameTune$3$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3;->val$v:[Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$700()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/GameTune$3$1$1$1;->this$2:Lcom/x4d/magisk/GameTune$3$1$1;

    iget v3, v3, Lcom/x4d/magisk/GameTune$3$1$1;->val$i:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u203a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    return-void
.end method
