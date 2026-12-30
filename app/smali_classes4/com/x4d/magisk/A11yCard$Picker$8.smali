.class Lcom/x4d/magisk/A11yCard$Picker$8;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->addRow(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$Picker;

.field final synthetic val$add:Landroid/app/AlertDialog;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;Landroid/app/AlertDialog;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 747
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$8;->val$add:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/x4d/magisk/A11yCard$Picker$8;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 749
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$8;->val$add:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 750
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$8$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$8$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker$8;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 760
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 761
    return-void
.end method
