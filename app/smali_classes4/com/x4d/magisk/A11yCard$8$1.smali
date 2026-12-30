.class Lcom/x4d/magisk/A11yCard$8$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$8;

.field final synthetic val$b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$8;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 465
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$8$1;->val$b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v5, 0x41000000    # 8.0f

    .line 467
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$8$1;->val$b:Ljava/lang/String;

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x19000001

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 468
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 469
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v1

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v3, v3, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v4, v4, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 470
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 471
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 472
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 473
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$8$1;->this$1:Lcom/x4d/magisk/A11yCard$8;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$8;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    const v3, 0x10302d1

    invoke-direct {v0, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "Accessibility Watchdog log"

    .line 474
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    const/4 v2, 0x0

    .line 475
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 476
    return-void
.end method
