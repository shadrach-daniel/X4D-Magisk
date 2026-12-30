.class Lcom/x4d/magisk/GameTune$1;
.super Ljava/lang/Thread;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune;->work(Landroid/app/Activity;Lcom/x4d/magisk/GameTune$Job;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$job:Lcom/x4d/magisk/GameTune$Job;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$Job;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 79
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$1;->val$job:Lcom/x4d/magisk/GameTune$Job;

    iput-object p2, p0, Lcom/x4d/magisk/GameTune$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 84
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const-string v0, "Connect LADB or Shizuku first"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/GameTune$1;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/GameTune$1$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/GameTune$1$1;-><init>(Lcom/x4d/magisk/GameTune$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 95
    return-void

    .line 84
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$1;->val$job:Lcom/x4d/magisk/GameTune$Job;

    invoke-virtual {v0}, Lcom/x4d/magisk/GameTune$Job;->run()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_0

    .line 85
    :catch_0
    move-exception v0

    .line 86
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
