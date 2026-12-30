.class public final Lcom/x4d/magisk/X4dBridge;
.super Ljava/lang/Object;
.source "X4dBridge.java"


# static fields
.field private static final MARK:Ljava/lang/String; = "x4d-bridge"

.field static final PKG:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field private static final TMP:Ljava/lang/String; = "/data/local/tmp/x4d-bridge.apk"

.field private static final VERSION:Ljava/lang/String; = "x4d-bridge-1.1"

.field private static volatile working:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/X4dBridge;->installCommand(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .prologue
    .line 21
    sput-boolean p0, Lcom/x4d/magisk/X4dBridge;->working:Z

    return p0
.end method

.method public static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 2

    .prologue
    .line 53
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 54
    const-string v1, "Let other apps detect Shizuku"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 55
    new-instance v1, Lcom/x4d/magisk/X4dBridge$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dBridge$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    return-void
.end method

.method static apply(Landroid/app/Activity;Z)V
    .locals 2

    .prologue
    .line 187
    if-eqz p1, :cond_0

    const-string v0, "Removing..."

    :goto_0
    invoke-static {p0, v0}, Lcom/x4d/magisk/X4dBridge;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 189
    invoke-static {p0}, Lcom/x4d/magisk/X4dBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "removed"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 190
    if-eqz p1, :cond_1

    const-string v0, "pm uninstall moe.shizuku.privileged.api 2>&1"

    .line 191
    :goto_1
    new-instance v1, Lcom/x4d/magisk/X4dBridge$4;

    invoke-direct {v1, v0, p0, p1}, Lcom/x4d/magisk/X4dBridge$4;-><init>(Ljava/lang/String;Landroid/app/Activity;Z)V

    .line 214
    invoke-virtual {v1}, Lcom/x4d/magisk/X4dBridge$4;->start()V

    .line 215
    return-void

    .line 187
    :cond_0
    const-string v0, "Installing..."

    goto :goto_0

    .line 190
    :cond_1
    invoke-static {p0}, Lcom/x4d/magisk/X4dBridge;->installCommand(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method static ask(Landroid/app/Activity;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 145
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 148
    :try_start_0
    const-string v1, "moe.shizuku.privileged.api"

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    const/4 v1, 0x1

    .line 153
    :goto_0
    if-eqz v1, :cond_0

    invoke-static {v2}, Lcom/x4d/magisk/X4dBridge;->isBridge(Landroid/content/pm/PackageManager;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 154
    const-string v0, "The original Shizuku app is installed, so other apps can already see it. Uninstall it first if you want the X4D bridge instead."

    invoke-static {p0, v0}, Lcom/x4d/magisk/X4dBridge;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 184
    :goto_1
    return-void

    .line 150
    :catch_0
    move-exception v1

    move v1, v0

    .line 151
    goto :goto_0

    .line 160
    :cond_0
    :try_start_1
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v0

    .line 164
    :goto_2
    if-nez v0, :cond_1

    .line 165
    const-string v0, "Tap Start first. The bridge is installed through the running server."

    invoke-static {p0, v0}, Lcom/x4d/magisk/X4dBridge;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    .line 169
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 170
    if-eqz v1, :cond_2

    const-string v0, "Bridge is installed"

    :goto_3
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 171
    if-eqz v1, :cond_3

    .line 172
    const-string v0, "Other apps can see Shizuku. Remove the bridge?"

    .line 171
    :goto_4
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 176
    if-eqz v1, :cond_4

    const-string v0, "Remove"

    :goto_5
    new-instance v3, Lcom/x4d/magisk/X4dBridge$3;

    invoke-direct {v3, p0, v1}, Lcom/x4d/magisk/X4dBridge$3;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 182
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    .line 170
    :cond_2
    const-string v0, "Install the bridge?"

    goto :goto_3

    .line 173
    :cond_3
    const-string v0, "Some apps look for the package moe.shizuku.privileged.api before they use Shizuku. This installs a small helper app with that name. It has no server of its own; X4D Magisk still does the work."

    goto :goto_4

    .line 176
    :cond_4
    const-string v0, "Install"

    goto :goto_5

    .line 161
    :catch_1
    move-exception v2

    goto :goto_2
.end method

.method public static auto(Landroid/content/Context;)V
    .locals 4

    .prologue
    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 90
    sget-boolean v1, Lcom/x4d/magisk/X4dBridge;->working:Z

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/x4d/magisk/X4dBridge;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "removed"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/X4dBridge;->settled(Landroid/content/pm/PackageManager;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 124
    :cond_0
    :goto_0
    return-void

    .line 93
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/x4d/magisk/X4dBridge;->working:Z

    .line 94
    new-instance v1, Lcom/x4d/magisk/X4dBridge$2;

    invoke-direct {v1, v0}, Lcom/x4d/magisk/X4dBridge$2;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v1}, Lcom/x4d/magisk/X4dBridge$2;->start()V

    goto :goto_0
.end method

.method private static installCommand(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A=$(pm path "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | head -n1 | cut -d: -f2); rm -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/local/tmp/x4d-bridge.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; unzip -p \"$A\" assets/bridge/x4d-shizuku-bridge.apk > "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/local/tmp/x4d-bridge.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && pm install -r "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/local/tmp/x4d-bridge.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>&1; rm -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/data/local/tmp/x4d-bridge.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static isBridge(Landroid/content/pm/PackageManager;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 31
    :try_start_0
    const-string v1, "moe.shizuku.privileged.api"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 32
    if-eqz v1, :cond_0

    const-string v2, "x4d-bridge"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 34
    :cond_0
    :goto_0
    return v0

    .line 33
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static keepUsbDebugging()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 132
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v0

    .line 133
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 134
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "development_settings_enabled"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v4, :cond_0

    .line 135
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "adb_enabled"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v4, :cond_1

    .line 142
    :cond_0
    :goto_0
    return-void

    .line 138
    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "adb_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 139
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 140
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .prologue
    .line 68
    const-string v0, "x4dbridge"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static realLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    .prologue
    .line 49
    invoke-static {p0}, Lcom/x4d/magisk/X4dBridge;->isBridge(Landroid/content/pm/PackageManager;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    goto :goto_0
.end method

.method public static realShizuku(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .prologue
    .line 41
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 42
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v2, "x4d-bridge"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    invoke-direct {v0, p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    :cond_0
    return-object v0
.end method

.method private static settled(Landroid/content/pm/PackageManager;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 74
    :try_start_0
    const-string v1, "moe.shizuku.privileged.api"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 75
    if-eqz v1, :cond_0

    const-string v2, "x4d-bridge"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "x4d-bridge-1.1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 77
    :cond_1
    :goto_0
    return v0

    .line 76
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 218
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 219
    return-void
.end method
