.class Lcom/x4d/magisk/PersistAdb$2;
.super Ljava/lang/Thread;
.source "PersistAdb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PersistAdb;->later(Landroid/app/Activity;Landroid/widget/TextView;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$runTest:Z

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 210
    iput-boolean p1, p0, Lcom/x4d/magisk/PersistAdb$2;->val$runTest:Z

    iput-object p2, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/x4d/magisk/PersistAdb$2;->val$tv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 213
    iget-boolean v0, p0, Lcom/x4d/magisk/PersistAdb$2;->val$runTest:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/PersistAdb;->test(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 214
    :goto_0
    iget-boolean v1, p0, Lcom/x4d/magisk/PersistAdb$2;->val$runTest:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STATUS "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/x4d/magisk/PersistAdb;->snapshot(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 215
    :cond_0
    iget-object v1, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/PersistAdb$2$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/PersistAdb$2$1;-><init>(Lcom/x4d/magisk/PersistAdb$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 221
    return-void

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/PersistAdb$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/PersistAdb;->snapshot(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
