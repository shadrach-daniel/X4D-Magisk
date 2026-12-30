.class Lcom/x4d/magisk/A11yCard$5$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$5;

.field final synthetic val$r:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$5;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 216
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$5$1;->this$1:Lcom/x4d/magisk/A11yCard$5;

    iput-boolean p2, p0, Lcom/x4d/magisk/A11yCard$5$1;->val$r:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 218
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$5$1;->this$1:Lcom/x4d/magisk/A11yCard$5;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$5;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$400(Lcom/x4d/magisk/A11yCard;)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    iget-boolean v1, p0, Lcom/x4d/magisk/A11yCard$5$1;->val$r:Z

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 219
    return-void
.end method
