.class Lcom/x4d/magisk/MainActivity$39;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickOvlApps()V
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
    .line 1088
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$39;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1091
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$39;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/x4d/magisk/Games;->scan(Landroid/content/Context;Z)Ljava/util/List;

    move-result-object v0

    .line 1092
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$39;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$39$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$39$1;-><init>(Lcom/x4d/magisk/MainActivity$39;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1098
    return-void
.end method
