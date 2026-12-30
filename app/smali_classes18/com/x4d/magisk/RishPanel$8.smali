.class Lcom/x4d/magisk/RishPanel$8;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->custom(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$in:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 219
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$8;->val$in:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/x4d/magisk/RishPanel$8;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 222
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$8;->val$in:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 223
    const-string v1, "[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$8;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/x4d/magisk/RishPanel;->access$700(Landroid/app/Activity;Ljava/lang/String;)V

    .line 225
    :goto_0
    return-void

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$8;->val$a:Landroid/app/Activity;

    const-string v1, "That isn\'t a valid hostname"

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$600(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0
.end method
