.class Lcom/x4d/magisk/BrightGuard$2$1$1;
.super Ljava/lang/Object;
.source "BrightGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/BrightGuard$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/BrightGuard$2$1;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/BrightGuard$2$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 110
    iput-object p1, p0, Lcom/x4d/magisk/BrightGuard$2$1$1;->this$1:Lcom/x4d/magisk/BrightGuard$2$1;

    iput-boolean p2, p0, Lcom/x4d/magisk/BrightGuard$2$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 112
    iget-object v0, p0, Lcom/x4d/magisk/BrightGuard$2$1$1;->this$1:Lcom/x4d/magisk/BrightGuard$2$1;

    iget-object v0, v0, Lcom/x4d/magisk/BrightGuard$2$1;->this$0:Lcom/x4d/magisk/BrightGuard$2;

    iget-object v1, v0, Lcom/x4d/magisk/BrightGuard$2;->val$a:Landroid/app/Activity;

    iget-boolean v0, p0, Lcom/x4d/magisk/BrightGuard$2$1$1;->val$ok:Z

    if-eqz v0, :cond_0

    const-string v0, "Saved. Close and reopen your video apps."

    .line 113
    :goto_0
    const/4 v2, 0x1

    .line 112
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 113
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 114
    return-void

    .line 113
    :cond_0
    const-string v0, "Connect LADB or Shizuku first"

    goto :goto_0
.end method
