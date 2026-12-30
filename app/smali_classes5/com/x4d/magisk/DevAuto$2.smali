.class Lcom/x4d/magisk/DevAuto$2;
.super Ljava/lang/Thread;
.source "DevAuto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevAuto;->onBoot(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 115
    iput-object p1, p0, Lcom/x4d/magisk/DevAuto$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 118
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x1d4c0

    add-long/2addr v0, v2

    .line 119
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_1

    .line 120
    iget-object v2, p0, Lcom/x4d/magisk/DevAuto$2;->val$ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z

    .line 121
    iget-object v2, p0, Lcom/x4d/magisk/DevAuto$2;->val$ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->wifiOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_2

    .line 122
    :cond_0
    const-wide/16 v2, 0xfa0

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 123
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-eqz v2, :cond_2

    .line 129
    :cond_1
    invoke-static {v4}, Lcom/x4d/magisk/DevAuto;->access$002(Z)Z

    .line 131
    :goto_1
    return-void

    .line 125
    :cond_2
    const-wide/16 v2, 0x1388

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 127
    :catch_0
    move-exception v0

    .line 129
    invoke-static {v4}, Lcom/x4d/magisk/DevAuto;->access$002(Z)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v4}, Lcom/x4d/magisk/DevAuto;->access$002(Z)Z

    .line 130
    throw v0
.end method
