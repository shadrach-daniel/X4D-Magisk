.class Lcom/x4d/magisk/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->showTab(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 379
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$6;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$6;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 382
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$6;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$200(Lcom/x4d/magisk/MainActivity;)[Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$6;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$300(Lcom/x4d/magisk/MainActivity;)I

    move-result v1

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$6;->val$view:Landroid/view/View;

    if-eq v0, v1, :cond_0

    .line 383
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$6;->val$view:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 385
    :cond_0
    return-void
.end method
