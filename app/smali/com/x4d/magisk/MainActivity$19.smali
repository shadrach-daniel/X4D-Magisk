.class Lcom/x4d/magisk/MainActivity$19;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->overlayToggled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$applicationContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 675
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$19;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$19;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 678
    const/4 v0, 0x0

    .line 680
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$19;->val$applicationContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/x4d/magisk/Caps;->grantOverlay(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 684
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$19;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$19$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$19$1;-><init>(Lcom/x4d/magisk/MainActivity$19;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 694
    return-void

    .line 681
    :catch_0
    move-exception v1

    goto :goto_0
.end method
