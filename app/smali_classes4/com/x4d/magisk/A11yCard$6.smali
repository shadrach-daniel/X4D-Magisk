.class Lcom/x4d/magisk/A11yCard$6;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->refreshSummary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 244
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$6;->this$0:Lcom/x4d/magisk/A11yCard;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$6;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 246
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$6;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$700(Lcom/x4d/magisk/A11yCard;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$6;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    return-void
.end method
