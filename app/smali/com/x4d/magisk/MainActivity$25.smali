.class Lcom/x4d/magisk/MainActivity$25;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->runJunkClean()V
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
    .line 815
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$25;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$25;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 818
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$25;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->grantStorage(Landroid/content/Context;)Z

    move-result v0

    .line 819
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$25;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$25$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$25$1;-><init>(Lcom/x4d/magisk/MainActivity$25;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 830
    return-void
.end method
