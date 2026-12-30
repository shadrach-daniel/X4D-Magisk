.class Lcom/x4d/magisk/A11yCard$4;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->build()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 193
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$4;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 195
    new-instance v0, Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$4;->this$0:Lcom/x4d/magisk/A11yCard;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/x4d/magisk/A11yCard$Picker;-><init>(Lcom/x4d/magisk/A11yCard;Lcom/x4d/magisk/A11yCard$1;)V

    invoke-virtual {v0}, Lcom/x4d/magisk/A11yCard$Picker;->open()V

    .line 196
    return-void
.end method
