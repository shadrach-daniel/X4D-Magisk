.class Lrikka/shizuku/ShizukuServiceConnection$2;
.super Ljava/lang/Object;
.source "ShizukuServiceConnection.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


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


# direct methods
.method constructor <init>(Lrikka/shizuku/ShizukuServiceConnection;)V
    .locals 0

    .prologue
    .line 60
    iput-object p1, p0, Lrikka/shizuku/ShizukuServiceConnection$2;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lrikka/shizuku/ShizukuServiceConnection$2;->this$0:Lrikka/shizuku/ShizukuServiceConnection;

    invoke-virtual {v0}, Lrikka/shizuku/ShizukuServiceConnection;->died()V

    return-void
.end method
