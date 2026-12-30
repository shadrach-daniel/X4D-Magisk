.class Lcom/x4d/magisk/AdbActivity$3;
.super Ljava/lang/Object;
.source "AdbActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/AdbActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/AdbActivity;)V
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 59
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-static {v0}, Lcom/x4d/magisk/AdbActivity;->access$000(Lcom/x4d/magisk/AdbActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Needs Android 11 or newer."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    :goto_0
    return-void

    .line 60
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/AdbActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    new-array v1, v4, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1, v4}, Lcom/x4d/magisk/AdbActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    const-string v1, "Open the pairing popup, then enter the code here"

    invoke-static {v0, v1, v4}, Lcom/x4d/magisk/AdbReceiver;->notify(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 66
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/AdbActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 67
    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$3;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-static {v0}, Lcom/x4d/magisk/AdbActivity;->access$000(Lcom/x4d/magisk/AdbActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Open Developer options manually."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method
