.class Lcom/x4d/magisk/Adb$2;
.super Ljava/lang/Object;
.source "Adb.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Adb;->findPort(Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$iArr:[I

.field final synthetic val$nsdManager:Landroid/net/nsd/NsdManager;


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdManager;[ILjava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 80
    iput-object p1, p0, Lcom/x4d/magisk/Adb$2;->val$nsdManager:Landroid/net/nsd/NsdManager;

    iput-object p2, p0, Lcom/x4d/magisk/Adb$2;->val$iArr:[I

    iput-object p3, p0, Lcom/x4d/magisk/Adb$2;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 100
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 104
    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .prologue
    .line 83
    iget-object v0, p0, Lcom/x4d/magisk/Adb$2;->val$nsdManager:Landroid/net/nsd/NsdManager;

    new-instance v1, Lcom/x4d/magisk/Adb$2$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/Adb$2$1;-><init>(Lcom/x4d/magisk/Adb$2;)V

    invoke-virtual {v0, p1, v1}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V

    .line 96
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .prologue
    .line 108
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/x4d/magisk/Adb$2;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 113
    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 117
    return-void
.end method
