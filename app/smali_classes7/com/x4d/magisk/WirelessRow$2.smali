.class Lcom/x4d/magisk/WirelessRow$2;
.super Ljava/lang/Object;
.source "WirelessRow.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/WirelessRow;->add(Landroid/app/Activity;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$refresh:Ljava/lang/Runnable;

.field final synthetic val$toggle:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/x4d/magisk/Toggle;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 38
    iput-object p1, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/WirelessRow$2;->val$toggle:Lcom/x4d/magisk/Toggle;

    iput-object p3, p0, Lcom/x4d/magisk/WirelessRow$2;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 40
    iget-object v2, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 41
    iget-object v0, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    const-string v2, "Permission needed first. Tap Set up permissions."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 51
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/WirelessRow$2;->val$toggle:Lcom/x4d/magisk/Toggle;

    iget-object v1, p0, Lcom/x4d/magisk/WirelessRow$2;->val$refresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Lcom/x4d/magisk/Toggle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 52
    return-void

    .line 44
    :cond_1
    if-nez p1, :cond_3

    move v2, v1

    :goto_1
    :try_start_0
    sput-boolean v2, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 45
    iget-object v2, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "adb_wifi_enabled"

    if-eqz p1, :cond_2

    move v0, v1

    :cond_2
    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 46
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    const-string v2, "Stays on only while connected to Wi-Fi."

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 47
    :catch_0
    move-exception v0

    .line 48
    iget-object v2, p0, Lcom/x4d/magisk/WirelessRow$2;->val$a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_3
    move v2, v0

    .line 44
    goto :goto_1
.end method
