.class public final Lcom/x4d/magisk/Adb;
.super Ljava/lang/Object;
.source "Adb.java"


# static fields
.field private static final LOCAL:Ljava/lang/String; = "localhost:5555"

.field private static volatile checkedAt:J

.field public static volatile last:Ljava/lang/String;

.field private static volatile ok:Z

.field private static volatile probing:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const-string v0, ""

    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .prologue
    .line 16
    sput-boolean p0, Lcom/x4d/magisk/Adb;->probing:Z

    return p0
.end method

.method public static declared-synchronized connect()Z
    .locals 9

    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/X4dShz;->grant(Landroid/content/Context;)V

    invoke-static {}, Lcom/x4d/magisk/X4dBridge;->keepUsbDebugging()V

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 190
    const-class v2, Lcom/x4d/magisk/Adb;

    monitor-enter v2

    .line 191
    :try_start_0
    const-class v3, Lcom/x4d/magisk/Adb;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 193
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v4

    .line 194
    invoke-static {}, Lcom/x4d/magisk/Adb;->tcpUp()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-result v5

    if-eqz v5, :cond_0

    .line 223
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/x4d/magisk/Adb;->checkedAt:J

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 226
    :goto_0
    monitor-exit v2

    return v0

    .line 197
    :cond_0
    :try_start_3
    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v4, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v5, "adb_wifi_enabled"

    const/4 v6, 0x0

    invoke-static {v0, v5, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_1

    .line 198
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v5, "adb_wifi_enabled"

    const/4 v6, 0x1

    invoke-static {v0, v5, v6}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 199
    const-wide/16 v6, 0x5dc

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 201
    :cond_1
    const-string v0, "_adb-tls-connect._tcp"

    invoke-static {v0}, Lcom/x4d/magisk/Adb;->findPort(Ljava/lang/String;)I

    move-result v0

    .line 202
    if-nez v0, :cond_2

    .line 203
    const/4 v0, 0x0

    sput-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    .line 204
    const-string v0, "Turn on Wireless debugging (Wi-Fi needed)."

    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move v0, v1

    .line 223
    :goto_1
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/x4d/magisk/Adb;->checkedAt:J

    .line 225
    :goto_2
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 190
    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0

    .line 206
    :cond_2
    :try_start_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "localhost:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 207
    const/16 v0, 0xf

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "connect"

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v5, v6, v7

    invoke-static {v0, v6}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    .line 208
    const/16 v0, 0xa

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "-s"

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v5, v6, v7

    const/4 v7, 0x2

    const-string v8, "shell"

    aput-object v8, v6, v7

    const/4 v7, 0x3

    const-string v8, "id"

    aput-object v8, v6, v7

    invoke-static {v0, v6}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "uid=2000"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    .line 209
    sget-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    if-eqz v0, :cond_3

    .line 210
    invoke-static {v4}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "serial"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 212
    :cond_3
    sget-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    if-eqz v0, :cond_5

    const-string v0, "Connected. LADB is ready."

    :goto_3
    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    .line 213
    sget-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    if-eqz v0, :cond_4

    .line 214
    invoke-static {v5}, Lcom/x4d/magisk/Adb;->startShizuku(Ljava/lang/String;)V

    .line 215
    invoke-static {v5}, Lcom/x4d/magisk/Adb;->enableTcp(Ljava/lang/String;)V

    .line 217
    :cond_4
    sget-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    goto :goto_1

    .line 212
    :cond_5
    const-string v0, "Not connected. Pair again."
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    .line 219
    :catch_0
    move-exception v0

    .line 220
    const/4 v4, 0x0

    :try_start_7
    sput-boolean v4, Lcom/x4d/magisk/Adb;->ok:Z

    .line 221
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 223
    :try_start_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/x4d/magisk/Adb;->checkedAt:J

    move v0, v1

    .line 224
    goto/16 :goto_2

    .line 223
    :catchall_2
    move-exception v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/x4d/magisk/Adb;->checkedAt:J

    .line 224
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0
.end method

.method public static ctx()Landroid/content/Context;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 24
    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    :goto_0
    return-object v0

    .line 25
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 26
    goto :goto_0
.end method

.method private static enableTcp(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 180
    const/16 v0, 0xf

    const/4 v1, 0x4

    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "-s"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const/4 v2, 0x2

    const-string v3, "tcpip"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "5555"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    .line 181
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 182
    invoke-static {}, Lcom/x4d/magisk/Adb;->tcpUp()Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    const/16 v0, 0xf

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "connect"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    :cond_0
    :goto_0
    return-void

    .line 185
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static findPort(Ljava/lang/String;)I
    .locals 8

    .prologue
    const/4 v2, 0x1

    const/4 v7, 0x0

    .line 77
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v0

    const-string v1, "servicediscovery"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/nsd/NsdManager;

    .line 78
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 79
    new-array v2, v2, [I

    aput v7, v2, v7

    .line 80
    new-instance v3, Lcom/x4d/magisk/Adb$2;

    invoke-direct {v3, v0, v2, v1}, Lcom/x4d/magisk/Adb$2;-><init>(Landroid/net/nsd/NsdManager;[ILjava/util/concurrent/CountDownLatch;)V

    .line 120
    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {v0, p0, v4, v3}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 121
    const-wide/16 v4, 0x6

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v4, v5, v6}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 122
    invoke-virtual {v0, v3}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    :goto_0
    aget v0, v2, v7

    return v0

    .line 123
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static local(Landroid/net/nsd/NsdServiceInfo;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 130
    :try_start_0
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v1}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 132
    :cond_0
    :goto_0
    return v0

    .line 131
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static declared-synchronized pair(Ljava/lang/String;)Z
    .locals 9

    .prologue
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->allowLadb()V

    const/4 v0, 0x0

    .line 137
    const-class v2, Lcom/x4d/magisk/Adb;

    monitor-enter v2

    .line 138
    :try_start_0
    const-class v3, Lcom/x4d/magisk/Adb;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 140
    :try_start_1
    const-string v1, "_adb-tls-pairing._tcp"

    invoke-static {v1}, Lcom/x4d/magisk/Adb;->findPort(Ljava/lang/String;)I

    move-result v1

    .line 141
    if-nez v1, :cond_0

    .line 142
    const-string v1, "Pairing popup not found. Keep it open and try again."

    sput-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    :goto_0
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 156
    monitor-exit v2

    return v0

    .line 144
    :cond_0
    const/16 v4, 0x14

    const/4 v5, 0x3

    :try_start_3
    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "pair"

    aput-object v7, v5, v6

    const/4 v6, 0x1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "localhost:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v6

    const/4 v1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v4, v5}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 145
    const-string v4, "Successfully paired"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 146
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "paired"

    const/4 v5, 0x1

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 147
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result v0

    goto :goto_0

    .line 149
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Pairing failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 152
    :catch_0
    move-exception v1

    .line 153
    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    goto/16 :goto_0

    .line 155
    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 137
    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public static ready()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 239
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v1

    .line 240
    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "paired"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 253
    :cond_0
    :goto_0
    return v0

    .line 243
    :cond_1
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v0

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/x4d/magisk/Adb;->probing:Z

    if-nez v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/x4d/magisk/Adb;->checkedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 244
    const/4 v0, 0x1

    sput-boolean v0, Lcom/x4d/magisk/Adb;->probing:Z

    .line 245
    new-instance v0, Lcom/x4d/magisk/Adb$3;

    invoke-direct {v0}, Lcom/x4d/magisk/Adb$3;-><init>()V

    .line 251
    invoke-virtual {v0}, Lcom/x4d/magisk/Adb$3;->start()V

    .line 253
    :cond_2
    sget-boolean v0, Lcom/x4d/magisk/Adb;->ok:Z

    goto :goto_0
.end method

.method static varargs run(I[Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 35
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v0

    .line 36
    array-length v1, p1

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 37
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/libadb.so"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    .line 38
    array-length v2, p1

    invoke-static {p1, v4, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 40
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 41
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    const-string v3, "HOME"

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    const-string v3, "LOGNAME"

    const-string v4, "X4D"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    const-string v3, "HOSTNAME"

    const-string v4, "Magisk"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    const-string v3, "TMPDIR"

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 46
    new-instance v1, Lcom/x4d/magisk/Adb$1;

    invoke-direct {v1, p0, v0}, Lcom/x4d/magisk/Adb$1;-><init>(ILjava/lang/Process;)V

    .line 56
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 61
    :goto_0
    :try_start_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    .line 62
    if-eqz v4, :cond_0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    const v6, 0x1e8480

    if-lt v5, v6, :cond_1

    .line 71
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 72
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 73
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/x4d/magisk/PersistAdb;->cmd([Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 65
    :cond_1
    :try_start_1
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 68
    throw v0
.end method

.method public static shell(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 257
    const/16 v0, 0xb4

    new-array v1, v9, [Ljava/lang/String;

    const-string v2, "-s"

    aput-object v2, v1, v5

    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "serial"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    const-string v2, "shell"

    aput-object v2, v1, v7

    aput-object p0, v1, v8

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 258
    const-string v1, "error:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "adb:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 259
    :cond_0
    sput-boolean v5, Lcom/x4d/magisk/Adb;->ok:Z

    .line 260
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 261
    const/16 v0, 0xb4

    new-array v1, v9, [Ljava/lang/String;

    const-string v2, "-s"

    aput-object v2, v1, v5

    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "serial"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    const-string v2, "shell"

    aput-object v2, v1, v7

    aput-object p0, v1, v8

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 265
    :cond_1
    return-object v0

    .line 263
    :cond_2
    new-instance v0, Ljava/io/IOException;

    sget-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .prologue
    .line 31
    const-string v0, "ladb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static startShizuku(Ljava/lang/String;)V
    .locals 5

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->shizukuOff()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .prologue
    .line 231
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v0, 0x1e

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "-s"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p0, v2, v3

    const/4 v3, 0x2

    const-string v4, "shell"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"

    aput-object v4, v2, v3

    invoke-static {v0, v2}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "X4DRUN"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\nShizuku is running."

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    .line 235
    :goto_1
    return-void

    .line 231
    :cond_1
    const-string v0, "\nShizuku not started."
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 232
    :catch_0
    move-exception v0

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nCould not start Shizuku."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    goto :goto_1
.end method

.method private static tcpUp()Z
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 164
    const/16 v2, 0x8

    const/4 v3, 0x2

    :try_start_0
    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "connect"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "localhost:5555"

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    .line 165
    const/16 v2, 0x8

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "-s"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "localhost:5555"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const-string v5, "shell"

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const-string v5, "id"

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "uid=2000"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 166
    const/4 v2, 0x1

    sput-boolean v2, Lcom/x4d/magisk/Adb;->ok:Z

    .line 167
    invoke-static {}, Lcom/x4d/magisk/Adb;->ctx()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Adb;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "serial"

    const-string v4, "localhost:5555"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->markPaired()V

    .line 168
    const-string v2, "Connected over local ADB. No Wi-Fi needed."

    sput-object v2, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    .line 169
    const-string v2, "localhost:5555"

    invoke-static {v2}, Lcom/x4d/magisk/Adb;->startShizuku(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    :goto_0
    return v0

    .line 172
    :catch_0
    move-exception v0

    :cond_0
    move v0, v1

    .line 174
    goto :goto_0
.end method
