.class public Lcom/x4d/magisk/X4dBootJob;
.super Landroid/app/job/JobService;
.source "X4dBootJob.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/x4d/magisk/Auto;->job(Landroid/app/job/JobService;Landroid/app/job/JobParameters;)Z

    move-result v0

    return v0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
