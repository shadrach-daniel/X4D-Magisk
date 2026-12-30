.class Lrikka/shizuku/ShizukuServiceConnection$3;
.super Ljava/lang/Object;
.source "ShizukuServiceConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/shizuku/ShizukuServiceConnection;->died()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrikka/shizuku/ShizukuServiceConnection;


# direct methods
.method constructor <init>(Lrikka/shizuku/ShizukuServiceConnection;)V
    .locals 0

    .prologue
    .line 72
    iput-object p1, p0, Lrikka/shizuku/ShizukuServiceConnection$3;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 73
    iget-object v0, p0, Lrikka/shizuku/ShizukuServiceConnection$3;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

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

    .line 74
    iget-object v2, p0, Lrikka/shizuku/ShizukuServiceConnection$3;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-static {v2}, Lrikka/shizuku/ShizukuServiceConnection;->access$100(Lrikka/shizuku/ShizukuServiceConnection;)Landroid/content/ComponentName;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    goto :goto_0

    .line 77
    :cond_0
    iget-object v0, p0, Lrikka/shizuku/ShizukuServiceConnection$3;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-static {v0}, Lrikka/shizuku/ShizukuServiceConnection;->access$000(Lrikka/shizuku/ShizukuServiceConnection;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 78
    iget-object v0, p0, Lrikka/shizuku/ShizukuServiceConnection$3;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-static {v0}, Lrikka/shizuku/ShizukuServiceConnections;->remove(Lrikka/shizuku/ShizukuServiceConnection;)V

    .line 79
    return-void
.end method
