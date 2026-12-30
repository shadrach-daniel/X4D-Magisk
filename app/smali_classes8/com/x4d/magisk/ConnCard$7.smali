.class Lcom/x4d/magisk/ConnCard$7;
.super Ljava/lang/Object;
.source "ConnCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->done(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 244
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$7;->this$0:Lcom/x4d/magisk/ConnCard;

    iput-object p2, p0, Lcom/x4d/magisk/ConnCard$7;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 247
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$7;->val$message:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$7;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$1000(Lcom/x4d/magisk/ConnCard;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$7;->val$message:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$7;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$400(Lcom/x4d/magisk/ConnCard;)V

    .line 249
    return-void
.end method
