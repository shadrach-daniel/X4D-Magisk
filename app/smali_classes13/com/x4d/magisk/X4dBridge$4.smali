.class Lcom/x4d/magisk/X4dBridge$4;
.super Ljava/lang/Thread;
.source "X4dBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dBridge;->apply(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$remove:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Z)V
    .locals 0

    .prologue
    .line 191
    iput-object p1, p0, Lcom/x4d/magisk/X4dBridge$4;->val$cmd:Ljava/lang/String;

    iput-object p2, p0, Lcom/x4d/magisk/X4dBridge$4;->val$a:Landroid/app/Activity;

    iput-boolean p3, p0, Lcom/x4d/magisk/X4dBridge$4;->val$remove:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 196
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$4;->val$cmd:Ljava/lang/String;

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 201
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/X4dBridge$4;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/X4dBridge$4$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/X4dBridge$4$1;-><init>(Lcom/x4d/magisk/X4dBridge$4;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 213
    return-void

    .line 197
    :catch_0
    move-exception v0

    .line 198
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
