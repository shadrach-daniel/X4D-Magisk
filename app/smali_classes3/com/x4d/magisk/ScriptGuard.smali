.class public Lcom/x4d/magisk/ScriptGuard;
.super Landroid/app/Service;
.source "ScriptGuard.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "x4d_scripts"

.field private static final FAST:J = 0x1388L

.field private static final FAST_WINDOW:J = 0x2bf20L

.field private static final NID:I = 0x10f8

.field private static final SLOW:J = 0x7530L

.field static volatile alive:Z


# instance fields
.field private bornAt:J

.field private h:Landroid/os/Handler;

.field private nm:Landroid/app/NotificationManager;

.field private shown:I

.field private t:Landroid/os/HandlerThread;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x0

    sput-boolean v0, Lcom/x4d/magisk/ScriptGuard;->alive:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 31
    const/4 v0, -0x1

    iput v0, p0, Lcom/x4d/magisk/ScriptGuard;->shown:I

    .line 33
    new-instance v0, Lcom/x4d/magisk/ScriptGuard$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/ScriptGuard$1;-><init>(Lcom/x4d/magisk/ScriptGuard;)V

    iput-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/ScriptGuard;)I
    .locals 1

    .prologue
    .line 18
    iget v0, p0, Lcom/x4d/magisk/ScriptGuard;->shown:I

    return v0
.end method

.method static synthetic access$002(Lcom/x4d/magisk/ScriptGuard;I)I
    .locals 0

    .prologue
    .line 18
    iput p1, p0, Lcom/x4d/magisk/ScriptGuard;->shown:I

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/ScriptGuard;I)Landroid/app/Notification;
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/x4d/magisk/ScriptGuard;->build(I)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/x4d/magisk/ScriptGuard;)Landroid/app/NotificationManager;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->nm:Landroid/app/NotificationManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/ScriptGuard;)J
    .locals 2

    .prologue
    .line 18
    iget-wide v0, p0, Lcom/x4d/magisk/ScriptGuard;->bornAt:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/x4d/magisk/ScriptGuard;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    return-object v0
.end method

.method private build(I)Landroid/app/Notification;
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 129
    invoke-virtual {p0}, Lcom/x4d/magisk/ScriptGuard;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ic_stat_x4d"

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/x4d/magisk/ScriptGuard;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 130
    if-nez v0, :cond_0

    const v0, 0x1080020

    .line 131
    :cond_0
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "x4d_scripts"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 132
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 133
    const-string v0, "X4D Magisk - Scripts kept alive"

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne p1, v4, :cond_2

    const-string v0, " script on, auto restart"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 135
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 136
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 137
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 138
    const-string v0, "service"

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 139
    invoke-virtual {p0}, Lcom/x4d/magisk/ScriptGuard;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/x4d/magisk/ScriptGuard;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 140
    if-eqz v0, :cond_1

    .line 141
    const/high16 v2, 0xc000000

    invoke-static {p0, v5, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 143
    :cond_1
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0

    .line 134
    :cond_2
    const-string v0, " scripts on, auto restart"

    goto :goto_0
.end method

.method public static ensure(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 60
    if-nez v0, :cond_0

    .line 62
    :goto_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/ScriptGuard;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    :goto_1
    return-void

    .line 63
    :catch_0
    move-exception v0

    .line 64
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->sweepAsync(Landroid/content/Context;)V

    goto :goto_1

    :cond_0
    move-object p0, v0

    goto :goto_0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 117
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .prologue
    .line 70
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-static {p0}, Lcom/x4d/magisk/A11yGuard;->start(Landroid/content/Context;)V

    .line 71
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/ScriptGuard;->alive:Z

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/x4d/magisk/ScriptGuard;->bornAt:J

    .line 73
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ScriptGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->nm:Landroid/app/NotificationManager;

    .line 74
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "x4d_scripts"

    const-string v2, "X4D script keeper"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 75
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 76
    const-string v1, "Shows while scripts from Manager Files are being kept running"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 77
    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard;->nm:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 78
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "x4d-scripts"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->t:Landroid/os/HandlerThread;

    .line 79
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->t:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 80
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard;->t:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    .line 81
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 122
    const/4 v0, 0x0

    sput-boolean v0, Lcom/x4d/magisk/ScriptGuard;->alive:Z

    .line 123
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->t:Landroid/os/HandlerThread;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->t:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 125
    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 126
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 85
    invoke-virtual {p0}, Lcom/x4d/magisk/ScriptGuard;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/ScriptKeeper;->app:Landroid/content/Context;

    .line 87
    :try_start_0
    iget v0, p0, Lcom/x4d/magisk/ScriptGuard;->shown:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ScriptGuard;->build(I)Landroid/app/Notification;

    move-result-object v0

    .line 88
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    .line 89
    const/16 v1, 0x10f8

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v1, v0, v2}, Lcom/x4d/magisk/ScriptGuard;->startForeground(ILandroid/app/Notification;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 96
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/ScriptGuard$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ScriptGuard$2;-><init>(Lcom/x4d/magisk/ScriptGuard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 102
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptGuard;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 103
    return v3

    .line 91
    :cond_0
    const/16 v1, 0x10f8

    :try_start_1
    invoke-virtual {p0, v1, v0}, Lcom/x4d/magisk/ScriptGuard;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 93
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 108
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 110
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/ScriptKeeper;->enabled(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/ScriptGuard;->ensure(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    :cond_0
    :goto_0
    return-void

    .line 111
    :catch_0
    move-exception v0

    goto :goto_0
.end method
