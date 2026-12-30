.class Lcom/x4d/magisk/Hz$2$1;
.super Ljava/lang/Object;
.source "Hz.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Hz$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/Hz$2;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Hz$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 326
    iput-object p1, p0, Lcom/x4d/magisk/Hz$2$1;->this$0:Lcom/x4d/magisk/Hz$2;

    iput-object p2, p0, Lcom/x4d/magisk/Hz$2$1;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 329
    iget-object v0, p0, Lcom/x4d/magisk/Hz$2$1;->this$0:Lcom/x4d/magisk/Hz$2;

    iget-object v0, v0, Lcom/x4d/magisk/Hz$2;->val$textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/Hz$2$1;->this$0:Lcom/x4d/magisk/Hz$2;

    iget-object v1, v1, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/x4d/magisk/Hz;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    iget-object v0, p0, Lcom/x4d/magisk/Hz$2$1;->this$0:Lcom/x4d/magisk/Hz$2;

    iget-object v0, v0, Lcom/x4d/magisk/Hz$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/Hz$2$1;->val$str:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 331
    return-void
.end method
