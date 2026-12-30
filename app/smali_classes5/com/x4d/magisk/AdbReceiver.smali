.class public Lcom/x4d/magisk/AdbReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AdbReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static notify(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 6

    .prologue
    .line 8
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 9
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ladb"

    const-string v3, "LADB pairing"

    const/4 v4, 0x4

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 10
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "ladb"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x108009b

    .line 11
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "X4D LADB"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 12
    if-eqz p2, :cond_0

    .line 13
    const/4 v2, 0x7

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/x4d/magisk/AdbReceiver;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v4, 0xa000000

    invoke-static {p0, v2, v3, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 15
    new-instance v3, Landroid/app/Notification$Action$Builder;

    const/4 v4, 0x0

    const-string v5, "Enter pairing code"

    invoke-direct {v3, v4, v5, v2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    new-instance v2, Landroid/app/RemoteInput$Builder;

    const-string v4, "code"

    invoke-direct {v2, v4}, Landroid/app/RemoteInput$Builder;-><init>(Ljava/lang/String;)V

    const-string v4, "6-digit code"

    .line 16
    invoke-virtual {v2, v4}, Landroid/app/RemoteInput$Builder;->setLabel(Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/RemoteInput$Builder;->build()Landroid/app/RemoteInput;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/Notification$Action$Builder;->addRemoteInput(Landroid/app/RemoteInput;)Landroid/app/Notification$Action$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 15
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 18
    :cond_0
    const/16 v2, 0x4d

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 19
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 21
    invoke-static {p2}, Landroid/app/RemoteInput;->getResultsFromIntent(Landroid/content/Intent;)Landroid/os/Bundle;

    move-result-object v0

    .line 22
    if-nez v0, :cond_0

    .line 33
    :goto_0
    return-void

    .line 23
    :cond_0
    const-string v1, "code"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 24
    const-string v1, "Pairing..."

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lcom/x4d/magisk/AdbReceiver;->notify(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 25
    invoke-virtual {p0}, Lcom/x4d/magisk/AdbReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v1

    .line 26
    new-instance v2, Lcom/x4d/magisk/AdbReceiver$1;

    invoke-direct {v2, p0, v0, p1, v1}, Lcom/x4d/magisk/AdbReceiver$1;-><init>(Lcom/x4d/magisk/AdbReceiver;Ljava/lang/String;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    .line 32
    invoke-virtual {v2}, Lcom/x4d/magisk/AdbReceiver$1;->start()V

    goto :goto_0
.end method
