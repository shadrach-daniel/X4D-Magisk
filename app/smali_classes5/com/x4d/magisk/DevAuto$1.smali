.class Lcom/x4d/magisk/DevAuto$1;
.super Ljava/lang/Thread;
.source "DevAuto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevAuto;->grant(Landroid/app/Activity;Lcom/x4d/magisk/DevAuto$Done;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$cb:Lcom/x4d/magisk/DevAuto$Done;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/x4d/magisk/DevAuto$Done;)V
    .locals 0

    .prologue
    .line 26
    iput-object p1, p0, Lcom/x4d/magisk/DevAuto$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/DevAuto$1;->val$cb:Lcom/x4d/magisk/DevAuto$Done;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pm grant "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/DevAuto$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 29
    const-string v0, ""

    .line 31
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/DevAuto$1;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v1

    .line 37
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/x4d/magisk/DevAuto$1$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/x4d/magisk/DevAuto$1$1;-><init>(Lcom/x4d/magisk/DevAuto$1;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 40
    return-void

    .line 31
    :cond_0
    :try_start_1
    invoke-static {v1}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 32
    :catch_0
    move-exception v0

    .line 33
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
