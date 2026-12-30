.class Lcom/x4d/magisk/ConnCard$5;
.super Ljava/lang/Object;
.source "ConnCard.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;

.field final synthetic val$tick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 156
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    iput-object p2, p0, Lcom/x4d/magisk/ConnCard$5;->val$tick:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 159
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->access$302(Lcom/x4d/magisk/ConnCard;Z)Z

    .line 160
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$600(Lcom/x4d/magisk/ConnCard;)V

    .line 161
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$500(Lcom/x4d/magisk/ConnCard;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$5;->val$tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$500(Lcom/x4d/magisk/ConnCard;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$5;->val$tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->access$302(Lcom/x4d/magisk/ConnCard;Z)Z

    .line 168
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$5;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$500(Lcom/x4d/magisk/ConnCard;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ConnCard$5;->val$tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method
