.class public final Lcom/x4d/magisk/GameHold;
.super Ljava/lang/Object;
.source "GameHold.java"


# static fields
.field private static last:J

.field private static target:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized apply(Landroid/content/Context;I)V
    .locals 7

    invoke-static/range {p0 .. p0}, Lcom/x4d/magisk/Auto;->capped(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .prologue
    :cond_0
    const/4 v6, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 13
    const-class v3, Lcom/x4d/magisk/GameHold;

    monitor-enter v3

    const/4 v2, 0x1

    :try_start_0
    invoke-static {p0, v2}, Lcom/x4d/magisk/BrightGuard;->sync(Landroid/content/Context;Z)V

    .line 14
    sput p1, Lcom/x4d/magisk/GameHold;->target:I

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sput-wide v4, Lcom/x4d/magisk/GameHold;->last:J

    .line 16
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-eq v2, v6, :cond_1

    .line 37
    :goto_0
    monitor-exit v3

    return-void

    .line 17
    :cond_1
    const/16 v2, 0x3c

    if-le p1, v2, :cond_4

    move v2, v1

    .line 19
    :goto_1
    if-eqz v2, :cond_2

    :try_start_1
    const-string v2, "thermal"

    const/4 v4, 0x1

    invoke-static {p0, v2, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_2

    move v0, v1

    .line 20
    :cond_2
    const-string v2, "holdOn"

    const/4 v4, 0x1

    invoke-static {p0, v2, v4}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "{\n"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    invoke-static {p0, p1}, Lcom/x4d/magisk/HzFix;->cmd(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 24
    const-string v4, "setprop debug.graphics.game_default_frame_rate.disabled "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 25
    invoke-static {p1}, Lcom/x4d/magisk/GameHold;->match(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    if-eqz v0, :cond_5

    .line 27
    const-string v0, "cmd thermalservice override-status 0\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    const-string v0, "holdThermal"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 33
    :cond_3
    :goto_2
    const-string v0, "} >/dev/null 2>&1"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 35
    :catch_0
    move-exception v0

    goto :goto_0

    :cond_4
    move v2, v0

    .line 17
    goto :goto_1

    .line 29
    :cond_5
    const-string v0, "holdThermal"

    const/4 v4, 0x0

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 30
    const-string v0, "cmd thermalservice reset\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    const-string v0, "holdThermal"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 13
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static match(I)Ljava/lang/String;
    .locals 1

    .prologue
    .line 49
    const/16 v0, 0x78

    if-ge p0, v0, :cond_0

    const-string v0, ""

    .line 50
    :goto_0
    return-object v0

    :cond_0
    const-string v0, "settings put system user_refresh_rate 1\nsettings put secure user_refresh_rate 1\nsettings put system surfaceflinger.idle_reduce_framerate_enable no\nsetprop debug.graphics.game_default_frame_rate.disabled false\nsetprop debug.hwui.disable_vsync true\nsetprop debug.performance.profile 1\nsetprop debug.perf.tuning 1\n"

    goto :goto_0
.end method

.method public static picked(Landroid/content/Context;I)V
    .locals 2

    .prologue
    .line 61
    const/16 v0, 0x78

    if-lt p1, v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 66
    :cond_0
    :goto_0
    return-void

    .line 63
    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/x4d/magisk/GameHold;->match(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "} >/dev/null 2>&1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 64
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static declared-synchronized release(Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 69
    const-class v1, Lcom/x4d/magisk/GameHold;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_0
    sput v0, Lcom/x4d/magisk/GameHold;->target:I

    .line 70
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/x4d/magisk/BrightGuard;->sync(Landroid/content/Context;Z)V

    .line 71
    const-string v0, "holdOn"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v4, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    .line 87
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    .line 73
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "{\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    const-string v2, "holdThermal"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v4, :cond_2

    const-string v2, "cmd thermalservice reset\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    :cond_2
    const-string v2, "forceHz"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_3

    .line 76
    const-string v2, "forceFps"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-static {p0, v2}, Lcom/x4d/magisk/HzFix;->cmd(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 81
    :goto_1
    const-string v2, "} >/dev/null 2>&1"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    const-string v0, "holdOn"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 84
    const-string v0, "holdThermal"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    .line 85
    :catch_0
    move-exception v0

    goto :goto_0

    .line 78
    :cond_3
    const-string v2, "cmd display clear-user-preferred-display-mode\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    const-string v2, "setprop debug.graphics.game_default_frame_rate.disabled false\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 69
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized tick(Landroid/content/Context;)V
    .locals 6

    invoke-static/range {p0 .. p0}, Lcom/x4d/magisk/Auto;->capped(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .prologue
    .line 41
    :cond_0
    const-class v1, Lcom/x4d/magisk/GameHold;

    monitor-enter v1

    :try_start_0
    sget v0, Lcom/x4d/magisk/GameHold;->target:I

    if-lez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/x4d/magisk/GameHold;->last:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2710

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    .line 45
    :cond_1
    :goto_0
    monitor-exit v1

    return-void

    .line 42
    :cond_2
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/x4d/magisk/GameHold;->last:J

    .line 43
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 44
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v0

    sget v2, Lcom/x4d/magisk/GameHold;->target:I

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1

    sget v0, Lcom/x4d/magisk/GameHold;->target:I

    invoke-static {p0, v0}, Lcom/x4d/magisk/GameHold;->apply(Landroid/content/Context;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 41
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
