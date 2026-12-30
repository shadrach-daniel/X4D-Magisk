.class Lcom/x4d/magisk/Auto$1;
.super Ljava/lang/Thread;
.source "Auto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Auto;->boot(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 15
    iput-object p1, p0, Lcom/x4d/magisk/Auto$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 15
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/Auto$1;->val$c:Landroid/content/Context;

    const-string v1, "shz"

    invoke-static {v0, v1}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/Auto$1;->val$c:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->off(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/Auto$1;->val$c:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->start(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/Auto$1;->val$c:Landroid/content/Context;

    const-string v1, "Shizuku started with root"

    invoke-static {v0, v1}, Lcom/x4d/magisk/Auto;->status(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
