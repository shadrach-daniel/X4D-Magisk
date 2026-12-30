.class public final Lcom/x4d/magisk/Perf;
.super Ljava/lang/Object;
.source "Perf.java"


# static fields
.field private static final DUMP:Ljava/lang/String; = "x4d-probe.txt"

.field private static final PROBE:Ljava/lang/String; = "{\necho \'##power\'; cmd power help 2>&1 | head -80\necho \'##game\'; cmd game help 2>&1 | head -80\necho \'##settings\'\nfor ns in system secure global; do settings list $ns 2>/dev/null | grep -iE \'perf|game|turbo|boost|cpu_resp|sustain|sport\' | sed \"s/^/$ns./\"; done\necho \'##props\'; getprop 2>/dev/null | grep -iE \'perf|gamemode|turbo|boost\' | head -40\necho \'##end\'\n} 2>&1"

.field private static hasFixed:Z

.field private static hasGame:Z

.field private static hasSetMode:Z

.field private static modesOn:Z

.field private static probed:Z

.field private static settingsDump:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 9
    sput-boolean v1, Lcom/x4d/magisk/Perf;->probed:Z

    .line 10
    sput-boolean v1, Lcom/x4d/magisk/Perf;->hasFixed:Z

    .line 11
    sput-boolean v1, Lcom/x4d/magisk/Perf;->hasSetMode:Z

    .line 12
    sput-boolean v1, Lcom/x4d/magisk/Perf;->hasGame:Z

    .line 13
    const-string v0, ""

    sput-object v0, Lcom/x4d/magisk/Perf;->settingsDump:Ljava/lang/String;

    .line 14
    sput-boolean v1, Lcom/x4d/magisk/Perf;->modesOn:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static declared-synchronized apply(Landroid/content/Context;ILjava/lang/String;Z)Ljava/lang/String;
    .locals 5

    .prologue
    .line 82
    const-class v1, Lcom/x4d/magisk/Perf;

    monitor-enter v1

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    .line 84
    const-string v0, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    :goto_0
    monitor-exit v1

    return-object v0

    .line 86
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/x4d/magisk/Perf;->probe(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    if-nez p3, :cond_1

    if-eqz p2, :cond_1

    .line 89
    :try_start_2
    const-string v0, "[A-Za-z0-9._]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd game list-modes "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " 2>&1"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Perf;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 92
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Game mode \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    :cond_1
    :goto_1
    if-nez p3, :cond_3

    if-eqz p2, :cond_3

    :try_start_3
    const-string v0, "[A-Za-z0-9._]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "frameCtl"

    const/4 v3, 0x0

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0}, Lcom/x4d/magisk/GameTune;->tuned(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 100
    const-string v0, "refresh"

    const/4 v3, 0x0

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 101
    if-nez v0, :cond_2

    .line 102
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxHz(Landroid/content/Context;)I

    move-result v0

    .line 104
    :cond_2
    if-lez v0, :cond_3

    .line 105
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device_config put game_overlay "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mode=2,fps="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",downscaleFactor=1.0 2>&1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/x4d/magisk/Perf;->safeExec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 106
    invoke-static {v3}, Lcom/x4d/magisk/Perf;->bad(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Game profile refused \u00b7 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lcom/x4d/magisk/Perf;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 114
    :cond_3
    :goto_2
    sget-boolean v0, Lcom/x4d/magisk/Perf;->hasSetMode:Z

    if-eqz v0, :cond_4

    .line 115
    const-string v0, "{ cmd power set-mode 2 true; cmd power set-mode 11 true; } 2>&1"

    invoke-static {v0}, Lcom/x4d/magisk/Perf;->safeExec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-static {v0}, Lcom/x4d/magisk/Perf;->bad(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Power modes refused \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/x4d/magisk/Perf;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 124
    :cond_4
    :goto_3
    sget-object v0, Lcom/x4d/magisk/Perf;->settingsDump:Ljava/lang/String;

    const-string v3, "global.sem_enhanced_cpu_responsiveness="

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "global"

    const-string v3, "sem_enhanced_cpu_responsiveness"

    const-string v4, "1"

    invoke-static {p0, v0, v3, v4}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 125
    const-string v0, "Enhanced CPU responsiveness on"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 127
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 95
    :catch_0
    move-exception v0

    .line 96
    const-string v0, "Performance step failed"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_1

    .line 82
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 109
    :cond_6
    :try_start_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device_config delete game_overlay "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Game profile \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " FPS, no downscale"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 119
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/Perf;->modesOn:Z

    .line 120
    const-string v0, "cmd power set-mode 2 false; cmd power set-mode 11 false; "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    const-string v0, "Power modes on \u00b7 sustained + game"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3
.end method

.method private static bad(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 41
    const-string v1, "error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "exception"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "unknown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "invalid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "not found"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "usage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static declared-synchronized clear()V
    .locals 2

    .prologue
    .line 143
    const-class v0, Lcom/x4d/magisk/Perf;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/x4d/magisk/Perf;->modesOn:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    monitor-exit v0

    return-void

    .line 143
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized ease(Z)V
    .locals 4

    .prologue
    .line 133
    const-class v1, Lcom/x4d/magisk/Perf;

    monitor-enter v1

    :try_start_0
    sget-boolean v0, Lcom/x4d/magisk/Perf;->modesOn:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 134
    if-eqz p0, :cond_1

    const-string v0, "false"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    :goto_0
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{ cmd power set-mode 2 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; cmd power set-mode 11 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; } 2>/dev/null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 140
    :cond_0
    :goto_1
    monitor-exit v1

    return-void

    .line 134
    :cond_1
    :try_start_2
    const-string v0, "true"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 133
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 137
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .prologue
    const/16 v6, 0x50

    const/4 v2, 0x0

    .line 30
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_2

    aget-object v0, v3, v1

    .line 31
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    .line 33
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v6, :cond_0

    invoke-virtual {v0, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 36
    :cond_0
    :goto_1
    return-object v0

    .line 30
    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 36
    :cond_2
    const-string v0, ""

    goto :goto_1
.end method

.method public static declared-synchronized probe(Landroid/content/Context;)V
    .locals 7

    .prologue
    const/4 v2, 0x0

    .line 45
    const-class v3, Lcom/x4d/magisk/Perf;

    monitor-enter v3

    :try_start_0
    sget-boolean v0, Lcom/x4d/magisk/Perf;->probed:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 47
    :try_start_1
    const-string v0, "{\necho \'##power\'; cmd power help 2>&1 | head -80\necho \'##game\'; cmd game help 2>&1 | head -80\necho \'##settings\'\nfor ns in system secure global; do settings list $ns 2>/dev/null | grep -iE \'perf|game|turbo|boost|cpu_resp|sustain|sport\' | sed \"s/^/$ns./\"; done\necho \'##props\'; getprop 2>/dev/null | grep -iE \'perf|gamemode|turbo|boost\' | head -40\necho \'##end\'\n} 2>&1"

    invoke-static {v0}, Lcom/x4d/magisk/Perf;->safeExec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 48
    const-string v1, "##power"

    const-string v4, "##game"

    invoke-static {v0, v1, v4}, Lcom/x4d/magisk/Perf;->section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 49
    const-string v4, "##game"

    const-string v5, "##settings"

    invoke-static {v0, v4, v5}, Lcom/x4d/magisk/Perf;->section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 50
    const-string v5, "##settings"

    const-string v6, "##props"

    invoke-static {v0, v5, v6}, Lcom/x4d/magisk/Perf;->section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/x4d/magisk/Perf;->settingsDump:Ljava/lang/String;

    .line 51
    const-string v5, "set-fixed-performance-mode-enabled"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    sput-boolean v5, Lcom/x4d/magisk/Perf;->hasFixed:Z

    .line 52
    const-string v5, "set-mode"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    sput-boolean v1, Lcom/x4d/magisk/Perf;->hasSetMode:Z

    .line 53
    const-string v1, "mode"

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    sput-boolean v1, Lcom/x4d/magisk/Perf;->hasGame:Z

    .line 54
    const/4 v1, 0x1

    sput-boolean v1, Lcom/x4d/magisk/Perf;->probed:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    :try_start_2
    invoke-static {p0, v0}, Lcom/x4d/magisk/PrivateFiles;->saveProbe(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 60
    :goto_0
    :try_start_3
    sget-object v0, Lcom/x4d/magisk/Perf;->settingsDump:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v1, v2

    move v0, v2

    :goto_1
    if-ge v1, v5, :cond_1

    aget-object v2, v4, v1

    .line 61
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 62
    add-int/lit8 v0, v0, 0x1

    .line 60
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 65
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Probe \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v1, Lcom/x4d/magisk/Perf;->hasGame:Z

    if-eqz v1, :cond_3

    const-string v1, "game-mode "

    :goto_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v1, Lcom/x4d/magisk/Perf;->hasFixed:Z

    if-eqz v1, :cond_4

    const-string v1, "fixed-perf "

    :goto_3
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v1, Lcom/x4d/magisk/Perf;->hasSetMode:Z

    if-eqz v1, :cond_5

    const-string v1, "power-modes "

    :goto_4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " vendor keys"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 70
    :cond_2
    :goto_5
    monitor-exit v3

    return-void

    .line 65
    :cond_3
    :try_start_4
    const-string v1, ""

    goto :goto_2

    :cond_4
    const-string v1, ""

    goto :goto_3

    :cond_5
    const-string v1, ""
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_4

    .line 66
    :catch_0
    move-exception v0

    .line 67
    :try_start_5
    const-string v0, "Probe failed"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_5

    .line 45
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    .line 57
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private static safeExec(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 74
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 76
    :goto_0
    return-object v0

    .line 75
    :catch_0
    move-exception v0

    .line 76
    const-string v0, ""

    goto :goto_0
.end method

.method private static section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 20
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 21
    if-gez v0, :cond_0

    .line 22
    const-string v0, ""

    .line 26
    :goto_0
    return-object v0

    .line 24
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    .line 25
    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 26
    if-gez v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
