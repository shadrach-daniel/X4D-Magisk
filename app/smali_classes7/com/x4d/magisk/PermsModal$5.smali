.class Lcom/x4d/magisk/PermsModal$5;
.super Ljava/lang/Object;
.source "PermsModal.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PermsModal;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$box:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 284
    iput-object p1, p0, Lcom/x4d/magisk/PermsModal$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/PermsModal$5;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 2

    .prologue
    .line 286
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/PermsModal$5;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/PermsModal$5;->val$box:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/x4d/magisk/PermsModal;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 287
    :cond_0
    return-void
.end method
