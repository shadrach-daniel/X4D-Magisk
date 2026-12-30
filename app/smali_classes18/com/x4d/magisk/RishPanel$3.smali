.class Lcom/x4d/magisk/RishPanel$3;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->ads(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 117
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 120
    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$200(Landroid/app/Activity;)V

    .line 124
    :goto_0
    return-void

    .line 121
    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$300(Landroid/app/Activity;)V

    goto :goto_0

    .line 122
    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$400(Landroid/app/Activity;)V

    goto :goto_0

    .line 123
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$3;->val$a:Landroid/app/Activity;

    const-string v1, "settings put global private_dns_mode opportunistic"

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$100(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0
.end method
