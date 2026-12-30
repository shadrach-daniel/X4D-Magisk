.class Lcom/x4d/magisk/MainActivity$46;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->setup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;)V
    .locals 0

    .prologue
    .line 1227
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1230
    const/4 v0, 0x0

    .line 1232
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v1}, Lcom/x4d/magisk/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Caps;->setup(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 1236
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$46$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$46$1;-><init>(Lcom/x4d/magisk/MainActivity$46;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1251
    return-void

    .line 1233
    :catch_0
    move-exception v1

    goto :goto_0
.end method
