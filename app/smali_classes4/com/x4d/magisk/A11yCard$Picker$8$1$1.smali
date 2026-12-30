.class Lcom/x4d/magisk/A11yCard$Picker$8$1$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$8$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/x4d/magisk/A11yCard$Picker$8$1;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$8$1;)V
    .locals 0

    .prologue
    .line 754
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1$1;->this$3:Lcom/x4d/magisk/A11yCard$Picker$8$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 756
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$8$1$1;->this$3:Lcom/x4d/magisk/A11yCard$Picker$8$1;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$8$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$8;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker$8;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    invoke-virtual {v0}, Lcom/x4d/magisk/A11yCard$Picker;->refresh()V

    .line 757
    return-void
.end method
