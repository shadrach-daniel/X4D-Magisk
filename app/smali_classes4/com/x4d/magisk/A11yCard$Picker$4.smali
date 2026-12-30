.class Lcom/x4d/magisk/A11yCard$Picker$4;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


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

.field final synthetic val$it:Lcom/x4d/magisk/A11yCard$Item;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;Lcom/x4d/magisk/A11yCard$Item;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 630
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$4;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$4;->val$it:Lcom/x4d/magisk/A11yCard$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 2

    .prologue
    .line 632
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$4$1;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/A11yCard$Picker$4$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker$4;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 637
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 638
    return-void
.end method
