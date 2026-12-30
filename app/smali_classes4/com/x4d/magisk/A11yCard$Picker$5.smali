.class Lcom/x4d/magisk/A11yCard$Picker$5;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->row(Lcom/x4d/magisk/A11yCard$Item;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$Picker;

.field final synthetic val$t:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 641
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$5;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$5;->val$t:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 643
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$5;->val$t:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->flip()V

    .line 644
    return-void
.end method
