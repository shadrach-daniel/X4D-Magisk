.class Lcom/x4d/magisk/A11yCard$Picker$6$2;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/A11yCard$Picker$6;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$6;)V
    .locals 0

    .prologue
    .line 690
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$6$2;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 692
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$6$2;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$6;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker$6$2;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    iget-object v1, v1, Lcom/x4d/magisk/A11yCard$Picker$6;->val$add:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker$6$2;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    iget-object v2, v2, Lcom/x4d/magisk/A11yCard$Picker$6;->val$res:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker$6$2;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    iget-object v3, v3, Lcom/x4d/magisk/A11yCard$Picker$6;->val$all:Ljava/util/List;

    const-string v4, ""

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/x4d/magisk/A11yCard$Picker;->fillAdd(Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    .line 693
    return-void
.end method
