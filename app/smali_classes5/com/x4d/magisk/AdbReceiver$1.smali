.class Lcom/x4d/magisk/AdbReceiver$1;
.super Ljava/lang/Thread;
.source "AdbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/AdbReceiver;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$pr:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/AdbReceiver;Ljava/lang/String;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .prologue
    .line 26
    iput-object p1, p0, Lcom/x4d/magisk/AdbReceiver$1;->this$0:Lcom/x4d/magisk/AdbReceiver;

    iput-object p2, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$c:Landroid/content/Context;

    iput-object p4, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 28
    iget-object v0, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$code:Ljava/lang/String;

    invoke-static {v0}, Lcom/x4d/magisk/Adb;->pair(Ljava/lang/String;)Z

    move-result v0

    .line 29
    iget-object v1, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$c:Landroid/content/Context;

    sget-object v2, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/AdbReceiver;->notify(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 30
    iget-object v0, p0, Lcom/x4d/magisk/AdbReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 31
    return-void

    .line 29
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
