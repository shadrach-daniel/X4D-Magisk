.class Lcom/x4d/magisk/Bomm$2;
.super Ljava/lang/Thread;
.source "Bomm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Bomm;->run(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 90
    iput-object p1, p0, Lcom/x4d/magisk/Bomm$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 93
    .line 96
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/Bomm$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/Bomm;->access$000(Landroid/app/Activity;)Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    move-object v0, v1

    .line 102
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/Bomm$2;->val$activity:Landroid/app/Activity;

    new-instance v3, Lcom/x4d/magisk/Bomm$2$1;

    invoke-direct {v3, p0, v2, v0}, Lcom/x4d/magisk/Bomm$2$1;-><init>(Lcom/x4d/magisk/Bomm$2;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 108
    return-void

    .line 97
    :catch_0
    move-exception v0

    .line 98
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v1

    goto :goto_0
.end method
