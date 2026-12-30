.class Lcom/x4d/magisk/DevCard$2$1;
.super Ljava/lang/Object;
.source "DevCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevCard$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/DevCard$2;

.field final synthetic val$say:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/DevCard$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 94
    iput-object p1, p0, Lcom/x4d/magisk/DevCard$2$1;->this$0:Lcom/x4d/magisk/DevCard$2;

    iput-object p2, p0, Lcom/x4d/magisk/DevCard$2$1;->val$say:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 96
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2$1;->this$0:Lcom/x4d/magisk/DevCard$2;

    iget-object v0, v0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/DevCard$2$1;->this$0:Lcom/x4d/magisk/DevCard$2;

    iget-object v1, v1, Lcom/x4d/magisk/DevCard$2;->val$state:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/x4d/magisk/DevCard;->access$300(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 97
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2$1;->this$0:Lcom/x4d/magisk/DevCard$2;

    iget-object v0, v0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/DevCard$2$1;->val$say:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 98
    return-void
.end method
