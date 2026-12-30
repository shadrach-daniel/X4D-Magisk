.class Lcom/x4d/magisk/Auto$2;
.super Ljava/lang/Thread;
.source "Auto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Auto;->job(Landroid/app/job/JobService;Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$jp:Landroid/app/job/JobParameters;

.field final synthetic val$s:Landroid/app/job/JobService;


# direct methods
.method constructor <init>(Landroid/app/job/JobService;Landroid/app/job/JobParameters;)V
    .locals 0

    .prologue
    .line 20
    iput-object p1, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    iput-object p2, p0, Lcom/x4d/magisk/Auto$2;->val$jp:Landroid/app/job/JobParameters;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 21
    iget-object v0, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    const-string v3, "ladb"

    invoke-static {v0, v3}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    const-string v4, "shz"

    invoke-static {v3, v4}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    invoke-static {v3}, Lcom/x4d/magisk/X4dShz;->off(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_0
    :goto_1
    move v4, v2

    .line 22
    :goto_2
    const/4 v3, 0x3

    if-ge v4, v3, :cond_5

    if-eqz v0, :cond_1

    if-nez v1, :cond_5

    .line 23
    :cond_1
    const-wide/16 v6, 0xfa0

    :try_start_0
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 24
    :goto_3
    if-nez v0, :cond_2

    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result v0

    :cond_2
    move v3, v0

    .line 25
    :goto_4
    if-nez v1, :cond_b

    :try_start_2
    iget-object v0, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->start(Landroid/content/Context;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    move-result v0

    :goto_5
    move v1, v0

    .line 22
    :goto_6
    add-int/lit8 v4, v4, 0x1

    move v0, v3

    goto :goto_2

    :cond_3
    move v0, v2

    .line 21
    goto :goto_0

    :cond_4
    move v1, v2

    goto :goto_1

    .line 24
    :catch_0
    move-exception v3

    move v3, v0

    goto :goto_4

    .line 27
    :cond_5
    iget-object v3, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "LADB: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    const-string v6, "ladb"

    invoke-static {v5, v6}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v0, "off"

    :goto_7
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", Shizuku: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    const-string v5, "shz"

    invoke-static {v0, v5}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->off(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_6
    const-string v0, "off"

    :goto_8
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/x4d/magisk/Auto;->status(Landroid/content/Context;Ljava/lang/String;)V

    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/Auto$2;->val$s:Landroid/app/job/JobService;

    iget-object v1, p0, Lcom/x4d/magisk/Auto$2;->val$jp:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v1, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 29
    return-void

    .line 27
    :cond_7
    if-eqz v0, :cond_8

    const-string v0, "connected"

    goto :goto_7

    :cond_8
    const-string v0, "failed"

    goto :goto_7

    :cond_9
    if-eqz v1, :cond_a

    const-string v0, "started"

    goto :goto_8

    :cond_a
    const-string v0, "failed"

    goto :goto_8

    .line 23
    :catch_1
    move-exception v3

    goto :goto_3

    .line 25
    :catch_2
    move-exception v0

    goto :goto_6

    :cond_b
    move v0, v1

    goto :goto_5
.end method
