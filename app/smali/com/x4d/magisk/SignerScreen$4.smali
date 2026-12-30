.class Lcom/x4d/magisk/SignerScreen$4;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;

.field final synthetic val$all:Z

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;Landroid/content/Context;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 179
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$4;->this$0:Lcom/x4d/magisk/SignerScreen;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$4;->val$ctx:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/x4d/magisk/SignerScreen$4;->val$all:Z

    iput p4, p0, Lcom/x4d/magisk/SignerScreen$4;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 182
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$4;->val$ctx:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/x4d/magisk/SignerScreen$4;->val$all:Z

    invoke-static {v0, v1}, Lcom/x4d/magisk/ShizukuSigner;->scan(Landroid/content/Context;Z)Ljava/util/List;

    move-result-object v0

    .line 183
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$4;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v1}, Lcom/x4d/magisk/SignerScreen;->access$600(Lcom/x4d/magisk/SignerScreen;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/SignerScreen$4$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/SignerScreen$4$1;-><init>(Lcom/x4d/magisk/SignerScreen$4;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 191
    return-void
.end method
