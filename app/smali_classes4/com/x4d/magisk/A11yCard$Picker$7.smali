.class Lcom/x4d/magisk/A11yCard$Picker$7;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->openAdd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$Picker;

.field final synthetic val$add:Landroid/app/AlertDialog;

.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$res:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 697
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$add:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$res:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$all:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    .prologue
    .line 705
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$add:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$res:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker$7;->val$all:Ljava/util/List;

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/x4d/magisk/A11yCard$Picker;->fillAdd(Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    .line 706
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .prologue
    .line 699
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .prologue
    .line 702
    return-void
.end method
