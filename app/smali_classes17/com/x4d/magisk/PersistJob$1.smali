.class Lcom/x4d/magisk/PersistJob$1;
.super Ljava/lang/Thread;
.source "PersistJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PersistJob;->onStartJob(Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/PersistJob;

.field final synthetic val$params:Landroid/app/job/JobParameters;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/PersistJob;Landroid/app/job/JobParameters;)V
    .locals 0

    .prologue
    .line 12
    iput-object p1, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    iput-object p2, p0, Lcom/x4d/magisk/PersistJob$1;->val$params:Landroid/app/job/JobParameters;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 15
    .line 17
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x493e0

    add-long v6, v2, v4

    move v2, v1

    .line 19
    :goto_0
    iget-object v3, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    invoke-static {v3}, Lcom/x4d/magisk/PersistJob;->access$000(Lcom/x4d/magisk/PersistJob;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v3, v4, v6

    if-gez v3, :cond_5

    .line 20
    iget-object v3, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    invoke-static {v3}, Lcom/x4d/magisk/PersistAdb;->enabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 21
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    const-string v3, "Job stopped: switch or LADB is off."

    invoke-static {v2, v3}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 35
    :goto_1
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    invoke-static {v0}, Lcom/x4d/magisk/PersistJob;->access$000(Lcom/x4d/magisk/PersistJob;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 36
    iget-object v0, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FAILED after 5 min: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    invoke-static {v3}, Lcom/x4d/magisk/PersistAdb;->snapshot(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    iget-object v2, p0, Lcom/x4d/magisk/PersistJob$1;->val$params:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v2, v1}, Lcom/x4d/magisk/PersistJob;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 42
    return-void

    .line 25
    :cond_2
    add-int/lit8 v4, v2, 0x1

    .line 26
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/PersistAdb;->portOpen()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 27
    iget-object v2, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SUCCESS: port 5555 is open (try "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 38
    :catch_0
    move-exception v0

    .line 39
    iget-object v2, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "job error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 31
    :cond_3
    :try_start_2
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    .line 32
    iget-object v2, p0, Lcom/x4d/magisk/PersistJob$1;->this$0:Lcom/x4d/magisk/PersistJob;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Try "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 33
    invoke-static {}, Lcom/x4d/magisk/PersistAdb;->portOpen()Z

    move-result v2

    if-eqz v2, :cond_4

    const-wide/16 v2, 0x1f4

    :goto_3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move v2, v4

    goto/16 :goto_0

    :cond_4
    const-wide/16 v2, 0x2710

    goto :goto_3

    :cond_5
    move v0, v1

    goto/16 :goto_1
.end method
