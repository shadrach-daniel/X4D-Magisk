.class Lcom/x4d/magisk/A11yCard$Picker$8$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/A11yCard$Picker$8;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$8;)V
    .locals 0

    .prologue
    .line 750
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 752
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Picker$8;->val$pkg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/A11yCard;->setWatch(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 753
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Now watching "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v3, v3, Lcom/x4d/magisk/A11yCard$Picker$8;->val$pkg:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/x4d/magisk/A11yCard;->access$1500(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/x4d/magisk/A11yCard;->access$900(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V

    .line 754
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$8$1$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$8$1$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker$8$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 759
    return-void
.end method
