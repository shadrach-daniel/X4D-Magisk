.class public Lcom/x4d/magisk/GuardService;
.super Landroid/app/Service;
.source "GuardService.java"


# static fields
.field static final ACTION_REPOST:Ljava/lang/String; = "com.x4d.magisk.REPOST"

.field static final ACTION_STOP:Ljava/lang/String; = "com.x4d.magisk.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "x4d_watchdog"

.field private static final FAST:J = 0x9c4L

.field private static final GRACE:J = 0x4e20L

.field private static final MAINTAIN:J = 0xea60L

.field private static final NOTIF_ID:I = 0x10f7

.field private static final SLOW:J = 0x4e20L

.field private static final SWEEP:J = 0x493e0L

.field public static volatile running:Z


# instance fields
.field private alive:Z

.field private h:Landroid/os/Handler;

.field private lastMaintain:J

.field private lastSeen:J

.field private lastSweep:J

.field private lastText:Ljava/lang/String;

.field private nm:Landroid/app/NotificationManager;

.field private overlay:Lcom/x4d/magisk/FpsOverlay;

.field private screenOn:Z

.field private final screenRx:Landroid/content/BroadcastReceiver;

.field private thread:Landroid/os/HandlerThread;

.field private final tick:Ljava/lang/Runnable;

.field private yielded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const/4 v0, 0x0

    sput-boolean v0, Lcom/x4d/magisk/GuardService;->running:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 40
    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->yielded:Z

    .line 41
    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->screenOn:Z

    .line 43
    iput-wide v2, p0, Lcom/x4d/magisk/GuardService;->lastSeen:J

    .line 44
    iput-wide v2, p0, Lcom/x4d/magisk/GuardService;->lastMaintain:J

    .line 45
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/x4d/magisk/GuardService;->lastSweep:J

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->lastText:Ljava/lang/String;

    .line 47
    new-instance v0, Lcom/x4d/magisk/GuardService$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/GuardService$1;-><init>(Lcom/x4d/magisk/GuardService;)V

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->screenRx:Landroid/content/BroadcastReceiver;

    .line 57
    new-instance v0, Lcom/x4d/magisk/GuardService$2;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/GuardService$2;-><init>(Lcom/x4d/magisk/GuardService;)V

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/GuardService;)Z
    .locals 1

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/x4d/magisk/GuardService;->screenOn:Z

    return v0
.end method

.method static synthetic access$002(Lcom/x4d/magisk/GuardService;Z)Z
    .locals 0

    .prologue
    .line 25
    iput-boolean p1, p0, Lcom/x4d/magisk/GuardService;->screenOn:Z

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/GuardService;)Z
    .locals 1

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    return v0
.end method

.method static synthetic access$200(Lcom/x4d/magisk/GuardService;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/GuardService;)Ljava/lang/Runnable;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->tick:Ljava/lang/Runnable;

    return-object v0
.end method

.method private build()Landroid/app/Notification;
    .locals 8

    .prologue
    const/high16 v7, 0xc000000

    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 380
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v0, "x4d_watchdog"

    invoke-direct {v1, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 381
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "ic_stat_x4d"

    const-string v3, "drawable"

    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 382
    if-nez v0, :cond_0

    .line 383
    const v0, 0x1080020

    .line 385
    :cond_0
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 386
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "master"

    invoke-static {v0, v2, v6}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "X4D Magisk \u00b7 Watchdog on"

    :goto_0
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 387
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->text()Ljava/lang/String;

    move-result-object v0

    .line 388
    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->lastText:Ljava/lang/String;

    .line 389
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 390
    const/4 v2, 0x4

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->recent(I)Ljava/util/List;

    move-result-object v2

    .line 391
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 392
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 393
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 394
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 395
    const/16 v0, 0xa

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 386
    :cond_1
    const-string v0, "X4D Magisk \u00b7 Stats overlay"

    goto :goto_0

    .line 397
    :cond_2
    new-instance v0, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 399
    :cond_3
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 400
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 401
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 402
    const v0, -0xad0030

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 403
    const-string v0, "service"

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 404
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 405
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_4

    .line 406
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 408
    :cond_4
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/x4d/magisk/MainActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x30000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v6, v0, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 409
    const/4 v0, 0x2

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/x4d/magisk/GuardService;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.x4d.magisk.REPOST"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-static {p0, v0, v2, v7}, Landroid/app/PendingIntent;->getForegroundService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 410
    new-instance v0, Landroid/app/Notification$Action$Builder;

    const-string v2, "Turn off"

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/x4d/magisk/GuardService;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "com.x4d.magisk.STOP"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    invoke-static {p0, v5, v3, v7}, Landroid/app/PendingIntent;->getForegroundService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v0, v6, v2, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 411
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private ensurePinned()V
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 339
    .line 340
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->nm:Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    move v0, v2

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v2, v3, v1

    .line 341
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    const/16 v5, 0x10f7

    if-ne v2, v5, :cond_0

    .line 342
    const/4 v0, 0x1

    .line 340
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 345
    :cond_1
    if-nez v0, :cond_2

    .line 346
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->pin()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 350
    :cond_2
    :goto_1
    return-void

    .line 348
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private labelOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 239
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p1

    .line 241
    :goto_0
    return-object p1

    .line 240
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private pin()V
    .locals 4

    .prologue
    const/16 v3, 0x10f7

    .line 329
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->build()Landroid/app/Notification;

    move-result-object v0

    .line 330
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-ge v1, v2, :cond_0

    .line 331
    invoke-virtual {p0, v3, v0}, Lcom/x4d/magisk/GuardService;->startForeground(ILandroid/app/Notification;)V

    .line 335
    :goto_0
    return-void

    .line 333
    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v3, v0, v1}, Lcom/x4d/magisk/GuardService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0
.end method

.method private refreshNotification()V
    .locals 3

    .prologue
    .line 369
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->text()Ljava/lang/String;

    move-result-object v0

    .line 370
    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->lastText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 371
    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->lastText:Ljava/lang/String;

    .line 373
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->nm:Landroid/app/NotificationManager;

    const/16 v1, 0x10f7

    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 377
    :cond_0
    :goto_0
    return-void

    .line 374
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private shutdown()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 224
    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 225
    sput-boolean v0, Lcom/x4d/magisk/GuardService;->running:Z

    .line 226
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->stop()V

    .line 228
    iput-object v1, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 231
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 233
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/GuardService;->stopForeground(Z)V

    .line 234
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->stopSelf()V

    .line 235
    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 71
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/GuardService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 72
    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 75
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/GuardService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 76
    return-void
.end method

.method private syncOverlay(Landroid/content/Context;)V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 164
    .line 165
    const-string v1, "ovl"

    invoke-static {p1, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 166
    const/4 v0, 0x1

    .line 168
    :cond_0
    if-eqz v0, :cond_3

    .line 169
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    if-nez v0, :cond_1

    .line 170
    new-instance v0, Lcom/x4d/magisk/FpsOverlay;

    invoke-direct {v0, p1}, Lcom/x4d/magisk/FpsOverlay;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->start()V

    .line 177
    :cond_2
    :goto_0
    return-void

    .line 173
    :cond_3
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    if-eqz v0, :cond_2

    .line 174
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->stop()V

    .line 175
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    goto :goto_0
.end method

.method private text()Ljava/lang/String;
    .locals 8

    .prologue
    .line 353
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 354
    const-string v1, "master"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 355
    const-string v0, "Stats overlay is on"

    .line 365
    :goto_0
    return-object v0

    .line 357
    :cond_0
    sget-object v1, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-nez v1, :cond_3

    .line 358
    invoke-static {v0}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 359
    if-nez v0, :cond_1

    .line 360
    const-string v0, "Watching \u00b7 pick games in the app"

    goto :goto_0

    .line 362
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Watching "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    const-string v0, " game"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, " games"

    goto :goto_1

    .line 364
    :cond_3
    invoke-static {v0}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v1

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Boosting "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/x4d/magisk/Boost;->activeLabel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v4, Lcom/x4d/magisk/Boost;->freedBytes:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lcom/x4d/magisk/Boost;->freedBytes:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " freed"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v0, 0x0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b0C"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_4
    const-string v0, ""

    goto :goto_2

    :cond_5
    const-string v0, ""

    goto :goto_3
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 192
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .prologue
    .line 80
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 81
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/GuardService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->nm:Landroid/app/NotificationManager;

    .line 82
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "x4d_watchdog"

    const-string v2, "X4D Magisk watchdog"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 83
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 84
    const-string v1, "Shows while the game watchdog is running"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 85
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 86
    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->nm:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 87
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "x4d-guard"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->thread:Landroid/os/HandlerThread;

    .line 88
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 89
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    .line 90
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 91
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 92
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 93
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 94
    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->screenRx:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lcom/x4d/magisk/GuardService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 98
    :goto_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/GuardService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->screenOn:Z

    .line 99
    return-void

    .line 96
    :cond_0
    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->screenRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/x4d/magisk/GuardService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 197
    iput-boolean v0, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 198
    sput-boolean v0, Lcom/x4d/magisk/GuardService;->running:Z

    .line 199
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    invoke-virtual {v0}, Lcom/x4d/magisk/FpsOverlay;->stop()V

    .line 201
    iput-object v1, p0, Lcom/x4d/magisk/GuardService;->overlay:Lcom/x4d/magisk/FpsOverlay;

    .line 204
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->screenRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/GuardService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 208
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 210
    :cond_1
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 211
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/x4d/magisk/GuardService$6;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/GuardService$6;-><init>(Lcom/x4d/magisk/GuardService;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 216
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 217
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2

    .line 218
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 220
    :cond_2
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 221
    return-void

    .line 205
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 7

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x2

    const/4 v6, 0x0

    .line 103
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 104
    :goto_0
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->pin()V

    .line 105
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 106
    const-string v4, "com.x4d.magisk.STOP"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    const-string v0, "master"

    invoke-static {v3, v0, v6}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 108
    const-string v0, "manual"

    invoke-static {v3, v0, v6}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 109
    const-string v0, "ovl"

    invoke-static {v3, v0, v6}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 110
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->shutdown()V

    move v0, v1

    .line 160
    :goto_1
    return v0

    .line 103
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 113
    :cond_1
    const-string v0, "master"

    invoke-static {v3, v0, v6}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 114
    const-string v4, "ovl"

    invoke-static {v3, v4, v6}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v4

    .line 115
    if-nez v0, :cond_2

    if-nez v4, :cond_2

    .line 116
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->shutdown()V

    move v0, v1

    .line 117
    goto :goto_1

    .line 119
    :cond_2
    sget-boolean v4, Lcom/x4d/magisk/GuardService;->running:Z

    if-nez v4, :cond_3

    .line 120
    invoke-static {}, Lcom/x4d/magisk/Detect;->reset()V

    .line 122
    :cond_3
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeAsync()V

    .line 123
    invoke-static {v3}, Lcom/x4d/magisk/ModuleLink;->export(Landroid/content/Context;)V

    .line 124
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v4

    if-ne v4, v1, :cond_4

    .line 125
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/x4d/magisk/GuardService$3;

    invoke-direct {v5, p0, v3}, Lcom/x4d/magisk/GuardService$3;-><init>(Lcom/x4d/magisk/GuardService;Landroid/content/Context;)V

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 132
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 134
    :cond_4
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v4

    if-ne v4, v1, :cond_5

    invoke-static {v3}, Lcom/x4d/magisk/Caps;->battery(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 135
    new-instance v1, Ljava/lang/Thread;

    new-instance v4, Lcom/x4d/magisk/GuardService$4;

    invoke-direct {v4, p0, v3}, Lcom/x4d/magisk/GuardService$4;-><init>(Lcom/x4d/magisk/GuardService;Landroid/content/Context;)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 143
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 145
    :cond_5
    sput-boolean v2, Lcom/x4d/magisk/GuardService;->running:Z

    .line 146
    invoke-direct {p0, v3}, Lcom/x4d/magisk/GuardService;->syncOverlay(Landroid/content/Context;)V

    .line 147
    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    iget-object v4, p0, Lcom/x4d/magisk/GuardService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    if-eqz v0, :cond_6

    .line 149
    iput-boolean v2, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 150
    iget-object v0, p0, Lcom/x4d/magisk/GuardService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/GuardService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_2
    move v0, v2

    .line 160
    goto :goto_1

    .line 152
    :cond_6
    iput-boolean v6, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 153
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/GuardService$5;

    invoke-direct {v1, p0, v3}, Lcom/x4d/magisk/GuardService$5;-><init>(Lcom/x4d/magisk/GuardService;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 158
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_2
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 181
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 183
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "master"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ovl"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 184
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :cond_1
    :goto_0
    return-void

    .line 186
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public step()V
    .locals 12

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 246
    invoke-virtual {p0}, Lcom/x4d/magisk/GuardService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 247
    const-string v0, "master"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 248
    iput-boolean v3, p0, Lcom/x4d/magisk/GuardService;->alive:Z

    .line 249
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 250
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->end(Landroid/content/Context;)V

    .line 252
    :cond_0
    const-string v0, "ovl"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 253
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->shutdown()V

    .line 326
    :cond_1
    :goto_0
    return-void

    .line 258
    :cond_2
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->ensurePinned()V

    .line 259
    invoke-static {v4}, Lcom/x4d/magisk/ModuleLink;->beat(Landroid/content/Context;)V

    .line 260
    invoke-static {v4}, Lcom/x4d/magisk/ModuleLink;->moduleBoosting(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "manual"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    .line 261
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 262
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->end(Landroid/content/Context;)V

    .line 264
    :cond_3
    iget-boolean v0, p0, Lcom/x4d/magisk/GuardService;->yielded:Z

    if-nez v0, :cond_1

    .line 265
    iput-boolean v2, p0, Lcom/x4d/magisk/GuardService;->yielded:Z

    .line 266
    const-string v0, "Boot module owns this boost \u00b7 app waits"

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 271
    :cond_4
    iput-boolean v3, p0, Lcom/x4d/magisk/GuardService;->yielded:Z

    .line 272
    iget-boolean v0, p0, Lcom/x4d/magisk/GuardService;->screenOn:Z

    if-eqz v0, :cond_1

    .line 273
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 274
    const-string v0, "manual"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 275
    const-string v0, "manual"

    sget-object v5, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 276
    const-string v0, "manual"

    const-string v5, "Manual boost"

    invoke-static {v4, v0, v5, v2}, Lcom/x4d/magisk/Boost;->begin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 293
    :cond_5
    :goto_1
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 294
    invoke-static {v4}, Lcom/x4d/magisk/GameHold;->tick(Landroid/content/Context;)V

    const-string v0, "autoOpt"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 295
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v0

    .line 296
    sget-object v5, Lcom/x4d/magisk/Boost;->THERMAL_LIMIT:[I

    const-string v8, "thermal"

    invoke-static {v4, v8, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget v1, v5, v1

    .line 297
    const/4 v5, 0x0

    cmpl-float v5, v0, v5

    if-lez v5, :cond_6

    .line 298
    sget-boolean v5, Lcom/x4d/magisk/Boost;->cooling:Z

    if-nez v5, :cond_b

    int-to-float v5, v1

    cmpl-float v5, v0, v5

    if-ltz v5, :cond_b

    .line 299
    invoke-static {v4, v2, v0}, Lcom/x4d/magisk/Boost;->setCooling(Landroid/content/Context;ZF)V

    .line 307
    :cond_6
    :goto_2
    iget-wide v0, p0, Lcom/x4d/magisk/GuardService;->lastMaintain:J

    sub-long v0, v6, v0

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    .line 308
    iput-wide v6, p0, Lcom/x4d/magisk/GuardService;->lastMaintain:J

    .line 309
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->maintain(Landroid/content/Context;)V

    .line 324
    :cond_7
    :goto_3
    invoke-direct {p0}, Lcom/x4d/magisk/GuardService;->refreshNotification()V

    goto/16 :goto_0

    .line 279
    :cond_8
    const-string v0, "manual"

    sget-object v5, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 280
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->end(Landroid/content/Context;)V

    .line 282
    :cond_9
    invoke-static {v4}, Lcom/x4d/magisk/Detect;->foreground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 283
    invoke-static {v4}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v5

    .line 284
    if-eqz v0, :cond_a

    invoke-interface {v5, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 285
    iput-wide v6, p0, Lcom/x4d/magisk/GuardService;->lastSeen:J

    .line 286
    sget-object v5, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 287
    invoke-direct {p0, v0}, Lcom/x4d/magisk/GuardService;->labelOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v0, v5, v3}, Lcom/x4d/magisk/Boost;->begin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_1

    .line 289
    :cond_a
    sget-object v0, Lcom/x4d/magisk/Boost;->activePkg:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-wide v8, p0, Lcom/x4d/magisk/GuardService;->lastSeen:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x4e20

    cmp-long v0, v8, v10

    if-lez v0, :cond_5

    .line 290
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->end(Landroid/content/Context;)V

    goto/16 :goto_1

    .line 300
    :cond_b
    sget-boolean v2, Lcom/x4d/magisk/Boost;->cooling:Z

    if-eqz v2, :cond_6

    add-int/lit8 v1, v1, -0x3

    int-to-float v1, v1

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_6

    .line 301
    invoke-static {v4, v3, v0}, Lcom/x4d/magisk/Boost;->setCooling(Landroid/content/Context;ZF)V

    goto :goto_2

    .line 304
    :cond_c
    sget-boolean v0, Lcom/x4d/magisk/Boost;->cooling:Z

    if-eqz v0, :cond_6

    .line 305
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v0

    invoke-static {v4, v3, v0}, Lcom/x4d/magisk/Boost;->setCooling(Landroid/content/Context;ZF)V

    goto :goto_2

    .line 312
    :cond_d
    iput-wide v6, p0, Lcom/x4d/magisk/GuardService;->lastMaintain:J

    .line 313
    invoke-static {v4}, Lcom/x4d/magisk/Boost;->retry(Landroid/content/Context;)V

    invoke-static {v4}, Lcom/x4d/magisk/Adaptive;->tick(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 314
    const-string v5, "ramWatch"

    const-string v0, "ramAlways"

    invoke-static {v4, v0, v3}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    move v0, v1

    :goto_4
    invoke-static {v4, v5, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 315
    if-eqz v5, :cond_7

    const-string v0, "ram"

    invoke-static {v4, v0, v2}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 316
    if-ne v5, v2, :cond_10

    iget-wide v8, p0, Lcom/x4d/magisk/GuardService;->lastSweep:J

    sub-long v8, v6, v8

    const-wide/32 v10, 0x15f90

    cmp-long v0, v8, v10

    if-lez v0, :cond_10

    invoke-static {v4}, Lcom/x4d/magisk/Boost;->ramFreePct(Landroid/content/Context;)I

    move-result v0

    const/16 v8, 0x14

    if-ge v0, v8, :cond_10

    move v0, v2

    .line 317
    :goto_5
    if-ne v5, v1, :cond_11

    iget-wide v8, p0, Lcom/x4d/magisk/GuardService;->lastSweep:J

    sub-long v8, v6, v8

    const-wide/32 v10, 0x493e0

    cmp-long v1, v8, v10

    if-lez v1, :cond_11

    .line 318
    :goto_6
    if-nez v0, :cond_e

    if-eqz v2, :cond_7

    .line 319
    :cond_e
    iput-wide v6, p0, Lcom/x4d/magisk/GuardService;->lastSweep:J

    .line 320
    invoke-static {v4}, Lcom/x4d/magisk/Detect;->foreground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/x4d/magisk/Boost;->sweep(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_f
    move v0, v2

    .line 314
    goto :goto_4

    :cond_10
    move v0, v3

    .line 316
    goto :goto_5

    :cond_11
    move v2, v3

    .line 317
    goto :goto_6
.end method
