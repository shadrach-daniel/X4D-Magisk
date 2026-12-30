.class Lcom/x4d/magisk/A11yCard$Picker$4$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$4;->onChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/A11yCard$Picker$4;

.field final synthetic val$z:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$4;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 632
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$4;

    iput-boolean p2, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->val$z:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 634
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$4;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$4;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$4;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Picker$4;->val$it:Lcom/x4d/magisk/A11yCard$Item;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->val$z:Z

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/A11yCard;->setWatch(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 635
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$4$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$4;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$4;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$600(Lcom/x4d/magisk/A11yCard;)V

    .line 636
    return-void
.end method
