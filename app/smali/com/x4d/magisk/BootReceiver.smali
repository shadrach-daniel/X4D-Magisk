.class public Lcom/x4d/magisk/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 12
    invoke-static {p1}, Lcom/x4d/magisk/PersistAdb;->onBoot(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/x4d/magisk/DevAuto;->onBoot(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/x4d/magisk/X4dShz;->onBoot(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/x4d/magisk/ScriptRunner;->resumeEnabled(Landroid/content/Context;)V

    :try_start_0
    const-string v0, "master"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/x4d/magisk/XiaomiPerf;->on(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ovl"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "boot"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 13
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeAsync()V

    .line 14
    invoke-static {p1}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    :cond_1
    :goto_0
    return-void

    .line 16
    :catch_0
    move-exception v0

    goto :goto_0
.end method
