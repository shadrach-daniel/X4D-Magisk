.class Lcom/x4d/magisk/ConnCard$4;
.super Ljava/lang/Object;
.source "ConnCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 148
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$4;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 151
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$4;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$300(Lcom/x4d/magisk/ConnCard;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    :goto_0
    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$4;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$400(Lcom/x4d/magisk/ConnCard;)V

    .line 153
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$4;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0}, Lcom/x4d/magisk/ConnCard;->access$500(Lcom/x4d/magisk/ConnCard;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method
