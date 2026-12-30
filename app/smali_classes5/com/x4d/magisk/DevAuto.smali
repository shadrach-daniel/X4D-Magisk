.class public final Lcom/x4d/magisk/DevAuto;
.super Ljava/lang/Object;
.source "DevAuto.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/DevAuto$Done;
    }
.end annotation


# static fields
.field public static volatile manualOff:Z

.field private static volatile running:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .prologue
    .line 13
    sput-boolean p0, Lcom/x4d/magisk/DevAuto;->running:Z

    return p0
.end method

.method public static can(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 63
    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static devOn(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 74
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "development_settings_enabled"

    invoke-static {v1, v2}, Lcom/x4d/magisk/DevAuto;->get(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static disable(Landroid/content/Context;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 101
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 105
    :goto_0
    return v0

    .line 102
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 103
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_1

    const-string v2, "adb_wifi_enabled"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 104
    :cond_1
    const-string v2, "adb_enabled"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 105
    const-string v2, "development_settings_enabled"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    goto :goto_0
.end method

.method public static disableMaster(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 96
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "development_settings_enabled"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    goto :goto_0
.end method

.method public static enable(Landroid/content/Context;)Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 86
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 91
    :cond_0
    :goto_0
    return v0

    .line 87
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 88
    const-string v0, "development_settings_enabled"

    invoke-static {v1, v0, v4}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    .line 89
    const-string v2, "adb_enabled"

    invoke-static {v1, v2, v4}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    and-int/2addr v0, v2

    .line 90
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    const-string v2, "adb_wifi_enabled"

    invoke-static {v1, v2, v4}, Lcom/x4d/magisk/DevAuto;->put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0
.end method

.method private static get(Landroid/content/ContentResolver;Ljava/lang/String;)I
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 67
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static grant(Landroid/app/Activity;Lcom/x4d/magisk/DevAuto$Done;)V
    .locals 2

    .prologue
    .line 25
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Lcom/x4d/magisk/DevAuto$Done;->done(ZLjava/lang/String;)V

    .line 42
    :goto_0
    return-void

    .line 26
    :cond_0
    new-instance v0, Lcom/x4d/magisk/DevAuto$1;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/DevAuto$1;-><init>(Landroid/app/Activity;Lcom/x4d/magisk/DevAuto$Done;)V

    .line 41
    invoke-virtual {v0}, Lcom/x4d/magisk/DevAuto$1;->start()V

    goto :goto_0
.end method

.method public static onBoot(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 111
    :try_start_0
    const-string v0, "devAuto"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 136
    :cond_0
    :goto_0
    return-void

    .line 112
    :cond_1
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z

    .line 113
    sget-boolean v0, Lcom/x4d/magisk/DevAuto;->running:Z

    if-nez v0, :cond_0

    .line 114
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/DevAuto;->running:Z

    .line 115
    new-instance v0, Lcom/x4d/magisk/DevAuto$2;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/DevAuto$2;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 134
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static openSettings(Landroid/app/Activity;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 47
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->devOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    .line 51
    :cond_0
    :goto_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 60
    :goto_1
    return-void

    .line 52
    :catch_0
    move-exception v0

    .line 54
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.DEVICE_INFO_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 55
    const-string v0, "Developer options is hidden. Tap Build number 7 times to unlock it."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 56
    :catch_1
    move-exception v0

    .line 57
    const-string v0, "Could not open Settings."

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 48
    :catch_2
    move-exception v0

    goto :goto_0
.end method

.method private static put(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .locals 1

    .prologue
    .line 71
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 79
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Permission missing: WRITE_SECURE_SETTINGS is not granted yet."

    .line 80
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Developer options: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->devOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ON"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nUSB debugging: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 81
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->usbOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "ON"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nWireless debugging: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 82
    invoke-static {p0}, Lcom/x4d/magisk/DevAuto;->wifiOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "ON"

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 80
    :cond_1
    const-string v0, "OFF"

    goto :goto_1

    .line 81
    :cond_2
    const-string v0, "OFF"

    goto :goto_2

    .line 82
    :cond_3
    const-string v0, "OFF"

    goto :goto_3
.end method

.method public static usbOn(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "adb_enabled"

    invoke-static {v1, v2}, Lcom/x4d/magisk/DevAuto;->get(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static wifiOn(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 76
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "adb_wifi_enabled"

    invoke-static {v1, v2}, Lcom/x4d/magisk/DevAuto;->get(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
