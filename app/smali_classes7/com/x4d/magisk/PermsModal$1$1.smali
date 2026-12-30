.class Lcom/x4d/magisk/PermsModal$1$1;
.super Ljava/lang/Object;
.source "PermsModal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PermsModal$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/PermsModal$1;

.field final synthetic val$o:Z

.field final synthetic val$r:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/PermsModal$1;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 201
    iput-object p1, p0, Lcom/x4d/magisk/PermsModal$1$1;->this$0:Lcom/x4d/magisk/PermsModal$1;

    iput-boolean p2, p0, Lcom/x4d/magisk/PermsModal$1$1;->val$r:Z

    iput-boolean p3, p0, Lcom/x4d/magisk/PermsModal$1$1;->val$o:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 203
    iget-boolean v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->val$r:Z

    if-nez v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->this$0:Lcom/x4d/magisk/PermsModal$1;

    iget-object v0, v0, Lcom/x4d/magisk/PermsModal$1;->val$a:Landroid/app/Activity;

    const-string v1, "No shell yet. Turn on Wireless debugging and tap Reconnect, or start Shizuku."

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 205
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->this$0:Lcom/x4d/magisk/PermsModal$1;

    iget-object v0, v0, Lcom/x4d/magisk/PermsModal$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->openShizuku(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->this$0:Lcom/x4d/magisk/PermsModal$1;

    iget-object v0, v0, Lcom/x4d/magisk/PermsModal$1;->val$refresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 210
    return-void

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->this$0:Lcom/x4d/magisk/PermsModal$1;

    iget-object v1, v0, Lcom/x4d/magisk/PermsModal$1;->val$a:Landroid/app/Activity;

    iget-boolean v0, p0, Lcom/x4d/magisk/PermsModal$1$1;->val$o:Z

    if-eqz v0, :cond_1

    const-string v0, "Done. Anything still marked needs you: tap it."

    :goto_1
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    const-string v0, "The shell refused some of it. Tap the rows still marked."

    goto :goto_1

    .line 205
    :catch_0
    move-exception v0

    goto :goto_0
.end method
