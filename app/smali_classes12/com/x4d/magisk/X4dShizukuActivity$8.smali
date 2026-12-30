.class Lcom/x4d/magisk/X4dShizukuActivity$8;
.super Ljava/lang/Thread;
.source "X4dShizukuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dShizukuActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$8;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 224
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$8;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->start(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 225
    const-string v0, "Needs root or local ADB. Turn on Wireless debugging, then tap Pair local ADB."
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 228
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Start failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 231
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity$8;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$fgetui(Lcom/x4d/magisk/X4dShizukuActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/X4dShizukuActivity$8$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/X4dShizukuActivity$8$1;-><init>(Lcom/x4d/magisk/X4dShizukuActivity$8;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
