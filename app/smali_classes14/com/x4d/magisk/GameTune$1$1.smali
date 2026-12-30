.class Lcom/x4d/magisk/GameTune$1$1;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GameTune$1;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 89
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$1$1;->this$0:Lcom/x4d/magisk/GameTune$1;

    iput-object p2, p0, Lcom/x4d/magisk/GameTune$1$1;->val$out:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 92
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$1$1;->this$0:Lcom/x4d/magisk/GameTune$1;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/GameTune$1$1;->val$out:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 93
    return-void
.end method
