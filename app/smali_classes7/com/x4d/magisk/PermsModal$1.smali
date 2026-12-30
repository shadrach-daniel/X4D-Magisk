.class Lcom/x4d/magisk/PermsModal$1;
.super Ljava/lang/Thread;
.source "PermsModal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PermsModal;->autoGrant(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 187
    iput-object p1, p0, Lcom/x4d/magisk/PermsModal$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/PermsModal$1;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v2, 0x2

    const/4 v0, 0x0

    .line 189
    .line 192
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result v1

    if-eq v1, v2, :cond_0

    .line 193
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 195
    :cond_0
    :goto_0
    :try_start_2
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    move-result v1

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    .line 196
    :goto_1
    if-eqz v1, :cond_1

    :try_start_3
    iget-object v2, p0, Lcom/x4d/magisk/PermsModal$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Caps;->setup(Landroid/content/Context;)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    move-result v0

    .line 201
    :cond_1
    :goto_2
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/x4d/magisk/PermsModal$1$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/x4d/magisk/PermsModal$1$1;-><init>(Lcom/x4d/magisk/PermsModal$1;ZZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 212
    return-void

    :cond_2
    move v1, v0

    .line 195
    goto :goto_1

    .line 193
    :catch_0
    move-exception v1

    goto :goto_0

    .line 197
    :catch_1
    move-exception v1

    move v1, v0

    goto :goto_2

    :catch_2
    move-exception v2

    goto :goto_2
.end method
