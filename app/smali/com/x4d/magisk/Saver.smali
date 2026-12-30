.class public final Lcom/x4d/magisk/Saver;
.super Ljava/lang/Object;
.source "Saver.java"


# static fields
.field private static final VENDOR:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 7
    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v3

    const-string v2, "POWER_SAVE_MODE_OPEN"

    aput-object v2, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v3

    const-string v2, "psm_switch"

    aput-object v2, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "global"

    aput-object v2, v1, v3

    const-string v2, "psm_switch"

    aput-object v2, v1, v4

    aput-object v1, v0, v5

    sput-object v0, Lcom/x4d/magisk/Saver;->VENDOR:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method public static declared-synchronized apply(Landroid/content/Context;)Z
    .locals 10

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 14
    const-class v3, Lcom/x4d/magisk/Saver;

    monitor-enter v3

    :try_start_0
    const-class v4, Lcom/x4d/magisk/Saver;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 15
    :try_start_1
    const-string v0, "saverLvl"

    const/4 v5, 0x0

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 16
    if-lez v5, :cond_4

    .line 17
    const-string v0, "saverOrigSet"

    const/4 v6, 0x0

    invoke-static {p0, v0, v6}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    const-string v0, "global"

    const-string v6, "low_power_trigger_level"

    invoke-static {p0, v0, v6}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 19
    if-nez v0, :cond_0

    .line 20
    const-string v0, "-"

    .line 22
    :cond_0
    const-string v6, "saverOrig"

    invoke-static {p0, v6, v0}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    const-string v0, "saverOrigSet"

    const/4 v6, 0x1

    invoke-static {p0, v0, v6}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 25
    :cond_1
    const-string v0, "global"

    const-string v6, "automatic_power_save_mode"

    const-string v7, "0"

    invoke-static {p0, v0, v6, v7}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    or-int/lit8 v0, v0, 0x0

    const-string v6, "global"

    const-string v7, "low_power_trigger_level"

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v6, v7, v5}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    or-int/2addr v0, v5

    .line 36
    :goto_0
    const-string v5, "saverTouched"

    const/4 v6, 0x0

    invoke-static {p0, v5, v6}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 37
    const-string v5, "saver"

    const/4 v6, 0x0

    invoke-static {p0, v5, v6}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    .line 38
    sget-object v6, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v6, :cond_7

    const-string v6, "perf"

    const/4 v7, 0x1

    invoke-static {p0, v6, v7}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 39
    :goto_1
    if-eqz v5, :cond_2

    if-nez v2, :cond_9

    .line 40
    :cond_2
    if-eqz v5, :cond_8

    const-string v2, "1"

    .line 41
    :goto_2
    const-string v5, "global"

    const-string v6, "low_power"

    invoke-static {p0, v5, v6, v2}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    or-int/2addr v0, v5

    .line 42
    sget-object v5, Lcom/x4d/magisk/Saver;->VENDOR:[[Ljava/lang/String;

    array-length v6, v5

    :goto_3
    if-ge v1, v6, :cond_9

    aget-object v7, v5, v1

    .line 43
    const/4 v8, 0x0

    aget-object v8, v7, v8

    const/4 v9, 0x1

    aget-object v9, v7, v9

    invoke-static {p0, v8, v9}, Lcom/x4d/magisk/Tweaks;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    .line 44
    const/4 v8, 0x0

    aget-object v8, v7, v8

    const/4 v9, 0x1

    aget-object v7, v7, v9

    invoke-static {p0, v8, v7, v2}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    or-int/2addr v0, v7

    .line 42
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 26
    :cond_4
    const-string v0, "saverOrigSet"

    const/4 v5, 0x0

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 27
    const-string v0, "saverOrig"

    const-string v5, "-"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 28
    const-string v5, "-"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 29
    const/4 v0, 0x0

    .line 31
    :cond_5
    const-string v5, "global"

    const-string v6, "low_power_trigger_level"

    invoke-static {p0, v5, v6, v0}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    or-int/lit8 v0, v0, 0x0

    .line 32
    const-string v5, "saverOrigSet"

    const/4 v6, 0x0

    invoke-static {p0, v5, v6}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 56
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 14
    :catchall_1
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_6
    move v0, v1

    .line 34
    goto/16 :goto_0

    :cond_7
    move v2, v1

    .line 38
    goto :goto_1

    .line 40
    :cond_8
    :try_start_3
    const-string v2, "0"

    goto :goto_2

    .line 49
    :cond_9
    const-string v1, "adaptiveTouched"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 50
    const-string v1, "adaptive"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 51
    const-string v5, "global"

    const-string v6, "adaptive_battery_management_enabled"

    if-eqz v2, :cond_b

    const-string v1, "1"

    :goto_4
    invoke-static {p0, v5, v6, v1}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 52
    if-eqz v2, :cond_a

    .line 53
    const-string v1, "global"

    const-string v2, "app_standby_enabled"

    const-string v5, "1"

    invoke-static {p0, v1, v2, v5}, Lcom/x4d/magisk/Tweaks;->raw(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 56
    :cond_a
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 57
    monitor-exit v3

    return v0

    .line 51
    :cond_b
    :try_start_4
    const-string v1, "0"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_4
.end method

.method public static gamingBlocksSaver(Landroid/content/Context;)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 61
    sget-object v1, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "perf"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
