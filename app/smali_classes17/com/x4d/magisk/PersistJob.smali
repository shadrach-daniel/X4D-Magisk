.class public Lcom/x4d/magisk/PersistJob;
.super Landroid/app/job/JobService;
.source "PersistJob.java"


# instance fields
.field private volatile stop:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/PersistJob;)Z
    .locals 1

    .prologue
    .line 6
    iget-boolean v0, p0, Lcom/x4d/magisk/PersistJob;->stop:Z

    return v0
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    .prologue
    .line 11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/x4d/magisk/PersistJob;->stop:Z

    .line 12
    new-instance v0, Lcom/x4d/magisk/PersistJob$1;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/PersistJob$1;-><init>(Lcom/x4d/magisk/PersistJob;Landroid/app/job/JobParameters;)V

    .line 43
    invoke-virtual {v0}, Lcom/x4d/magisk/PersistJob$1;->start()V

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 49
    iput-boolean v1, p0, Lcom/x4d/magisk/PersistJob;->stop:Z

    .line 50
    const-string v0, "Android stopped the job (network lost?). It will retry."

    invoke-static {p0, v0}, Lcom/x4d/magisk/PersistAdb;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 51
    return v1
.end method
