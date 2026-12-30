.class public final Lcom/x4d/magisk/ShizukuSigner;
.super Ljava/lang/Object;
.source "ShizukuSigner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/ShizukuSigner$App;
    }
.end annotation


# static fields
.field private static final OPS:[[Ljava/lang/String;

.field private static final PM_PERMS:[Ljava/lang/String;

.field private static final SHIZUKU_PERM:Ljava/lang/String; = "moe.shizuku.manager.permission.API_V23"

.field private static final SHIZUKU_PKG:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field private static final SHIZUKU_PROVIDER:Ljava/lang/String; = "rikka.shizuku.ShizukuProvider"


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 24
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    aput-object v1, v0, v3

    const-string v1, "android.permission.DUMP"

    aput-object v1, v0, v4

    const-string v1, "android.permission.READ_LOGS"

    aput-object v1, v0, v5

    const-string v1, "android.permission.GET_APP_OPS_STATS"

    aput-object v1, v0, v6

    const-string v1, "android.permission.BATTERY_STATS"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "android.permission.CHANGE_CONFIGURATION"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "android.permission.SET_ANIMATION_SCALE"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "android.permission.SET_DEBUG_APP"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "android.permission.INTERACT_ACROSS_USERS"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/ShizukuSigner;->PM_PERMS:[Ljava/lang/String;

    .line 37
    const/4 v0, 0x5

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "android.permission.PACKAGE_USAGE_STATS"

    aput-object v2, v1, v3

    const-string v2, "GET_USAGE_STATS"

    aput-object v2, v1, v4

    const-string v2, "android:get_usage_stats"

    aput-object v2, v1, v5

    aput-object v1, v0, v3

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "android.permission.SYSTEM_ALERT_WINDOW"

    aput-object v2, v1, v3

    const-string v2, "SYSTEM_ALERT_WINDOW"

    aput-object v2, v1, v4

    const-string v2, "android:system_alert_window"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "android.permission.WRITE_SETTINGS"

    aput-object v2, v1, v3

    const-string v2, "WRITE_SETTINGS"

    aput-object v2, v1, v4

    const-string v2, "android:write_settings"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "android.permission.MANAGE_EXTERNAL_STORAGE"

    aput-object v2, v1, v3

    const-string v2, "MANAGE_EXTERNAL_STORAGE"

    aput-object v2, v1, v4

    const-string v2, "android:manage_external_storage"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "android.permission.REQUEST_INSTALL_PACKAGES"

    aput-object v2, v1, v3

    const-string v2, "REQUEST_INSTALL_PACKAGES"

    aput-object v2, v1, v4

    const-string v2, "android:request_install_packages"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    sput-object v0, Lcom/x4d/magisk/ShizukuSigner;->OPS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    return-void
.end method

.method private static granted(Landroid/content/Context;Lcom/x4d/magisk/ShizukuSigner$App;Ljava/lang/String;)Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 89
    :try_start_0
    invoke-static {p2}, Lcom/x4d/magisk/ShizukuSigner;->opFor(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 90
    if-eqz v3, :cond_1

    .line 91
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 92
    const/4 v4, 0x2

    aget-object v3, v3, v4

    iget v4, p1, Lcom/x4d/magisk/ShizukuSigner$App;->uid:I

    iget-object v5, p1, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v3, v4, v5}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    .line 96
    :goto_0
    return v0

    :cond_0
    move v0, v2

    .line 92
    goto :goto_0

    .line 94
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v3, p1, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, p2, v3}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_2

    :goto_1
    move v0, v1

    goto :goto_0

    :cond_2
    move v1, v2

    goto :goto_1

    .line 95
    :catch_0
    move-exception v0

    move v0, v2

    .line 96
    goto :goto_0
.end method

.method private static ok(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 74
    if-eqz p0, :cond_0

    const-string v0, "[A-Za-z0-9._]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static opFor(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 78
    sget-object v3, Lcom/x4d/magisk/ShizukuSigner;->OPS:[[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v0, v3, v1

    .line 79
    aget-object v5, v0, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 83
    :goto_1
    return-object v0

    .line 78
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 83
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static refreshSigned(Landroid/content/Context;Lcom/x4d/magisk/ShizukuSigner$App;)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 102
    iget-object v0, p1, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    move v1, v0

    .line 103
    :goto_0
    iget-object v0, p1, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 104
    invoke-static {p0, p1, v0}, Lcom/x4d/magisk/ShizukuSigner;->granted(Landroid/content/Context;Lcom/x4d/magisk/ShizukuSigner$App;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    :goto_1
    iput-boolean v2, p1, Lcom/x4d/magisk/ShizukuSigner$App;->signed:Z

    .line 110
    return-void

    :cond_1
    move v1, v2

    .line 102
    goto :goto_0

    :cond_2
    move v2, v1

    goto :goto_1
.end method

.method public static run(Landroid/content/Context;Ljava/util/List;Z)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ShizukuSigner$App;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/16 v10, 0x20

    const/4 v9, 0x1

    const/4 v2, 0x0

    .line 181
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 182
    const-string v0, "Start Shizuku (or use root) once, then sign. After that it works with Shizuku off."

    .line 217
    :goto_0
    return-object v0

    .line 184
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v0, "{\n"

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v2

    :cond_1
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ShizukuSigner$App;

    .line 187
    iget-object v3, v0, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-static {v3}, Lcom/x4d/magisk/ShizukuSigner;->ok(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 190
    iget-object v3, v0, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v3, v1

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 191
    invoke-static {v1}, Lcom/x4d/magisk/ShizukuSigner;->opFor(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 192
    if-eqz v4, :cond_3

    .line 193
    const-string v1, "appops set "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v8, v0, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v4, v4, v9

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p2, :cond_2

    const-string v1, " default"

    :goto_3
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " >/dev/null 2>&1\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    :goto_4
    add-int/lit8 v3, v3, 0x1

    .line 198
    goto :goto_2

    .line 193
    :cond_2
    const-string v1, " allow"

    goto :goto_3

    .line 195
    :cond_3
    const-string v4, "pm "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz p2, :cond_4

    const-string v4, "revoke "

    :goto_5
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v0, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " >/dev/null 2>&1\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_4
    const-string v4, "grant "

    goto :goto_5

    :cond_5
    move v1, v3

    .line 199
    goto :goto_1

    .line 200
    :cond_6
    const-string v0, "echo done\n} 2>/dev/null"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    :try_start_0
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/ShizukuSigner$App;

    .line 208
    invoke-static {p0, v0}, Lcom/x4d/magisk/ShizukuSigner;->refreshSigned(Landroid/content/Context;Lcom/x4d/magisk/ShizukuSigner$App;)V

    .line 209
    iget-boolean v0, v0, Lcom/x4d/magisk/ShizukuSigner$App;->signed:Z

    if-eq v0, p2, :cond_7

    .line 210
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 203
    :catch_0
    move-exception v0

    .line 204
    const-string v0, "Couldn\'t reach the shell. Check that Shizuku (or root) is running."

    goto/16 :goto_0

    .line 213
    :cond_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v2, v0, :cond_c

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_9

    const-string v0, "Revoked "

    :goto_7
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v9, :cond_a

    const-string v0, " app"

    :goto_8
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 215
    if-eqz p2, :cond_b

    const-string v0, "."

    :goto_9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 214
    :cond_9
    const-string v0, "Signed "

    goto :goto_7

    :cond_a
    const-string v0, " apps"

    goto :goto_8

    .line 215
    :cond_b
    const-string v0, ". It keeps its permissions with Shizuku off, even after a restart."

    goto :goto_9

    .line 217
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The system refused some permissions ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " apps changed). Some permissions can\'t be granted from the shell on this Android version."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0
.end method

.method public static scan(Landroid/content/Context;Z)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z)",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/ShizukuSigner$App;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 117
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 119
    const/16 v0, 0x1008

    invoke-virtual {v6, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 120
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v4, "moe.shizuku.privileged.api"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 123
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-static {v1}, Lcom/x4d/magisk/ShizukuSigner;->ok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_0

    .line 126
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 128
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 129
    iget-object v9, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v10, v9

    move v4, v3

    move v1, v3

    :goto_1
    if-ge v4, v10, :cond_3

    aget-object v11, v9, v4

    .line 130
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    const-string v12, "moe.shizuku.manager.permission.API_V23"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    move v1, v2

    .line 129
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    move v1, v3

    .line 136
    :cond_3
    iget-object v4, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    if-eqz v4, :cond_5

    .line 137
    iget-object v9, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    array-length v10, v9

    move v4, v3

    :goto_2
    if-ge v4, v10, :cond_5

    aget-object v11, v9, v4

    .line 138
    const-string v12, "rikka.shizuku.ShizukuProvider"

    iget-object v11, v11, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    move v1, v2

    .line 137
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 143
    :cond_5
    iget-object v4, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 144
    and-int/lit8 v9, v4, 0x1

    if-eqz v9, :cond_9

    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_9

    move v4, v2

    .line 145
    :goto_3
    if-nez v1, :cond_6

    if-eqz p1, :cond_0

    if-nez v4, :cond_0

    .line 148
    :cond_6
    new-instance v9, Lcom/x4d/magisk/ShizukuSigner$App;

    invoke-direct {v9}, Lcom/x4d/magisk/ShizukuSigner$App;-><init>()V

    .line 149
    iget-object v10, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v10, v9, Lcom/x4d/magisk/ShizukuSigner$App;->pkg:Ljava/lang/String;

    .line 150
    iget-object v10, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v10, v10, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v10, v9, Lcom/x4d/magisk/ShizukuSigner$App;->uid:I

    .line 151
    iput-boolean v1, v9, Lcom/x4d/magisk/ShizukuSigner$App;->usesShizuku:Z

    .line 152
    iput-boolean v4, v9, Lcom/x4d/magisk/ShizukuSigner$App;->system:Z

    .line 153
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v6, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/x4d/magisk/ShizukuSigner$App;->label:Ljava/lang/String;

    .line 154
    const-string v0, "moe.shizuku.manager.permission.API_V23"

    invoke-interface {v8, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 155
    iget-object v0, v9, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    const-string v1, "moe.shizuku.manager.permission.API_V23"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    :cond_7
    sget-object v1, Lcom/x4d/magisk/ShizukuSigner;->PM_PERMS:[Ljava/lang/String;

    array-length v4, v1

    move v0, v3

    :goto_4
    if-ge v0, v4, :cond_a

    aget-object v10, v1, v0

    .line 158
    invoke-interface {v8, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 159
    iget-object v11, v9, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_9
    move v4, v3

    .line 144
    goto :goto_3

    .line 162
    :cond_a
    sget-object v1, Lcom/x4d/magisk/ShizukuSigner;->OPS:[[Ljava/lang/String;

    array-length v4, v1

    move v0, v3

    :goto_5
    if-ge v0, v4, :cond_c

    aget-object v10, v1, v0

    .line 163
    aget-object v11, v10, v3

    invoke-interface {v8, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 164
    iget-object v11, v9, Lcom/x4d/magisk/ShizukuSigner$App;->perms:Ljava/util/List;

    aget-object v10, v10, v3

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 167
    :cond_c
    invoke-static {p0, v9}, Lcom/x4d/magisk/ShizukuSigner;->refreshSigned(Landroid/content/Context;Lcom/x4d/magisk/ShizukuSigner$App;)V

    .line 168
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 170
    :cond_d
    new-instance v0, Lcom/x4d/magisk/ShizukuSigner$1;

    invoke-direct {v0}, Lcom/x4d/magisk/ShizukuSigner$1;-><init>()V

    invoke-static {v5, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 176
    return-object v5
.end method
