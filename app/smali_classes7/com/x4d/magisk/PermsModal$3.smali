.class Lcom/x4d/magisk/PermsModal$3;
.super Ljava/lang/Object;
.source "PermsModal.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PermsModal;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$it:Lcom/x4d/magisk/PermsModal$Item;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 249
    iput-object p1, p0, Lcom/x4d/magisk/PermsModal$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/PermsModal$3;->val$it:Lcom/x4d/magisk/PermsModal$Item;

    iput-object p3, p0, Lcom/x4d/magisk/PermsModal$3;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 250
    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$3;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/PermsModal$3;->val$it:Lcom/x4d/magisk/PermsModal$Item;

    iget-object v2, p0, Lcom/x4d/magisk/PermsModal$3;->val$refresh:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/PermsModal;->access$100(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V

    return-void
.end method
