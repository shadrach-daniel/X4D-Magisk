.class Lcom/x4d/magisk/A11yCard$Picker$2;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$Picker;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;)V
    .locals 0

    .prologue
    .line 523
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 525
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-virtual {v0}, Lcom/x4d/magisk/A11yCard$Picker;->load()Ljava/util/List;

    move-result-object v0

    .line 526
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->watched()Ljava/util/Set;

    move-result-object v1

    .line 527
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/x4d/magisk/A11yCard$Picker$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/x4d/magisk/A11yCard$Picker$2$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker$2;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 541
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$2;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$600(Lcom/x4d/magisk/A11yCard;)V

    .line 542
    return-void
.end method
