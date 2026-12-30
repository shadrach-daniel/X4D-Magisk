.class Lcom/x4d/magisk/A11yCard$Picker$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->open()V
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
    .line 512
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$1;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 514
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$1;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-virtual {v0}, Lcom/x4d/magisk/A11yCard$Picker;->openAdd()V

    .line 515
    return-void
.end method
