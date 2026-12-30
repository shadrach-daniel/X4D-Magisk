.class Lcom/x4d/magisk/SignerScreen$6;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;->makeRow(Lcom/x4d/magisk/ShizukuSigner$App;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;

.field final synthetic val$a:Lcom/x4d/magisk/ShizukuSigner$App;

.field final synthetic val$tg:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 276
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$6;->this$0:Lcom/x4d/magisk/SignerScreen;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$6;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iput-object p3, p0, Lcom/x4d/magisk/SignerScreen$6;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 279
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$6;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    invoke-virtual {v0}, Lcom/x4d/magisk/ShizukuSigner$App;->canSign()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$6;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->flip()V

    .line 286
    :goto_0
    return-void

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$6;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$800(Lcom/x4d/magisk/SignerScreen;)Landroid/app/Activity;

    move-result-object v1

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$6;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iget-boolean v0, v0, Lcom/x4d/magisk/ShizukuSigner$App;->usesShizuku:Z

    if-eqz v0, :cond_1

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen$6;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iget-object v2, v2, Lcom/x4d/magisk/ShizukuSigner$App;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " only uses Shizuku\'s service. It still needs Shizuku running when you use it."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 284
    :goto_1
    const/4 v2, 0x1

    .line 282
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen$6;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iget-object v2, v2, Lcom/x4d/magisk/ShizukuSigner$App;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " doesn\'t ask for any permission that can be signed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method
