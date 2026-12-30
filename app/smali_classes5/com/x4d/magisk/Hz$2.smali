.class Lcom/x4d/magisk/Hz$2;
.super Ljava/lang/Thread;
.source "Hz.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Hz;->apply(Landroid/app/Activity;ILandroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$i:I

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ILandroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 305
    iput p1, p0, Lcom/x4d/magisk/Hz$2;->val$i:I

    iput-object p2, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/x4d/magisk/Hz$2;->val$textView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 310
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 311
    const-string v0, "Connect LADB or Shizuku first"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 326
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/Hz$2$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/Hz$2$1;-><init>(Lcom/x4d/magisk/Hz$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 333
    return-void

    .line 313
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/x4d/magisk/Hz$2;->val$i:I

    if-lez v0, :cond_1

    .line 314
    iget-object v0, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/Hz$2;->val$i:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/Hz;->force(Landroid/content/Context;I)V

    .line 318
    :goto_1
    iget-object v0, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    const-string v1, "forceFps"

    iget v2, p0, Lcom/x4d/magisk/Hz$2;->val$i:I

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 319
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Lcom/x4d/magisk/Hz$2;->sleep(J)V

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen now: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/x4d/magisk/Hz;->display(Landroid/content/Context;)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz. Applied once, no background task."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 316
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/Hz;->release(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 322
    :catch_0
    move-exception v0

    .line 323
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
