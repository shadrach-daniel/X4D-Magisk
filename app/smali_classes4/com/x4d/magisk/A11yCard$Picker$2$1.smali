.class Lcom/x4d/magisk/A11yCard$Picker$2$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$w:Ljava/util/Set;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$2;Ljava/util/List;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 527
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->val$items:Ljava/util/List;

    iput-object p3, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->val$w:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 529
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard$Picker;->access$1200(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard$Picker;->access$1200(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 539
    :cond_0
    return-void

    .line 532
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard$Picker;->access$1300(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 533
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->val$items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 534
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard$Picker;->access$1300(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const-string v2, "No accessibility apps found. Use Add app."

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x66000001

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 536
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->val$items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/A11yCard$Item;

    .line 537
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard$Picker;->access$1300(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$2;

    iget-object v3, v3, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker$2$1;->val$w:Ljava/util/Set;

    iget-object v5, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v3, v0, v4}, Lcom/x4d/magisk/A11yCard$Picker;->row(Lcom/x4d/magisk/A11yCard$Item;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0
.end method
