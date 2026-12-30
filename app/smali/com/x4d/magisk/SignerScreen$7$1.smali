.class Lcom/x4d/magisk/SignerScreen$7$1;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/SignerScreen$7;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen$7;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 306
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$7$1;->this$1:Lcom/x4d/magisk/SignerScreen$7;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$7$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 309
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$7$1;->this$1:Lcom/x4d/magisk/SignerScreen$7;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$7;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$300(Lcom/x4d/magisk/SignerScreen;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 314
    :goto_0
    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$7$1;->this$1:Lcom/x4d/magisk/SignerScreen$7;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$7;->val$tg:Lcom/x4d/magisk/Toggle;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$7$1;->this$1:Lcom/x4d/magisk/SignerScreen$7;

    iget-object v1, v1, Lcom/x4d/magisk/SignerScreen$7;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iget-boolean v1, v1, Lcom/x4d/magisk/ShizukuSigner$App;->signed:Z

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 313
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$7$1;->this$1:Lcom/x4d/magisk/SignerScreen$7;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$7;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$800(Lcom/x4d/magisk/SignerScreen;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$7$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
