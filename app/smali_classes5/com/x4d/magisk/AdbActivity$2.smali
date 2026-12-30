.class Lcom/x4d/magisk/AdbActivity$2;
.super Ljava/lang/Object;
.source "AdbActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbActivity;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$info:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 36
    iput-object p1, p0, Lcom/x4d/magisk/AdbActivity$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/AdbActivity$2;->val$info:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity$2;->val$info:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/x4d/magisk/Hz;->pick(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method
