.class Lcom/x4d/magisk/X4dBootJob$1;
.super Ljava/lang/Thread;
.source "X4dBootJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dBootJob;->onStartJob(Landroid/app/job/JobParameters;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dBootJob;

.field final synthetic val$params:Landroid/app/job/JobParameters;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dBootJob;Landroid/app/job/JobParameters;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 10
    iput-object p1, p0, Lcom/x4d/magisk/X4dBootJob$1;->this$0:Lcom/x4d/magisk/X4dBootJob;

    iput-object p2, p0, Lcom/x4d/magisk/X4dBootJob$1;->val$params:Landroid/app/job/JobParameters;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_0

    if-nez v2, :cond_0

    const-wide/16 v2, 0xfa0

    .line 16
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 17
    iget-object v2, p0, Lcom/x4d/magisk/X4dBootJob$1;->this$0:Lcom/x4d/magisk/X4dBootJob;

    invoke-static {v2}, Lcom/x4d/magisk/X4dShz;->start(Landroid/content/Context;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 21
    :catchall_0
    :cond_0
    iget-object v1, p0, Lcom/x4d/magisk/X4dBootJob$1;->this$0:Lcom/x4d/magisk/X4dBootJob;

    iget-object p0, p0, Lcom/x4d/magisk/X4dBootJob$1;->val$params:Landroid/app/job/JobParameters;

    invoke-virtual {v1, p0, v0}, Lcom/x4d/magisk/X4dBootJob;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method
