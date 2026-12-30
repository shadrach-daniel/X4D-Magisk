.class Lcom/x4d/magisk/MainActivity$53;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->scanGames()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$z:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1465
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$53;->val$z:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1468
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-boolean v1, p0, Lcom/x4d/magisk/MainActivity$53;->val$z:Z

    invoke-static {v0, v1}, Lcom/x4d/magisk/Games;->scan(Landroid/content/Context;Z)Ljava/util/List;

    move-result-object v0

    .line 1469
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$53$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$53$1;-><init>(Lcom/x4d/magisk/MainActivity$53;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1480
    return-void
.end method
