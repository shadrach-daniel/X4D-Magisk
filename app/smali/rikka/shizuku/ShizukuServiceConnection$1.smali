.class Lrikka/shizuku/ShizukuServiceConnection$1;
.super Ljava/lang/Object;
.source "ShizukuServiceConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/shizuku/ShizukuServiceConnection;->connected(Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrikka/shizuku/ShizukuServiceConnection;

.field final synthetic val$binder:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Lrikka/shizuku/ShizukuServiceConnection;Landroid/os/IBinder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 49
    iput-object p1, p0, Lrikka/shizuku/ShizukuServiceConnection$1;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    iput-object p2, p0, Lrikka/shizuku/ShizukuServiceConnection$1;->val$binder:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 50
    iget-object v0, p0, Lrikka/shizuku/ShizukuServiceConnection$1;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-static {v0}, Lrikka/shizuku/ShizukuServiceConnection;->access$000(Lrikka/shizuku/ShizukuServiceConnection;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ServiceConnection;

    .line 51
    iget-object v2, p0, Lrikka/shizuku/ShizukuServiceConnection$1;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-static {v2}, Lrikka/shizuku/ShizukuServiceConnection;->access$100(Lrikka/shizuku/ShizukuServiceConnection;)Landroid/content/ComponentName;

    move-result-object v2

    iget-object v3, p0, Lrikka/shizuku/ShizukuServiceConnection$1;->val$binder:Landroid/os/IBinder;

    invoke-interface {v0, v2, v3}, Landroid/content/ServiceConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    goto :goto_0

    .line 53
    :cond_0
    return-void
.end method
