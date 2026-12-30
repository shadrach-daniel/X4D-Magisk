.class Lcom/x4d/magisk/FpsOverlay$4;
.super Ljava/lang/Object;
.source "FpsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/FpsOverlay;->show(Landroid/text/SpannableStringBuilder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/FpsOverlay;

.field final synthetic val$i:I

.field final synthetic val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/FpsOverlay;Landroid/text/SpannableStringBuilder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 162
    iput-object p1, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    iput-object p2, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;

    iput p3, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 165
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$300(Lcom/x4d/magisk/FpsOverlay;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$000(Lcom/x4d/magisk/FpsOverlay;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$300(Lcom/x4d/magisk/FpsOverlay;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$i:I

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v1}, Lcom/x4d/magisk/FpsOverlay;->access$400(Lcom/x4d/magisk/FpsOverlay;)I

    move-result v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$500(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$500(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    iget v2, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$i:I

    invoke-virtual {v1, v2}, Lcom/x4d/magisk/FpsOverlay;->gravityFor(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 169
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$500(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$100(Lcom/x4d/magisk/FpsOverlay;)Landroid/content/Context;

    move-result-object v2

    iget v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$i:I

    const/4 v3, 0x2

    if-lt v0, v3, :cond_1

    const/high16 v0, 0x42200000    # 40.0f

    :goto_0
    invoke-static {v2, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$600(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v1}, Lcom/x4d/magisk/FpsOverlay;->access$300(Lcom/x4d/magisk/FpsOverlay;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v2}, Lcom/x4d/magisk/FpsOverlay;->access$500(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$4;->this$0:Lcom/x4d/magisk/FpsOverlay;

    iget v1, p0, Lcom/x4d/magisk/FpsOverlay$4;->val$i:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/FpsOverlay;->access$402(Lcom/x4d/magisk/FpsOverlay;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    :cond_0
    :goto_1
    return-void

    .line 169
    :cond_1
    const/high16 v0, 0x41e00000    # 28.0f

    goto :goto_0

    .line 173
    :catch_0
    move-exception v0

    goto :goto_1
.end method
