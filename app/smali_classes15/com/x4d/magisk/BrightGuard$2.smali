.class Lcom/x4d/magisk/BrightGuard$2;
.super Ljava/lang/Object;
.source "BrightGuard.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/BrightGuard;->pick(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 103
    iput-object p1, p0, Lcom/x4d/magisk/BrightGuard$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/BrightGuard$2;->val$value:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 105
    iget-object v0, p0, Lcom/x4d/magisk/BrightGuard$2;->val$a:Landroid/app/Activity;

    const-string v1, "hdrGuard"

    invoke-static {v0, v1, p2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 106
    iget-object v0, p0, Lcom/x4d/magisk/BrightGuard$2;->val$value:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/x4d/magisk/BrightGuard;->access$100()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u203a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    new-instance v0, Lcom/x4d/magisk/BrightGuard$2$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/BrightGuard$2$1;-><init>(Lcom/x4d/magisk/BrightGuard$2;)V

    .line 117
    invoke-virtual {v0}, Lcom/x4d/magisk/BrightGuard$2$1;->start()V

    .line 118
    return-void
.end method
