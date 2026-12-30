.class Lcom/x4d/magisk/ScriptUi$Remove$1;
.super Ljava/lang/Object;
.source "ScriptUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ScriptUi$Remove;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ScriptUi$Remove;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$running:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ScriptUi$Remove;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Context;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 153
    iput-object p1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->this$0:Lcom/x4d/magisk/ScriptUi$Remove;

    iput-object p2, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$name:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$running:Z

    iput-object p5, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$app:Landroid/content/Context;

    iput-object p6, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$path:Ljava/lang/String;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->stop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$name:Ljava/lang/String;

    invoke-static {v1}, Lcom/x4d/magisk/ScriptRunner;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 163
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$app:Landroid/content/Context;

    const-string v1, "x4d_removed_items"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$name:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$path:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " removed from the list. The file is still there."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v0

    .line 170
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/ScriptUi$Remove$1$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/ScriptUi$Remove$1$1;-><init>(Lcom/x4d/magisk/ScriptUi$Remove$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 180
    return-void

    .line 159
    :catch_0
    move-exception v0

    .line 160
    :try_start_2
    iget-boolean v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$running:Z

    if-eqz v1, :cond_0

    throw v0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 166
    :catch_1
    move-exception v0

    .line 167
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "Couldn\'t remove it."

    goto :goto_0
.end method
