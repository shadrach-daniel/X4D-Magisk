.class Lcom/x4d/magisk/MainActivity$43;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->moduleDo(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$applicationContext:Landroid/content/Context;

.field final synthetic val$z:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;ZLandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1164
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$43;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$43;->val$z:Z

    iput-object p3, p0, Lcom/x4d/magisk/MainActivity$43;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1169
    :try_start_0
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity$43;->val$z:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$43;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleInstaller;->install(Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 1174
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$43;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$43$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$43$1;-><init>(Lcom/x4d/magisk/MainActivity$43;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1181
    return-void

    .line 1169
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$43;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleInstaller;->remove(Landroid/content/Context;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_0

    .line 1170
    :catch_0
    move-exception v0

    .line 1171
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
