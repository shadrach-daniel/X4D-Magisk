.class Lcom/x4d/magisk/BrightGuard$2$1;
.super Ljava/lang/Thread;
.source "BrightGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/BrightGuard$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/BrightGuard$2;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/BrightGuard$2;)V
    .locals 0

    .prologue
    .line 107
    iput-object p1, p0, Lcom/x4d/magisk/BrightGuard$2$1;->this$0:Lcom/x4d/magisk/BrightGuard$2;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 109
    iget-object v0, p0, Lcom/x4d/magisk/BrightGuard$2$1;->this$0:Lcom/x4d/magisk/BrightGuard$2;

    iget-object v0, v0, Lcom/x4d/magisk/BrightGuard$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/BrightGuard;->access$300(Landroid/content/Context;)Z

    move-result v0

    .line 110
    iget-object v1, p0, Lcom/x4d/magisk/BrightGuard$2$1;->this$0:Lcom/x4d/magisk/BrightGuard$2;

    iget-object v1, v1, Lcom/x4d/magisk/BrightGuard$2;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/BrightGuard$2$1$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/BrightGuard$2$1$1;-><init>(Lcom/x4d/magisk/BrightGuard$2$1;Z)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 116
    return-void
.end method
