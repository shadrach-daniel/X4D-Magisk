.class public final Lcom/x4d/magisk/QuickWidgets;
.super Ljava/lang/Object;
.source "QuickWidgets.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.x4d.magisk.QUICK"

.field private static final GOOD:I = -0xa01f50

.field private static final HOT:I = -0x9495

.field private static final OFF_TEXT:I = -0x4c000001

.field private static final ON_TEXT:I = -0x1

.field private static final PROVIDERS:[Ljava/lang/String;

.field private static final WARN:I = -0x37a9


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 19
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "WPanel"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "WStatus"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "WMaster"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "WManual"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "WOvl"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "WSaver"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "WRam"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "WDeep"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "WJunk"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QuickWidgets;->PROVIDERS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static arm(Landroid/content/Context;)V
    .locals 7

    .prologue
    const-wide/32 v4, 0x493e0

    .line 74
    :try_start_0
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 75
    const/4 v1, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v4

    const-wide/32 v4, 0x493e0

    const-string v6, "refresh"

    invoke-static {p0, v6}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-virtual/range {v0 .. v6}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :goto_0
    return-void

    .line 76
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static build(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;
    .locals 2

    .prologue
    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 109
    const-string v1, "panel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 110
    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickWidgets;->panel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v0

    .line 115
    :goto_0
    return-object v0

    .line 112
    :cond_0
    const-string v1, "status"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 113
    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickWidgets;->status(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v0

    goto :goto_0

    .line 115
    :cond_1
    invoke-static {p0, v0, p1}, Lcom/x4d/magisk/QuickWidgets;->single(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v0

    goto :goto_0
.end method

.method private static click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 3

    .prologue
    .line 64
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/x4d/magisk/QuickReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    const-string v1, "com.x4d.magisk.QUICK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "x4d://quick/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 67
    const-string v1, "k"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 68
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static disarmIfNone(Landroid/content/Context;)V
    .locals 9

    .prologue
    .line 82
    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 83
    sget-object v2, Lcom/x4d/magisk/QuickWidgets;->PROVIDERS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_1

    aget-object v4, v2, v0

    .line 84
    new-instance v5, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "com.x4d.magisk."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v4

    .line 85
    if-eqz v4, :cond_0

    array-length v4, v4

    if-lez v4, :cond_0

    .line 93
    :goto_1
    return-void

    .line 83
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 89
    :cond_1
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 90
    const-string v1, "refresh"

    invoke-static {p0, v1}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 91
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .prologue
    .line 30
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static paint(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;III)V
    .locals 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const v4, -0x4c000001

    .line 185
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->isToggle(Ljava/lang/String;)Z

    move-result v5

    .line 186
    if-eqz v5, :cond_2

    invoke-static {p0, p2}, Lcom/x4d/magisk/QuickActions;->state(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    .line 187
    :goto_0
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->busy(Ljava/lang/String;)Z

    move-result v6

    .line 188
    if-nez v0, :cond_0

    if-eqz v6, :cond_1

    :cond_0
    move v2, v1

    .line 189
    :cond_1
    const-string v1, "setBackgroundResource"

    if-eqz v2, :cond_3

    const-string v0, "q_bg_on"

    :goto_1
    const-string v5, "drawable"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p3, v1, v0}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 190
    const-string v1, "setColorFilter"

    if-eqz v2, :cond_5

    move v0, v3

    :goto_2
    invoke-virtual {p1, p4, v1, v0}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 191
    if-eqz v2, :cond_6

    :goto_3
    invoke-virtual {p1, p5, v3}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 192
    if-eqz v6, :cond_7

    const-string v0, "Working\u2026"

    :goto_4
    invoke-virtual {p1, p5, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 193
    invoke-static {p0, p2}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 194
    return-void

    :cond_2
    move v0, v2

    .line 186
    goto :goto_0

    .line 189
    :cond_3
    if-eqz v5, :cond_4

    const-string v0, "q_bg_off"

    goto :goto_1

    :cond_4
    const-string v0, "q_bg_act"

    goto :goto_1

    :cond_5
    move v0, v4

    .line 190
    goto :goto_2

    :cond_6
    move v3, v4

    .line 191
    goto :goto_3

    .line 192
    :cond_7
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method private static panel(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;
    .locals 9

    .prologue
    .line 141
    new-instance v1, Landroid/widget/RemoteViews;

    const-string v0, "q_widget_panel"

    const-string v2, "layout"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 142
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v0

    .line 143
    const-string v2, "q_temp"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lcom/x4d/magisk/QuickWidgets;->tempText(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 144
    const-string v2, "q_temp"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lcom/x4d/magisk/QuickWidgets;->tempColor(F)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 145
    const-string v0, "q_ram_text"

    const-string v2, "id"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const-string v2, "q_ram_bar"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v1, v0, v2}, Lcom/x4d/magisk/QuickWidgets;->ramInfo(Landroid/content/Context;Landroid/widget/RemoteViews;II)V

    .line 146
    const-string v0, "q_head"

    const-string v2, "id"

    invoke-static {p0, v0, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const-string v2, "refresh"

    invoke-static {p0, v2}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 147
    sget-object v7, Lcom/x4d/magisk/QuickActions;->KEYS:[Ljava/lang/String;

    array-length v8, v7

    const/4 v0, 0x0

    move v6, v0

    :goto_0
    if-ge v6, v8, :cond_0

    aget-object v2, v7, v6

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "q_b_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "id"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "q_i_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "id"

    invoke-static {p0, v0, v4}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "q_t_"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "id"

    invoke-static {p0, v0, v5}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/x4d/magisk/QuickWidgets;->paint(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;III)V

    .line 147
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_0

    .line 150
    :cond_0
    return-object v1
.end method

.method private static ramInfo(Landroid/content/Context;Landroid/widget/RemoteViews;II)V
    .locals 12

    .prologue
    const/4 v1, 0x0

    .line 119
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 120
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 121
    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 122
    const-wide/high16 v4, 0x41d0000000000000L    # 1.073741824E9

    .line 123
    iget-wide v6, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v6, v6

    div-double/2addr v6, v4

    .line 124
    iget-wide v8, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    iget-wide v10, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long/2addr v8, v10

    long-to-double v8, v8

    div-double v4, v8, v4

    .line 125
    iget-wide v8, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_0

    iget-wide v8, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    iget-wide v10, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x64

    mul-long/2addr v8, v10

    iget-wide v2, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    div-long v2, v8, v2

    long-to-int v0, v2

    .line 126
    :goto_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "RAM  %.1f / %.1f GB used  \u00b7  %d%% free"

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v8, v1

    const/4 v4, 0x1

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v8, v4

    const/4 v4, 0x2

    rsub-int/lit8 v5, v0, 0x64

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v8, v4

    invoke-static {v2, v3, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 127
    const/16 v2, 0x64

    invoke-virtual {p1, p3, v2, v0, v1}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 128
    return-void

    :cond_0
    move v0, v1

    .line 125
    goto :goto_0
.end method

.method public static refreshAll(Landroid/content/Context;)V
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 36
    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    .line 37
    sget-object v4, Lcom/x4d/magisk/QuickWidgets;->PROVIDERS:[Ljava/lang/String;

    array-length v5, v4

    move v2, v1

    :goto_0
    if-ge v2, v5, :cond_2

    aget-object v0, v4, v2

    .line 38
    new-instance v6, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "com.x4d.magisk."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-virtual {v3, v6}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v6

    .line 40
    if-eqz v6, :cond_0

    array-length v7, v6

    if-nez v7, :cond_1

    .line 37
    :cond_0
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 43
    :cond_1
    invoke-static {v0}, Lcom/x4d/magisk/QuickWidgets;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/x4d/magisk/QuickWidgets;->build(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v7

    .line 44
    array-length v8, v6

    move v0, v1

    :goto_1
    if-ge v0, v8, :cond_0

    aget v9, v6, v0

    .line 45
    invoke-virtual {v3, v9, v7}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 48
    :catch_0
    move-exception v0

    .line 50
    :cond_2
    invoke-static {p0}, Lcom/x4d/magisk/QTile;->refreshAll(Landroid/content/Context;)V

    .line 51
    return-void
.end method

.method private static single(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/RemoteViews;
    .locals 12

    .prologue
    .line 154
    new-instance v3, Landroid/widget/RemoteViews;

    const-string v0, "q_widget_single"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {v3, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 155
    const-string v0, "q_root"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 156
    const-string v0, "q_icon"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 157
    const-string v0, "q_name"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 158
    const-string v0, "q_state"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 159
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->isToggle(Ljava/lang/String;)Z

    move-result v8

    .line 160
    if-eqz v8, :cond_1

    invoke-static {p0, p2}, Lcom/x4d/magisk/QuickActions;->state(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 161
    :goto_0
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->busy(Ljava/lang/String;)Z

    move-result v9

    .line 162
    if-nez v0, :cond_0

    if-eqz v9, :cond_2

    :cond_0
    const/4 v1, 0x1

    .line 163
    :goto_1
    const-string v10, "setBackgroundResource"

    if-eqz v1, :cond_3

    const-string v2, "q_bg_on"

    :goto_2
    const-string v11, "drawable"

    invoke-static {p0, v2, v11}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v4, v10, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 164
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->icon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v10, "drawable"

    invoke-static {p0, v2, v10}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v5, v2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 165
    const-string v10, "setColorFilter"

    if-eqz v1, :cond_5

    const/4 v2, -0x1

    :goto_3
    invoke-virtual {v3, v5, v10, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 166
    invoke-static {p2}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v6, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 167
    if-eqz v1, :cond_6

    const/4 v2, -0x1

    :goto_4
    invoke-virtual {v3, v6, v2}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 169
    if-eqz v9, :cond_7

    .line 170
    const-string v0, "Working\u2026"

    .line 178
    :goto_5
    invoke-virtual {v3, v7, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 179
    if-eqz v1, :cond_b

    const v0, -0x470010

    :goto_6
    invoke-virtual {v3, v7, v0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 180
    invoke-static {p0, p2}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 181
    return-object v3

    .line 160
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 162
    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    .line 163
    :cond_3
    if-eqz v8, :cond_4

    const-string v2, "q_bg_off"

    goto :goto_2

    :cond_4
    const-string v2, "q_bg_act"

    goto :goto_2

    .line 165
    :cond_5
    const v2, -0x4c000001

    goto :goto_3

    .line 167
    :cond_6
    const v2, -0x4c000001

    goto :goto_4

    .line 171
    :cond_7
    if-eqz v8, :cond_9

    .line 172
    if-eqz v0, :cond_8

    const-string v0, "On"

    goto :goto_5

    :cond_8
    const-string v0, "Off"

    goto :goto_5

    .line 173
    :cond_9
    const-string v0, "ram"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/x4d/magisk/Boost;->ramFreePct(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "% free \u00b7 tap to clean"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 176
    :cond_a
    const-string v0, "Tap to clean"

    goto :goto_5

    .line 179
    :cond_b
    const v0, -0x4c000001

    goto :goto_6
.end method

.method private static status(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;
    .locals 4

    .prologue
    .line 131
    new-instance v0, Landroid/widget/RemoteViews;

    const-string v1, "q_widget_status"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 132
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->temperature(Landroid/content/Context;)F

    move-result v1

    .line 133
    const-string v2, "q_temp"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v1}, Lcom/x4d/magisk/QuickWidgets;->tempText(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 134
    const-string v2, "q_temp"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v1}, Lcom/x4d/magisk/QuickWidgets;->tempColor(F)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 135
    const-string v1, "q_ram_text"

    const-string v2, "id"

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v2, "q_ram_bar"

    const-string v3, "id"

    invoke-static {p0, v2, v3}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v0, v1, v2}, Lcom/x4d/magisk/QuickWidgets;->ramInfo(Landroid/content/Context;Landroid/widget/RemoteViews;II)V

    .line 136
    const-string v1, "q_root"

    const-string v2, "id"

    invoke-static {p0, v1, v2}, Lcom/x4d/magisk/QuickWidgets;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v2, "refresh"

    invoke-static {p0, v2}, Lcom/x4d/magisk/QuickWidgets;->click(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 137
    return-object v0
.end method

.method private static tempColor(F)I
    .locals 1

    .prologue
    .line 101
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    .line 102
    const v0, -0x4c000001

    .line 104
    :goto_0
    return v0

    :cond_0
    const/high16 v0, 0x42180000    # 38.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_1

    const v0, -0xa01f50

    goto :goto_0

    :cond_1
    const/high16 v0, 0x42280000    # 42.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_2

    const/16 v0, -0x37a9

    goto :goto_0

    :cond_2
    const v0, -0x9495

    goto :goto_0
.end method

.method private static tempText(F)Ljava/lang/String;
    .locals 5

    .prologue
    .line 97
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    const-string v0, "--"

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f\u00b0C"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private static typeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 54
    const-string v0, "WPanel"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    const-string v0, "panel"

    .line 60
    :goto_0
    return-object v0

    .line 57
    :cond_0
    const-string v0, "WStatus"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 58
    const-string v0, "status"

    goto :goto_0

    .line 60
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
