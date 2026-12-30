.class Lcom/x4d/magisk/FpsOverlay$3;
.super Ljava/lang/Object;
.source "FpsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/FpsOverlay;->stop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/FpsOverlay;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/FpsOverlay;)V
    .locals 0

    .prologue
    .line 94
    iput-object p1, p0, Lcom/x4d/magisk/FpsOverlay$3;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay$3;->this$0:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->removeView()V

    .line 98
    return-void
.end method
