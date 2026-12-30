.class Lcom/x4d/magisk/A11yCard$7$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$7;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$7;)V
    .locals 0

    .prologue
    .line 281
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$7$1;->this$1:Lcom/x4d/magisk/A11yCard$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 283
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$7$1;->this$1:Lcom/x4d/magisk/A11yCard$7;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$7;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$400(Lcom/x4d/magisk/A11yCard;)Lcom/x4d/magisk/Toggle;

    move-result-object v2

    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$7$1;->this$1:Lcom/x4d/magisk/A11yCard$7;

    iget-boolean v0, v0, Lcom/x4d/magisk/A11yCard$7;->val$on:Z

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 284
    return-void

    .line 283
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
