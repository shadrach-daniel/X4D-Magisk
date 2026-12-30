.class Lrikka/shizuku/ShizukuRemoteProcess$1;
.super Ljava/lang/Object;
.source "ShizukuRemoteProcess.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/shizuku/ShizukuRemoteProcess;-><init>(Lmoe/shizuku/server/IRemoteProcess;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrikka/shizuku/ShizukuRemoteProcess;


# direct methods
.method constructor <init>(Lrikka/shizuku/ShizukuRemoteProcess;)V
    .locals 0

    .prologue
    .line 32
    iput-object p1, p0, Lrikka/shizuku/ShizukuRemoteProcess$1;->this$0:Lrikka/shizuku/ShizukuRemoteProcess;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    .prologue
    .line 33
    iget-object v0, p0, Lrikka/shizuku/ShizukuRemoteProcess$1;->this$0:Lrikka/shizuku/ShizukuRemoteProcess;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lrikka/shizuku/ShizukuRemoteProcess;->access$002(Lrikka/shizuku/ShizukuRemoteProcess;Lmoe/shizuku/server/IRemoteProcess;)Lmoe/shizuku/server/IRemoteProcess;

    .line 34
    const-string v0, "ShizukuRemoteProcess"

    const-string v1, "remote process is dead"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-static {}, Lrikka/shizuku/ShizukuRemoteProcess;->access$100()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lrikka/shizuku/ShizukuRemoteProcess$1;->this$0:Lrikka/shizuku/ShizukuRemoteProcess;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 37
    return-void
.end method
