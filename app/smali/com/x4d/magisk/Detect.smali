.class public final Lcom/x4d/magisk/Detect;
.super Ljava/lang/Object;
.source "Detect.java"


# static fields
.field private static final FOCUS:Ljava/util/regex/Pattern;

.field private static final SEED_WINDOW:J = 0x6ddd00L

.field private static fg:Ljava/lang/String;

.field private static lastQuery:J

.field private static shellAt:J

.field private static shellPkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 13
    sput-object v1, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;

    .line 14
    sput-wide v2, Lcom/x4d/magisk/Detect;->lastQuery:J

    .line 15
    const-string v0, "\\s([A-Za-z0-9_.]+)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/Detect;->FOCUS:Ljava/util/regex/Pattern;

    .line 16
    sput-wide v2, Lcom/x4d/magisk/Detect;->shellAt:J

    .line 17
    sput-object v1, Lcom/x4d/magisk/Detect;->shellPkg:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method public static declared-synchronized foreground(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 29
    const-class v1, Lcom/x4d/magisk/Detect;

    monitor-enter v1

    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    invoke-static {}, Lcom/x4d/magisk/Detect;->shellTop()Ljava/lang/String;

    move-result-object v0

    .line 30
    :goto_0
    if-nez v0, :cond_0

    .line 31
    invoke-static {p0}, Lcom/x4d/magisk/Detect;->usageTop(Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 33
    :cond_0
    monitor-exit v1

    return-object v0

    .line 29
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static grepPkg(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 67
    :try_start_0
    sget-object v0, Lcom/x4d/magisk/Detect;->FOCUS:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 73
    :goto_0
    return-object v0

    .line 71
    :catch_0
    move-exception v0

    .line 73
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static declared-synchronized reset()V
    .locals 4

    .prologue
    .line 23
    const-class v1, Lcom/x4d/magisk/Detect;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_0
    sput-object v0, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;

    .line 24
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/x4d/magisk/Detect;->lastQuery:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    monitor-exit v1

    return-void

    .line 23
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static shellTop()Ljava/lang/String;
    .locals 6

    .prologue
    .line 77
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 78
    sget-wide v0, Lcom/x4d/magisk/Detect;->shellAt:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x320

    cmp-long v0, v0, v4

    if-gez v0, :cond_0

    .line 79
    sget-object v0, Lcom/x4d/magisk/Detect;->shellPkg:Ljava/lang/String;

    .line 90
    :goto_0
    return-object v0

    .line 81
    :cond_0
    const-string v0, "dumpsys activity activities 2>/dev/null | grep -m 1 topResumedActivity"

    invoke-static {v0}, Lcom/x4d/magisk/Detect;->grepPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    if-nez v0, :cond_1

    .line 83
    const-string v0, "dumpsys activity activities 2>/dev/null | grep -m 1 ResumedActivity"

    invoke-static {v0}, Lcom/x4d/magisk/Detect;->grepPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :cond_1
    if-nez v0, :cond_2

    .line 86
    const-string v0, "dumpsys window 2>/dev/null | grep -m 1 mCurrentFocus"

    invoke-static {v0}, Lcom/x4d/magisk/Detect;->grepPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    :cond_2
    sput-wide v2, Lcom/x4d/magisk/Detect;->shellAt:J

    .line 89
    sput-object v0, Lcom/x4d/magisk/Detect;->shellPkg:Ljava/lang/String;

    goto :goto_0
.end method

.method private static usageTop(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 37
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, v1

    .line 61
    :goto_0
    return-object v0

    .line 41
    :cond_0
    :try_start_0
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 43
    sget-wide v4, Lcom/x4d/magisk/Detect;->lastQuery:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_1

    .line 44
    const-wide/32 v4, 0x6ddd00

    sub-long v4, v2, v4

    sput-wide v4, Lcom/x4d/magisk/Detect;->lastQuery:J

    .line 46
    :cond_1
    sget-wide v4, Lcom/x4d/magisk/Detect;->lastQuery:J

    const-wide/16 v6, 0x5dc

    sub-long/2addr v4, v6

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v0

    .line 47
    new-instance v4, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v4}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 48
    :cond_2
    :goto_1
    invoke-virtual {v0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 49
    invoke-virtual {v0, v4}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 50
    invoke-virtual {v4}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v5

    .line 51
    invoke-virtual {v4}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 52
    const/4 v7, 0x1

    if-ne v5, v7, :cond_3

    .line 53
    sput-object v6, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;

    goto :goto_1

    .line 60
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 61
    goto :goto_0

    .line 54
    :cond_3
    const/4 v7, 0x2

    if-ne v5, v7, :cond_2

    if-eqz v6, :cond_2

    sget-object v5, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 55
    const/4 v5, 0x0

    sput-object v5, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;

    goto :goto_1

    .line 58
    :cond_4
    sput-wide v2, Lcom/x4d/magisk/Detect;->lastQuery:J

    .line 59
    sget-object v0, Lcom/x4d/magisk/Detect;->fg:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method
