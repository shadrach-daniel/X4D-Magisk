.class Lcom/x4d/magisk/RishPanel$1;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$item:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 53
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$1;->val$a:Landroid/app/Activity;

    iput p2, p0, Lcom/x4d/magisk/RishPanel$1;->val$item:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 55
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$1;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/RishPanel$1;->val$item:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$000(Landroid/app/Activity;I)V

    return-void
.end method
