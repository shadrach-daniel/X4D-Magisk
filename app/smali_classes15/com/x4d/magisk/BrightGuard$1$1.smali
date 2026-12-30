.class Lcom/x4d/magisk/BrightGuard$1$1;
.super Ljava/lang/Object;
.source "BrightGuard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/BrightGuard$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/BrightGuard$1;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/BrightGuard$1;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 83
    iput-object p1, p0, Lcom/x4d/magisk/BrightGuard$1$1;->this$0:Lcom/x4d/magisk/BrightGuard$1;

    iput-object p2, p0, Lcom/x4d/magisk/BrightGuard$1$1;->val$value:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/x4d/magisk/BrightGuard$1$1;->this$0:Lcom/x4d/magisk/BrightGuard$1;

    iget-object v0, v0, Lcom/x4d/magisk/BrightGuard$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/BrightGuard$1$1;->val$value:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/x4d/magisk/BrightGuard;->access$200(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 86
    return-void
.end method
