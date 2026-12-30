.class Lcom/x4d/magisk/AdbActivity$5;
.super Ljava/lang/Thread;
.source "AdbActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbActivity;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/AdbActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/AdbActivity;)V
    .locals 0

    .prologue
    .line 82
    iput-object p1, p0, Lcom/x4d/magisk/AdbActivity$5;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 84
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    .line 85
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$5;->this$0:Lcom/x4d/magisk/AdbActivity;

    new-instance v1, Lcom/x4d/magisk/AdbActivity$5$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/AdbActivity$5$1;-><init>(Lcom/x4d/magisk/AdbActivity$5;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/AdbActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 86
    return-void
.end method
