.class Lcom/x4d/magisk/SignerScreen$2;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;)V
    .locals 0

    .prologue
    .line 81
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$2;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 84
    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$2;->this$0:Lcom/x4d/magisk/SignerScreen;

    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$2;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$000(Lcom/x4d/magisk/SignerScreen;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v1, v0}, Lcom/x4d/magisk/SignerScreen;->access$002(Lcom/x4d/magisk/SignerScreen;Z)Z

    .line 85
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$2;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$100(Lcom/x4d/magisk/SignerScreen;)V

    .line 86
    return-void

    .line 84
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
