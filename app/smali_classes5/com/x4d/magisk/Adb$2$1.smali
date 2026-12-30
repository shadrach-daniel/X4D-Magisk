.class Lcom/x4d/magisk/Adb$2$1;
.super Ljava/lang/Object;
.source "Adb.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Adb$2;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/Adb$2;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Adb$2;)V
    .locals 0

    .prologue
    .line 83
    iput-object p1, p0, Lcom/x4d/magisk/Adb$2$1;->this$0:Lcom/x4d/magisk/Adb$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 0

    .prologue
    .line 94
    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 3

    .prologue
    .line 86
    invoke-static {p1}, Lcom/x4d/magisk/Adb;->local(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/x4d/magisk/Adb$2$1;->this$0:Lcom/x4d/magisk/Adb$2;

    iget-object v0, v0, Lcom/x4d/magisk/Adb$2;->val$iArr:[I

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v2

    aput v2, v0, v1

    .line 88
    iget-object v0, p0, Lcom/x4d/magisk/Adb$2$1;->this$0:Lcom/x4d/magisk/Adb$2;

    iget-object v0, v0, Lcom/x4d/magisk/Adb$2;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 90
    :cond_0
    return-void
.end method
