.class Lcom/x4d/magisk/SignerScreen$7;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;->apply(Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;

.field final synthetic val$a:Lcom/x4d/magisk/ShizukuSigner$App;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$on:Z

.field final synthetic val$one:Ljava/util/List;

.field final synthetic val$tg:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;Landroid/content/Context;Ljava/util/List;ZLcom/x4d/magisk/Toggle;Lcom/x4d/magisk/ShizukuSigner$App;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 302
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$7;->this$0:Lcom/x4d/magisk/SignerScreen;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$7;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/x4d/magisk/SignerScreen$7;->val$one:Ljava/util/List;

    iput-boolean p4, p0, Lcom/x4d/magisk/SignerScreen$7;->val$on:Z

    iput-object p5, p0, Lcom/x4d/magisk/SignerScreen$7;->val$tg:Lcom/x4d/magisk/Toggle;

    iput-object p6, p0, Lcom/x4d/magisk/SignerScreen$7;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 305
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$7;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen$7;->val$one:Ljava/util/List;

    iget-boolean v0, p0, Lcom/x4d/magisk/SignerScreen$7;->val$on:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/ShizukuSigner;->run(Landroid/content/Context;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v0

    .line 306
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$7;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v1}, Lcom/x4d/magisk/SignerScreen;->access$600(Lcom/x4d/magisk/SignerScreen;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/SignerScreen$7$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/SignerScreen$7$1;-><init>(Lcom/x4d/magisk/SignerScreen$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 316
    return-void

    .line 305
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
