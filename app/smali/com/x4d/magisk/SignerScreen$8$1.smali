.class Lcom/x4d/magisk/SignerScreen$8$1;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/SignerScreen$8;

.field final synthetic val$dr:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen$8;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 334
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$8$1;->this$1:Lcom/x4d/magisk/SignerScreen$8;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$8$1;->val$dr:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 337
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$8$1;->this$1:Lcom/x4d/magisk/SignerScreen$8;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$8;->val$pkg:Ljava/lang/String;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$8$1;->this$1:Lcom/x4d/magisk/SignerScreen$8;

    iget-object v1, v1, Lcom/x4d/magisk/SignerScreen$8;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$8$1;->this$1:Lcom/x4d/magisk/SignerScreen$8;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$8;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$8$1;->val$dr:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 340
    :cond_0
    return-void
.end method
