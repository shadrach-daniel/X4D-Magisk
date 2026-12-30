.class Lcom/x4d/magisk/ScriptUi$Remove$1$1;
.super Ljava/lang/Object;
.source "ScriptUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ScriptUi$Remove$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/ScriptUi$Remove$1;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ScriptUi$Remove$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 170
    iput-object p1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->this$1:Lcom/x4d/magisk/ScriptUi$Remove$1;

    iput-object p2, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->val$out:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 172
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->this$1:Lcom/x4d/magisk/ScriptUi$Remove$1;

    iget-object v0, v0, Lcom/x4d/magisk/ScriptUi$Remove$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->val$out:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->this$1:Lcom/x4d/magisk/ScriptUi$Remove$1;

    iget-object v0, v0, Lcom/x4d/magisk/ScriptUi$Remove$1;->this$0:Lcom/x4d/magisk/ScriptUi$Remove;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptUi$Remove;->access$200(Lcom/x4d/magisk/ScriptUi$Remove;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "load"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 175
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 176
    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove$1$1;->this$1:Lcom/x4d/magisk/ScriptUi$Remove$1;

    iget-object v1, v1, Lcom/x4d/magisk/ScriptUi$Remove$1;->this$0:Lcom/x4d/magisk/ScriptUi$Remove;

    invoke-static {v1}, Lcom/x4d/magisk/ScriptUi$Remove;->access$200(Lcom/x4d/magisk/ScriptUi$Remove;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    :goto_0
    return-void

    .line 177
    :catch_0
    move-exception v0

    goto :goto_0
.end method
