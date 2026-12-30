.class Lcom/x4d/magisk/DevCard$2;
.super Ljava/lang/Thread;
.source "DevCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevCard;->run(Landroid/app/Activity;ILandroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$state:Landroid/widget/TextView;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 53
    iput-object p1, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    iput p2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    iput-object p3, p0, Lcom/x4d/magisk/DevCard$2;->val$state:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 57
    :try_start_0
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v2

    if-ne v2, v5, :cond_0

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pm grant "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    :cond_0
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 61
    const-string v0, "Permission needed once: turn on Wireless debugging and tap Reconnect, then try again."
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/DevCard$2$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/DevCard$2$1;-><init>(Lcom/x4d/magisk/DevCard$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 100
    return-void

    .line 62
    :cond_1
    :try_start_1
    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-nez v2, :cond_2

    .line 63
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v1, "development_settings_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 64
    const-string v0, "Developer on."

    goto :goto_0

    .line 65
    :cond_2
    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-ne v2, v1, :cond_3

    .line 66
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v1, "development_settings_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 67
    const-string v0, "Developer off."

    goto :goto_0

    .line 68
    :cond_3
    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-eq v2, v5, :cond_4

    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-ne v2, v6, :cond_9

    .line 69
    :cond_4
    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-ne v2, v6, :cond_5

    move v2, v1

    :goto_1
    sput-boolean v2, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 70
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v3, "adb_wifi_enabled"

    iget v4, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-ne v4, v5, :cond_6

    :goto_2
    invoke-static {v2, v3, v1}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 71
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 72
    iget v0, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    if-ne v0, v6, :cond_7

    const-string v0, "Wireless debugging off."

    goto :goto_0

    :cond_5
    move v2, v0

    .line 69
    goto :goto_1

    :cond_6
    move v1, v0

    .line 70
    goto :goto_2

    .line 73
    :cond_7
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v1, "adb_wifi_enabled"

    invoke-static {v0, v1}, Lcom/x4d/magisk/DevCard;->access$200(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "Wireless debugging on."

    goto :goto_0

    :cond_8
    const-string v0, "Join Wi-Fi first."

    goto :goto_0

    .line 74
    :cond_9
    iget v2, p0, Lcom/x4d/magisk/DevCard$2;->val$which:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_f

    .line 75
    const/4 v2, 0x0

    sput-boolean v2, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 76
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v3, "development_settings_enabled"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 77
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v3, "adb_enabled"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 78
    iget-object v2, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v3, "adb_wifi_enabled"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 79
    const-wide/16 v2, 0xfa0

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 80
    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v2

    if-nez v2, :cond_a

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_a
    move v0, v1

    .line 81
    :cond_b
    if-nez v0, :cond_c

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v1

    if-ne v1, v5, :cond_d

    :cond_c
    const-string v1, "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"

    invoke-static {v1}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 82
    :cond_d
    if-eqz v0, :cond_e

    const-string v0, "LADB connected, Shizuku started if installed."

    goto/16 :goto_0

    .line 83
    :cond_e
    const-string v0, "Debugging on. Join Wi-Fi and tap Reconnect."

    goto/16 :goto_0

    .line 85
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 86
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v1, "adb_wifi_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 87
    iget-object v0, p0, Lcom/x4d/magisk/DevCard$2;->val$a:Landroid/app/Activity;

    const-string v1, "adb_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/DevCard;->access$100(Landroid/app/Activity;Ljava/lang/String;I)V

    .line 88
    const-string v0, "LADB and Shizuku off."
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 90
    :catch_0
    move-exception v0

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0
.end method
