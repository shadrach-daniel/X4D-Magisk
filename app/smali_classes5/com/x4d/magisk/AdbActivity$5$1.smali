.class Lcom/x4d/magisk/AdbActivity$5$1;
.super Ljava/lang/Object;
.source "AdbActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/AdbActivity$5;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/AdbActivity$5;)V
    .locals 0

    .prologue
    .line 85
    iput-object p1, p0, Lcom/x4d/magisk/AdbActivity$5$1;->this$1:Lcom/x4d/magisk/AdbActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$5$1;->this$1:Lcom/x4d/magisk/AdbActivity$5;

    iget-object v0, v0, Lcom/x4d/magisk/AdbActivity$5;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-static {v0}, Lcom/x4d/magisk/AdbActivity;->access$000(Lcom/x4d/magisk/AdbActivity;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
