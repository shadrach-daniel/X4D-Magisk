.class Lcom/x4d/magisk/MainActivity$19$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$19;

.field final synthetic val$zGrantOverlay:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$19;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 684
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$19$1;->this$1:Lcom/x4d/magisk/MainActivity$19;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$19$1;->val$zGrantOverlay:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 687
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity$19$1;->val$zGrantOverlay:Z

    if-eqz v0, :cond_0

    .line 688
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$19$1;->this$1:Lcom/x4d/magisk/MainActivity$19;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$19;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->startOverlay()V

    .line 692
    :goto_0
    return-void

    .line 690
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$19$1;->this$1:Lcom/x4d/magisk/MainActivity$19;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$19;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->overlayDenied()V

    goto :goto_0
.end method
