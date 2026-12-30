.class Lcom/x4d/magisk/QuickActions$2;
.super Ljava/lang/Object;
.source "QuickActions.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/QuickActions;->runAsync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$done:Ljava/lang/Runnable;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 86
    iput-object p1, p0, Lcom/x4d/magisk/QuickActions$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/x4d/magisk/QuickActions$2;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/QuickActions$2;->val$done:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 89
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/QuickActions$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/x4d/magisk/QuickActions$2;->val$key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/QuickActions;->run(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    iget-object v0, p0, Lcom/x4d/magisk/QuickActions$2;->val$done:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/x4d/magisk/QuickActions$2;->val$done:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 95
    :cond_0
    return-void

    .line 91
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/x4d/magisk/QuickActions$2;->val$done:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    .line 92
    iget-object v1, p0, Lcom/x4d/magisk/QuickActions$2;->val$done:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 94
    :cond_1
    throw v0
.end method
