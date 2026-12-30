.class Lcom/x4d/magisk/SignerScreen$4$1;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/SignerScreen$4;

.field final synthetic val$apps:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen$4;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 183
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$4$1;->this$1:Lcom/x4d/magisk/SignerScreen$4;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$4$1;->val$apps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 186
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$4$1;->this$1:Lcom/x4d/magisk/SignerScreen$4;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$4;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$300(Lcom/x4d/magisk/SignerScreen;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$4$1;->this$1:Lcom/x4d/magisk/SignerScreen$4;

    iget v0, v0, Lcom/x4d/magisk/SignerScreen$4;->val$gen:I

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$4$1;->this$1:Lcom/x4d/magisk/SignerScreen$4;

    iget-object v1, v1, Lcom/x4d/magisk/SignerScreen$4;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v1}, Lcom/x4d/magisk/SignerScreen;->access$400(Lcom/x4d/magisk/SignerScreen;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 187
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$4$1;->this$1:Lcom/x4d/magisk/SignerScreen$4;

    iget-object v0, v0, Lcom/x4d/magisk/SignerScreen$4;->this$0:Lcom/x4d/magisk/SignerScreen;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$4$1;->val$apps:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/x4d/magisk/SignerScreen;->access$500(Lcom/x4d/magisk/SignerScreen;Ljava/util/List;)V

    .line 189
    :cond_0
    return-void
.end method
