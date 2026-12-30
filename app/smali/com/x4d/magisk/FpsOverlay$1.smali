.class Lcom/x4d/magisk/FpsOverlay$1;
.super Ljava/lang/Object;
.source "FpsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/FpsOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/FpsOverlay;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/FpsOverlay;)V
    .locals 0

    .prologue
    .line 45
    iput-object p1, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 48
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$000(Lcom/x4d/magisk/FpsOverlay;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 50
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$100(Lcom/x4d/magisk/FpsOverlay;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 51
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->sample()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v0}, Lcom/x4d/magisk/FpsOverlay;->access$200(Lcom/x4d/magisk/FpsOverlay;)Landroid/os/Handler;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay$1;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-static {v1}, Lcom/x4d/magisk/FpsOverlay;->access$000(Lcom/x4d/magisk/FpsOverlay;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 58
    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 61
    :cond_2
    return-void

    .line 54
    :catch_0
    move-exception v0

    goto :goto_0
.end method
