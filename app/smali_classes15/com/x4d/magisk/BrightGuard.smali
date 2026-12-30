.class public final Lcom/x4d/magisk/BrightGuard;
.super Ljava/lang/Object;
.source "BrightGuard.java"


# static fields
.field private static final NAMES:[Ljava/lang/String;

.field private static boosting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 16
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Off"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "On"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Auto"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/BrightGuard;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 15
    invoke-static {p0, p1, p2, p3}, Lcom/x4d/magisk/BrightGuard;->call(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 15
    sget-object v0, Lcom/x4d/magisk/BrightGuard;->NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 15
    invoke-static {p0, p1}, Lcom/x4d/magisk/BrightGuard;->pick(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 15
    invoke-static {p0}, Lcom/x4d/magisk/BrightGuard;->update(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public static addRow(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .prologue
    .line 75
    new-instance v0, Lcom/x4d/magisk/BrightGuard$1;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/BrightGuard$1;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 97
    return-void
.end method

.method private static varargs call(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 69
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 70
    invoke-virtual {v0, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static pick(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 4

    .prologue
    .line 100
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "Brightness Guard"

    .line 101
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Off"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "On (all apps, incl. Facebook / TikTok)"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Auto (only while boost is on)"

    aput-object v3, v1, v2

    new-instance v2, Lcom/x4d/magisk/BrightGuard$2;

    invoke-direct {v2, p0, p1}, Lcom/x4d/magisk/BrightGuard$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 102
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 121
    return-void
.end method

.method public static declared-synchronized sync(Landroid/content/Context;Z)V
    .locals 2

    .prologue
    .line 20
    const-class v1, Lcom/x4d/magisk/BrightGuard;

    monitor-enter v1

    :try_start_0
    sput-boolean p1, Lcom/x4d/magisk/BrightGuard;->boosting:Z

    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/BrightGuard;->update(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    monitor-exit v1

    return-void

    .line 20
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static declared-synchronized update(Landroid/content/Context;)Z
    .locals 9

    .prologue
    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 25
    const-class v4, Lcom/x4d/magisk/BrightGuard;

    monitor-enter v4

    :try_start_0
    const-string v2, "hdrGuard"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 26
    if-eq v2, v0, :cond_0

    if-ne v2, v6, :cond_1

    sget-boolean v2, Lcom/x4d/magisk/BrightGuard;->boosting:Z

    if-eqz v2, :cond_1

    :cond_0
    move v3, v0

    .line 27
    :goto_0
    const-string v2, "hdrBlocked"

    const/4 v5, 0x0

    invoke-static {p0, v2, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-ne v2, v0, :cond_2

    move v2, v0

    .line 28
    :goto_1
    if-ne v3, v2, :cond_3

    .line 63
    :goto_2
    monitor-exit v4

    return v0

    :cond_1
    move v3, v1

    .line 26
    goto :goto_0

    :cond_2
    move v2, v1

    .line 27
    goto :goto_1

    .line 29
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v2

    if-eq v2, v6, :cond_4

    move v0, v1

    goto :goto_2

    .line 31
    :cond_4
    if-eqz v3, :cond_8

    .line 32
    :try_start_2
    const-string v2, "echo \"A=$(settings get global are_user_disabled_hdr_formats_allowed)\"; echo \"F=$(settings get global user_disabled_hdr_formats)\""

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 34
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    move v2, v1

    :goto_3
    if-ge v2, v5, :cond_7

    aget-object v6, v3, v2

    .line 35
    const-string v7, "A="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "hdrOldAllowed"

    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v7, v8}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :cond_5
    const-string v7, "F="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "hdrOldFormats"

    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v7, v6}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 38
    :cond_7
    const-string v2, "hdrBlocked"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 39
    const-string v2, "{ cmd display set-user-disabled-hdr-types 1 2 3 4\nsettings put global user_disabled_hdr_formats 1,2,3,4\nsettings put global are_user_disabled_hdr_formats_allowed 0\n} >/dev/null 2>&1"

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_2

    .line 62
    :catch_0
    move-exception v0

    move v0, v1

    .line 63
    goto :goto_2

    .line 43
    :cond_8
    const-string v2, "hdrOldAllowed"

    const-string v3, "null"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 44
    const-string v3, "hdrOldFormats"

    const-string v5, "null"

    invoke-static {p0, v3, v5}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 45
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "{ "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    const-string v6, "[0-9]+(,[0-9]+)*"

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 47
    const-string v6, "cmd display set-user-disabled-hdr-types "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x2c

    const/16 v8, 0x20

    invoke-virtual {v3, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\nsettings put global user_disabled_hdr_formats "

    .line 48
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    :goto_4
    const-string v3, "[01]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 53
    const-string v3, "\nsettings put global are_user_disabled_hdr_formats_allowed "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    :goto_5
    const-string v2, "\n} >/dev/null 2>&1"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    const-string v2, "hdrBlocked"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_2

    .line 25
    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0

    .line 50
    :cond_9
    :try_start_3
    const-string v3, "cmd display set-user-disabled-hdr-types\nsettings delete global user_disabled_hdr_formats"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 55
    :cond_a
    const-string v2, "\nsettings delete global are_user_disabled_hdr_formats_allowed"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_5
.end method
