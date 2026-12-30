.class Lcom/x4d/magisk/DevHome$3$1;
.super Ljava/lang/Object;
.source "DevHome.java"

# interfaces
.implements Lcom/x4d/magisk/DevAuto$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevHome$3;->onChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/DevHome$3;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/DevHome$3;)V
    .locals 0

    .prologue
    .line 130
    iput-object p1, p0, Lcom/x4d/magisk/DevHome$3$1;->this$0:Lcom/x4d/magisk/DevHome$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(ZLjava/lang/String;)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 132
    if-eqz p1, :cond_0

    .line 133
    sput-boolean v2, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 134
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3$1;->this$0:Lcom/x4d/magisk/DevHome$3;

    iget-object v0, v0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z

    .line 135
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3$1;->this$0:Lcom/x4d/magisk/DevHome$3;

    iget-object v0, v0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    const-string v1, "Developer options switched on."

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 140
    :goto_0
    return-void

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3$1;->this$0:Lcom/x4d/magisk/DevHome$3;

    iget-object v0, v0, Lcom/x4d/magisk/DevHome$3;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0, v2, v3}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 138
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3$1;->this$0:Lcom/x4d/magisk/DevHome$3;

    iget-object v0, v0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    const-string v1, "Could not grant the permission. Connect LADB or start Shizuku first."

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
