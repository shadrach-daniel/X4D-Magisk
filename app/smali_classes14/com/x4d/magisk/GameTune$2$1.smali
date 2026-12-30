.class Lcom/x4d/magisk/GameTune$2$1;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GameTune$2;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$2;)V
    .locals 0

    .prologue
    .line 135
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 138
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    .line 139
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    const-string v1, "Needs Android 12 or newer"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 158
    :goto_0
    return-void

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2$1;->this$0:Lcom/x4d/magisk/GameTune$2;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/x4d/magisk/GameTune$2$1$1;

    invoke-direct {v1, p0, p2}, Lcom/x4d/magisk/GameTune$2$1$1;-><init>(Lcom/x4d/magisk/GameTune$2$1;I)V

    invoke-static {v0, v1}, Lcom/x4d/magisk/GameTune;->access$500(Landroid/app/Activity;Lcom/x4d/magisk/GameTune$Job;)V

    goto :goto_0
.end method
