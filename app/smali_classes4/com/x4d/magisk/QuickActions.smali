.class public final Lcom/x4d/magisk/QuickActions;
.super Ljava/lang/Object;
.source "QuickActions.java"


# static fields
.field private static final ICON:[Ljava/lang/String;

.field public static final KEYS:[Ljava/lang/String;

.field private static final LABEL:[Ljava/lang/String;

.field private static final LOCK:Ljava/lang/Object;

.field private static volatile busyKey:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 10
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "master"

    aput-object v1, v0, v3

    const-string v1, "manual"

    aput-object v1, v0, v4

    const-string v1, "ovl"

    aput-object v1, v0, v5

    const-string v1, "saver"

    aput-object v1, v0, v6

    const-string v1, "ram"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "deep"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "junk"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    .line 11
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Watchdog"

    aput-object v1, v0, v3

    const-string v1, "Boost"

    aput-object v1, v0, v4

    const-string v1, "Stats overlay"

    aput-object v1, v0, v5

    const-string v1, "Battery saver"

    aput-object v1, v0, v6

    const-string v1, "Clean RAM"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Deep clean"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Clean junk"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QuickActions;->LABEL:[Ljava/lang/String;

    .line 12
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "q_ic_shield"

    aput-object v1, v0, v3

    const-string v1, "q_ic_bolt"

    aput-object v1, v0, v4

    const-string v1, "q_ic_gauge"

    aput-object v1, v0, v5

    const-string v1, "q_ic_battery"

    aput-object v1, v0, v6

    const-string v1, "q_ic_chip"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "q_ic_spark"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "q_ic_trash"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QuickActions;->ICON:[Ljava/lang/String;

    .line 13
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/x4d/magisk/QuickActions;->LOCK:Ljava/lang/Object;

    .line 14
    const/4 v0, 0x0

    sput-object v0, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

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

.method public static anyBusy()Z
    .locals 1

    .prologue
    .line 65
    sget-object v0, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static busy(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 61
    if-eqz p0, :cond_0

    sget-object v0, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static exec(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 127
    const-string v2, "master"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 128
    const-string v2, "master"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    .line 129
    :goto_0
    const-string v2, "master"

    invoke-static {p0, v2, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 130
    if-eqz v0, :cond_2

    .line 131
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 132
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    if-eq v0, v5, :cond_1

    .line 133
    const-string v0, "Watchdog on. Auto-detect needs Usage access or Shizuku: open X4D and tap Set up permissions."

    .line 218
    :goto_1
    return-object v0

    :cond_0
    move v0, v1

    .line 128
    goto :goto_0

    .line 135
    :cond_1
    const-string v0, "Watchdog on. Open a selected game and it boosts automatically."

    goto :goto_1

    .line 137
    :cond_2
    const-string v0, "ovl"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/XiaomiPerf;->keep(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 138
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 142
    :goto_2
    const-string v0, "Watchdog off. Everything was restored."

    goto :goto_1

    .line 140
    :cond_3
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->stop(Landroid/content/Context;)V

    goto :goto_2

    .line 144
    :cond_4
    const-string v2, "manual"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 145
    const-string v2, "manual"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_5

    .line 146
    :goto_3
    const-string v1, "manual"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 147
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 148
    if-eqz v0, :cond_6

    const-string v0, "Manual boost on until you switch it off."

    goto :goto_1

    :cond_5
    move v0, v1

    .line 145
    goto :goto_3

    .line 148
    :cond_6
    const-string v0, "Manual boost off."

    goto :goto_1

    .line 150
    :cond_7
    const-string v2, "ovl"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 151
    const-string v2, "ovl"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_8

    move v2, v0

    .line 152
    :goto_4
    if-nez v2, :cond_9

    .line 153
    const-string v0, "ovl"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 154
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 155
    const-string v0, "Stats overlay off."

    goto :goto_1

    :cond_8
    move v2, v1

    .line 151
    goto :goto_4

    .line 157
    :cond_9
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->overlay(Landroid/content/Context;)Z

    move-result v2

    .line 158
    if-nez v2, :cond_a

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v3

    if-ne v3, v5, :cond_a

    .line 160
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/Caps;->grantOverlay(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 164
    :cond_a
    :goto_5
    if-nez v2, :cond_b

    .line 165
    const-string v0, "ovl"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 166
    const-string v0, "Allow \"Display over other apps\" for X4D first: open X4D, Stats overlay, switch it on once."

    goto :goto_1

    .line 168
    :cond_b
    const-string v1, "ovl"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 169
    invoke-static {p0}, Lcom/x4d/magisk/GuardService;->start(Landroid/content/Context;)V

    .line 170
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    if-ne v0, v5, :cond_c

    .line 171
    invoke-static {p0}, Lcom/x4d/magisk/LocalShell;->grantDump(Landroid/content/Context;)V

    .line 173
    :cond_c
    const-string v0, "Stats overlay on."

    goto/16 :goto_1

    .line 175
    :cond_d
    const-string v2, "saver"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 176
    const-string v2, "saver"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_e

    move v1, v0

    .line 177
    :cond_e
    const-string v2, "saver"

    invoke-static {p0, v2, v1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 178
    const-string v2, "saverTouched"

    invoke-static {p0, v2, v0}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 179
    if-eqz v1, :cond_f

    invoke-static {p0}, Lcom/x4d/magisk/Saver;->gamingBlocksSaver(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 180
    const-string v0, "Battery saver will turn on when the game ends."

    goto/16 :goto_1

    .line 182
    :cond_f
    invoke-static {p0}, Lcom/x4d/magisk/Saver;->apply(Landroid/content/Context;)Z

    move-result v0

    .line 183
    if-nez v0, :cond_10

    .line 184
    const-string v0, "Couldn\'t change battery saver. Run Set up permissions in X4D first."

    goto/16 :goto_1

    .line 186
    :cond_10
    if-eqz v1, :cond_11

    const-string v0, "Battery saver on."

    goto/16 :goto_1

    :cond_11
    const-string v0, "Battery saver off."

    goto/16 :goto_1

    .line 188
    :cond_12
    const-string v2, "ram"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 189
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->cleanRam(Landroid/content/Context;)J

    move-result-wide v0

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Clean RAM \u00b7 freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 191
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RAM cleaned \u00b7 freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 193
    :cond_13
    const-string v2, "deep"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 194
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->deepClean(Landroid/content/Context;)Lcom/x4d/magisk/Cleaner$Deep;

    move-result-object v0

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deep clean done \u00b7 RAM +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->ram:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 storage +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->disk:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    iget-boolean v2, v0, Lcom/x4d/magisk/Cleaner$Deep;->junk:Z

    if-nez v2, :cond_14

    .line 197
    const-string v2, ". Allow All files access in X4D to also clean junk files."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    :cond_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deep clean \u00b7 RAM +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->ram:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 storage +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->disk:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 202
    :cond_15
    const-string v2, "junk"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 203
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->hasStorage(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 204
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v2

    if-ne v2, v5, :cond_16

    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->grantStorage(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 205
    :cond_16
    const-string v0, "Allow All files access for X4D first (open X4D, tap Clean junk files once)."

    goto/16 :goto_1

    .line 208
    :cond_17
    invoke-static {}, Lcom/x4d/magisk/Cleaner;->scanJunk()Lcom/x4d/magisk/Cleaner$Scan;

    move-result-object v2

    .line 209
    const/4 v3, 0x5

    new-array v3, v3, [Z

    fill-array-data v3, :array_0

    invoke-static {v2, v3}, Lcom/x4d/magisk/Cleaner;->deleteJunk(Lcom/x4d/magisk/Cleaner$Scan;[Z)J

    move-result-wide v6

    .line 210
    const-wide/16 v2, 0x0

    .line 211
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v4

    if-ne v4, v5, :cond_18

    move v4, v0

    .line 212
    :goto_6
    if-eqz v4, :cond_1b

    .line 213
    invoke-static {p0}, Lcom/x4d/magisk/Cleaner;->cleanCaches(Landroid/content/Context;)J

    move-result-wide v0

    .line 215
    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Junk clean \u00b7 freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-long v8, v6, v0

    invoke-static {v8, v9}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 216
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Junk cleaned \u00b7 freed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v6, v7}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v4, :cond_19

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " + "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of app caches"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_8
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_18
    move v4, v1

    .line 211
    goto :goto_6

    .line 216
    :cond_19
    const-string v0, ". App caches need Shizuku or root."

    goto :goto_8

    .line 218
    :cond_1a
    const-string v0, ""

    goto/16 :goto_1

    .line 161
    :catch_0
    move-exception v3

    goto/16 :goto_5

    :cond_1b
    move-wide v0, v2

    goto :goto_7

    .line 209
    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
    .end array-data
.end method

.method public static icon(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 34
    invoke-static {p0}, Lcom/x4d/magisk/QuickActions;->idx(Ljava/lang/String;)I

    move-result v0

    .line 35
    if-gez v0, :cond_0

    sget-object v0, Lcom/x4d/magisk/QuickActions;->ICON:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_0
    sget-object v1, Lcom/x4d/magisk/QuickActions;->ICON:[Ljava/lang/String;

    aget-object v0, v1, v0

    goto :goto_0
.end method

.method private static idx(Ljava/lang/String;)I
    .locals 2

    .prologue
    .line 20
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 21
    sget-object v1, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 25
    :goto_1
    return v0

    .line 20
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 25
    :cond_1
    const/4 v0, -0x1

    goto :goto_1
.end method

.method public static isToggle(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 40
    invoke-static {p0}, Lcom/x4d/magisk/QuickActions;->idx(Ljava/lang/String;)I

    move-result v0

    .line 41
    if-ltz v0, :cond_0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 29
    invoke-static {p0}, Lcom/x4d/magisk/QuickActions;->idx(Ljava/lang/String;)I

    move-result v0

    .line 30
    if-gez v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    sget-object v1, Lcom/x4d/magisk/QuickActions;->LABEL:[Ljava/lang/String;

    aget-object p0, v1, v0

    goto :goto_0
.end method

.method public static last(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "q_last_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static run(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 101
    invoke-static {p1}, Lcom/x4d/magisk/QuickActions;->idx(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    .line 124
    :goto_0
    return-void

    .line 104
    :cond_0
    sget-object v1, Lcom/x4d/magisk/QuickActions;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 105
    :try_start_0
    sget-object v0, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Still working on "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    invoke-static {v2}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    monitor-exit v1

    goto :goto_0

    .line 110
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 109
    :cond_1
    :try_start_1
    sput-object p1, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    .line 110
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 111
    invoke-static {p0}, Lcom/x4d/magisk/QuickWidgets;->refreshAll(Landroid/content/Context;)V

    .line 114
    :try_start_2
    invoke-static {p0, p1}, Lcom/x4d/magisk/QuickActions;->exec(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result-object v0

    .line 118
    :goto_1
    const/4 v1, 0x0

    sput-object v1, Lcom/x4d/magisk/QuickActions;->busyKey:Ljava/lang/String;

    .line 119
    invoke-static {p1}, Lcom/x4d/magisk/QuickActions;->isToggle(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "q_last_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->setStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_2
    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 123
    invoke-static {p0}, Lcom/x4d/magisk/QuickWidgets;->refreshAll(Landroid/content/Context;)V

    goto :goto_0

    .line 115
    :catch_0
    move-exception v0

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, "something went wrong."

    goto :goto_2
.end method

.method public static runAsync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .prologue
    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 86
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/QuickActions$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/x4d/magisk/QuickActions$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 96
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 97
    return-void
.end method

.method public static state(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 45
    const-string v1, "master"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    const-string v1, "master"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 57
    :cond_0
    :goto_0
    return v0

    .line 48
    :cond_1
    const-string v1, "manual"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 49
    const-string v1, "manual"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    .line 51
    :cond_2
    const-string v1, "ovl"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 52
    const-string v1, "ovl"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    .line 54
    :cond_3
    const-string v1, "saver"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 55
    const-string v1, "saver"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0
.end method

.method static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/x4d/magisk/QuickActions$1;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/QuickActions$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    return-void
.end method
