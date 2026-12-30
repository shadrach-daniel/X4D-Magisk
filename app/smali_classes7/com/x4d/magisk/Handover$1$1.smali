.class Lcom/x4d/magisk/Handover$1$1;
.super Ljava/lang/Object;
.source "Handover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Handover$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/Handover$1;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Handover$1;)V
    .locals 0

    .prologue
    .line 100
    iput-object p1, p0, Lcom/x4d/magisk/Handover$1$1;->this$0:Lcom/x4d/magisk/Handover$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/Handover$1$1;->this$0:Lcom/x4d/magisk/Handover$1;

    iget-object v0, v0, Lcom/x4d/magisk/Handover$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/x4d/magisk/Handover$1$1;->this$0:Lcom/x4d/magisk/Handover$1;

    iget-object v0, v0, Lcom/x4d/magisk/Handover$1;->val$app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 105
    const-string v1, "development_settings_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 106
    const-string v1, "adb_wifi_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 107
    const-string v1, "adb_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/Handover$1$1;->this$0:Lcom/x4d/magisk/Handover$1;

    iget-object v0, v0, Lcom/x4d/magisk/Handover$1;->val$app:Landroid/content/Context;

    const-string v1, "Tick \"Keep app data\" before you tap OK."

    invoke-static {v0, v1}, Lcom/x4d/magisk/Handover;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 112
    iget-object v0, p0, Lcom/x4d/magisk/Handover$1$1;->this$0:Lcom/x4d/magisk/Handover$1;

    iget-object v0, v0, Lcom/x4d/magisk/Handover$1;->val$app:Landroid/content/Context;

    const-string v1, "Finish removing X4D Magisk"

    const-string v2, "Tap, then tick \"Keep app data\" and OK."

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Nudge;->uninstallDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    return-void

    .line 109
    :catch_0
    move-exception v0

    goto :goto_0
.end method
