.class Lcom/x4d/magisk/ModuleScreen$5;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 219
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 222
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v2, v0}, Lcom/x4d/magisk/ModuleScreen;->access$200(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    .line 225
    :catchall_0
    const-string v2, "Couldn\'t read /storage/emulated/0/mtcapsule-watchdog-module."

    .line 227
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 228
    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v3, v0}, Lcom/x4d/magisk/ModuleScreen;->access$300(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V

    .line 232
    :cond_1
    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v3}, Lcom/x4d/magisk/ModuleScreen;->access$1100(Lcom/x4d/magisk/ModuleScreen;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/x4d/magisk/ModuleScreen$5$1;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/x4d/magisk/ModuleScreen$5$1;-><init>(Lcom/x4d/magisk/ModuleScreen$5;ZLjava/util/List;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
