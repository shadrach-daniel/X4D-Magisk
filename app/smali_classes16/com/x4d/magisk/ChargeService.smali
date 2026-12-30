.class public Lcom/x4d/magisk/ChargeService;
.super Landroid/app/Service;
.source "ChargeService.java"


# static fields
.field private static final LIST:Ljava/lang/String; = "K=\" $( { dumpsys activity activities | grep ResumedActivity | grep -oE \' [A-Za-z0-9_.]+/\' | tr -d \' /\'; dumpsys activity services | awk \'/\\* ServiceRecord/{split($4,a,\"/\");p=a[1]} /isForeground=true/{print p}\'; cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n1 | cut -d/ -f1; settings get secure default_input_method | cut -d/ -f1; settings get secure enabled_accessibility_services | tr \':\' \'\\n\' | cut -d/ -f1; cmd role get-role-holders android.app.role.SMS; cmd role get-role-holders android.app.role.DIALER; cmd appops query-op RUN_ANY_IN_BACKGROUND ignore; } | tr \'\\n;\' \'  \') \"; for p in $(pm list packages -3 | cut -d: -f2); do case $p in com.x4d.*|moe.shizuku.*|*clock*|*alarm*) continue;; esac; case \"$K\" in *\" $p \"*) ;; *) echo $p;; esac; done"


# instance fields
.field private checked:J

.field private h:Landroid/os/Handler;

.field private final ht:Landroid/os/HandlerThread;

.field private plugged:I

.field private r:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 24
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 28
    const/4 v0, -0x1

    iput v0, p0, Lcom/x4d/magisk/ChargeService;->plugged:I

    .line 30
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "boost"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/x4d/magisk/ChargeService;->ht:Landroid/os/HandlerThread;

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/ChargeService;)I
    .locals 1

    .prologue
    .line 24
    iget v0, p0, Lcom/x4d/magisk/ChargeService;->plugged:I

    return v0
.end method

.method static synthetic access$002(Lcom/x4d/magisk/ChargeService;I)I
    .locals 0

    .prologue
    .line 24
    iput p1, p0, Lcom/x4d/magisk/ChargeService;->plugged:I

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/ChargeService;)J
    .locals 2

    .prologue
    .line 24
    iget-wide v0, p0, Lcom/x4d/magisk/ChargeService;->checked:J

    return-wide v0
.end method

.method static synthetic access$102(Lcom/x4d/magisk/ChargeService;J)J
    .locals 1

    .prologue
    .line 24
    iput-wide p1, p0, Lcom/x4d/magisk/ChargeService;->checked:J

    return-wide p1
.end method

.method static synthetic access$200(Lcom/x4d/magisk/ChargeService;)V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Lcom/x4d/magisk/ChargeService;->hold()V

    return-void
.end method

.method private cap(Landroid/content/SharedPreferences;)V
    .locals 5

    .prologue
    .line 191
    invoke-direct {p0}, Lcom/x4d/magisk/ChargeService;->targetHz()I

    move-result v0

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 193
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 194
    const-string v3, "system"

    const-string v4, "peak_refresh_rate"

    invoke-direct {p0, p1, v3, v4, v1}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    const-string v3, "system"

    const-string v4, "min_refresh_rate"

    invoke-direct {p0, p1, v3, v4, v1}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    const-string v3, "system"

    const-string v4, "user_refresh_rate"

    invoke-direct {p0, p1, v3, v4, v2}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const-string v3, "system"

    const-string v4, "max_refresh_rate"

    invoke-direct {p0, p1, v3, v4, v1}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    const-string v1, "secure"

    const-string v3, "user_refresh_rate"

    invoke-direct {p0, p1, v1, v3, v2}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    const-string v1, "secure"

    const-string v3, "miui_refresh_rate"

    invoke-direct {p0, p1, v1, v3, v2}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->modeCmd(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 201
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mode"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 203
    :cond_0
    return-void
.end method

.method private change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 141
    invoke-direct {p0, p2, p3}, Lcom/x4d/magisk/ChargeService;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 145
    if-nez v0, :cond_0

    .line 146
    const-string v0, "null"

    .line 148
    :cond_0
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 150
    :cond_1
    invoke-direct {p0, p2, p3, p4}, Lcom/x4d/magisk/ChargeService;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 151
    return-void
.end method

.method private get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settings get "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 97
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1

    .line 98
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "null"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 104
    :goto_0
    return-object v0

    .line 98
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 101
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/ChargeService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 102
    const-string v2, "secure"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-static {v1, p2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 103
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private hold()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 206
    const-string v0, "boost"

    invoke-static {p0, v0}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "true"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 214
    :cond_0
    :goto_0
    return-void

    .line 209
    :cond_1
    const-string v0, "system"

    const-string v1, "peak_refresh_rate"

    invoke-direct {p0, v0, v1}, Lcom/x4d/magisk/ChargeService;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 210
    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ChargeService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v4}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 211
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/x4d/magisk/ChargeService;->targetHz()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v0

    invoke-direct {p0}, Lcom/x4d/magisk/ChargeService;->targetHz()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 212
    :cond_2
    const-string v0, "x4dsaved"

    invoke-virtual {p0, v0, v4}, Lcom/x4d/magisk/ChargeService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->cap(Landroid/content/SharedPreferences;)V

    goto :goto_0
.end method

.method private modeCmd(I)Ljava/lang/String;
    .locals 10

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 154
    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ChargeService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v5

    .line 156
    const v2, 0x4479c000    # 999.0f

    .line 157
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v6

    .line 159
    array-length v7, v6

    move v1, v4

    :goto_0
    if-ge v3, v7, :cond_1

    aget-object v0, v6, v3

    .line 160
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_3

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-ne v8, v9, :cond_3

    .line 161
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    .line 162
    cmpg-float v8, v0, v2

    if-gez v8, :cond_0

    move v2, v0

    .line 165
    :cond_0
    add-int/lit8 v8, p1, 0x1

    int-to-float v8, v8

    cmpg-float v8, v0, v8

    if-gtz v8, :cond_3

    cmpl-float v8, v0, v1

    if-lez v8, :cond_3

    .line 159
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_0

    .line 170
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd display set-user-preferred-display-mode "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 171
    cmpg-float v3, v1, v4

    if-gtz v3, :cond_2

    .line 174
    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    move v2, v1

    goto :goto_2

    :cond_3
    move v0, v1

    goto :goto_1
.end method

.method private put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 109
    const-string v0, "null"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 110
    if-eqz v2, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "settings delete "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 111
    invoke-direct {p0, p1, p2}, Lcom/x4d/magisk/ChargeService;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    if-eqz v2, :cond_2

    if-nez v0, :cond_3

    .line 113
    :cond_0
    const/4 v0, 0x1

    .line 126
    :goto_1
    return v0

    .line 110
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "settings put "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 112
    :cond_2
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    :cond_3
    if-eqz v2, :cond_4

    move v0, v1

    .line 117
    goto :goto_1

    .line 120
    :cond_4
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/ChargeService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 121
    const-string v2, "secure"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 122
    invoke-static {v0, p2, p3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_1

    .line 124
    :cond_5
    invoke-static {v0, p2, p3}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_1

    .line 125
    :catch_0
    move-exception v0

    move v0, v1

    .line 126
    goto :goto_1
.end method

.method private shell(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 132
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 133
    invoke-static {p1}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 137
    :goto_0
    return-object v0

    .line 135
    :catch_0
    move-exception v0

    .line 137
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private targetHz()I
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 178
    const-string v0, "hz30"

    invoke-static {p0, v0}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ChargeService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v2

    .line 181
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_1

    aget-object v1, v3, v0

    .line 182
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    if-ne v5, v6, :cond_0

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v6

    if-ne v5, v6, :cond_0

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    const/high16 v5, 0x41f80000    # 31.0f

    cmpg-float v1, v1, v5

    if-gtz v1, :cond_0

    .line 183
    const/16 v0, 0x1e

    .line 187
    :goto_1
    return v0

    .line 181
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 187
    :cond_1
    const/16 v0, 0x3c

    goto :goto_1
.end method


# virtual methods
.method public apply()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 219
    invoke-static {p0}, Lcom/x4d/magisk/Auto;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "capped"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 220
    const-string v0, "x4dsaved"

    invoke-virtual {p0, v0, v5}, Lcom/x4d/magisk/ChargeService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 221
    const-string v1, "system"

    const-string v2, "screen_brightness_mode"

    const-string v3, "0"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    const-string v1, "system"

    const-string v2, "screen_brightness"

    invoke-direct {p0, v1, v2}, Lcom/x4d/magisk/ChargeService;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 223
    if-eqz v1, :cond_0

    .line 225
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x28

    if-le v1, v2, :cond_0

    .line 226
    const-string v1, "system"

    const-string v2, "screen_brightness"

    const-string v3, "40"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    :cond_0
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    .line 232
    const-string v1, "secure"

    const-string v2, "reduce_bright_colors_activated"

    const-string v3, "1"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    :cond_1
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->cap(Landroid/content/SharedPreferences;)V

    .line 235
    const-string v1, "loc"

    invoke-static {p0, v1}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 236
    const-string v1, "secure"

    const-string v2, "location_mode"

    const-string v3, "0"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ChargeService;->change(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    :cond_2
    const-string v1, "bt"

    invoke-static {p0, v1}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/x4d/magisk/ChargeService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "bluetooth_on"

    invoke-static {v1, v2, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v4, :cond_3

    const-string v1, "svc bluetooth disable"

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 239
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "bt"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 241
    :cond_3
    const-string v1, "limit"

    invoke-static {p0, v1}, Lcom/x4d/magisk/Auto;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "K=\" $( { dumpsys activity activities | grep ResumedActivity | grep -oE \' [A-Za-z0-9_.]+/\' | tr -d \' /\'; dumpsys activity services | awk \'/\\* ServiceRecord/{split($4,a,\"/\");p=a[1]} /isForeground=true/{print p}\'; cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n1 | cut -d/ -f1; settings get secure default_input_method | cut -d/ -f1; settings get secure enabled_accessibility_services | tr \':\' \'\\n\' | cut -d/ -f1; cmd role get-role-holders android.app.role.SMS; cmd role get-role-holders android.app.role.DIALER; cmd appops query-op RUN_ANY_IN_BACKGROUND ignore; } | tr \'\\n;\' \'  \') \"; for p in $(pm list packages -3 | cut -d: -f2); do case $p in com.x4d.*|moe.shizuku.*|*clock*|*alarm*) continue;; esac; case \"$K\" in *\" $p \"*) ;; *) echo $p;; esac; done"

    invoke-direct {p0, v1}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 242
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "apps"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    const/16 v4, 0x20

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 243
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_4

    .line 244
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "apps"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "for p in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; do cmd appops set $p RUN_ANY_IN_BACKGROUND ignore; am kill $p; done"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    .line 248
    :cond_4
    return-void

    .line 228
    :catch_0
    move-exception v1

    goto/16 :goto_0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 34
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .prologue
    .line 39
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 40
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService;->ht:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 41
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/ChargeService;->ht:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/ChargeService;->h:Landroid/os/Handler;

    .line 42
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ChargeService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "boost"

    const-string v3, "Charge Boost"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 43
    const/16 v0, 0x1c86

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "boost"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x108001e

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "Charge Boost ready"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/ChargeService;->startForeground(ILandroid/app/Notification;)V

    .line 44
    new-instance v0, Lcom/x4d/magisk/ChargeService$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/ChargeService$1;-><init>(Lcom/x4d/magisk/ChargeService;)V

    iput-object v0, p0, Lcom/x4d/magisk/ChargeService;->r:Landroid/content/BroadcastReceiver;

    .line 65
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService;->r:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/x4d/magisk/ChargeService;->h:Landroid/os/Handler;

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/x4d/magisk/ChargeService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 66
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService;->r:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/x4d/magisk/ChargeService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService;->ht:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 92
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 93
    return-void

    .line 89
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .prologue
    .line 70
    iget-object v0, p0, Lcom/x4d/magisk/ChargeService;->h:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/ChargeService$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ChargeService$2;-><init>(Lcom/x4d/magisk/ChargeService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 82
    const/4 v0, 0x1

    return v0
.end method

.method public restore()V
    .locals 8

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 253
    invoke-static {p0}, Lcom/x4d/magisk/Auto;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "capped"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 254
    const-string v0, "x4dsaved"

    invoke-virtual {p0, v0, v3}, Lcom/x4d/magisk/ChargeService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 255
    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 256
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 257
    const-string v6, "bt"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 258
    const-string v0, "svc bluetooth enable"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    move v0, v2

    .line 267
    :goto_1
    if-eqz v0, :cond_0

    .line 268
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    :cond_1
    move v0, v3

    .line 258
    goto :goto_1

    .line 259
    :cond_2
    const-string v6, "mode"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 260
    const-string v0, "forceHz"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_3

    const-string v0, "forceFps"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/HzFix;->cmd(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    move v0, v2

    goto :goto_1

    :cond_3
    const-string v0, "cmd display clear-user-preferred-display-mode"

    goto :goto_2

    :cond_4
    move v0, v3

    goto :goto_1

    .line 261
    :cond_5
    const-string v6, "apps"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 262
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "for p in "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "; do cmd appops set $p RUN_ANY_IN_BACKGROUND allow; done"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/ChargeService;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    move v0, v2

    goto :goto_1

    :cond_6
    move v0, v3

    goto :goto_1

    .line 264
    :cond_7
    const-string v6, "/"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 265
    aget-object v7, v6, v3

    aget-object v6, v6, v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v7, v6, v0}, Lcom/x4d/magisk/ChargeService;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_1

    .line 271
    :cond_8
    return-void
.end method
