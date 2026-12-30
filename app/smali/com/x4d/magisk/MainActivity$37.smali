.class Lcom/x4d/magisk/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->runSigner()V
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
    .line 1060
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$37;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1063
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$37;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$700(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/SignerScreen;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1064
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$37;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$400(Lcom/x4d/magisk/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$37;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$700(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/SignerScreen;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1065
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$37;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$702(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/SignerScreen;)Lcom/x4d/magisk/SignerScreen;

    .line 1067
    :cond_0
    return-void
.end method
