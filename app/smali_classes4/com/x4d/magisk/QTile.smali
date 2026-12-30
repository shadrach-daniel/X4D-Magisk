.class public abstract Lcom/x4d/magisk/QTile;
.super Landroid/service/quicksettings/TileService;
.source "QTile.java"


# static fields
.field static final TILES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 13
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "TileMaster"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "TileManual"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "TileOvl"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "TileSaver"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "TileRam"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "TileDeep"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "TileJunk"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/QTile;->TILES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method

.method static refreshAll(Landroid/content/Context;)V
    .locals 8

    .prologue
    .line 16
    sget-object v1, Lcom/x4d/magisk/QTile;->TILES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    .line 18
    :try_start_0
    new-instance v4, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "com.x4d.magisk."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v4}, Landroid/service/quicksettings/TileService;->requestListeningState(Landroid/content/Context;Landroid/content/ComponentName;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 22
    :cond_0
    return-void

    .line 19
    :catch_0
    move-exception v3

    goto :goto_1
.end method


# virtual methods
.method abstract key()Ljava/lang/String;
.end method

.method public onClick()V
    .locals 3

    .prologue
    .line 36
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->key()Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-static {}, Lcom/x4d/magisk/QuickActions;->anyBusy()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->update()V

    .line 42
    :goto_0
    return-void

    .line 41
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/x4d/magisk/QuickActions;->runAsync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public onStartListening()V
    .locals 0

    .prologue
    .line 26
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->update()V

    .line 27
    return-void
.end method

.method public onTileAdded()V
    .locals 0

    .prologue
    .line 31
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->update()V

    .line 32
    return-void
.end method

.method update()V
    .locals 8

    .prologue
    .line 46
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v2

    .line 47
    if-nez v2, :cond_0

    .line 75
    :goto_0
    return-void

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->key()Ljava/lang/String;

    move-result-object v3

    .line 51
    invoke-static {v3}, Lcom/x4d/magisk/QuickActions;->isToggle(Ljava/lang/String;)Z

    move-result v4

    .line 52
    if-eqz v4, :cond_3

    invoke-static {p0, v3}, Lcom/x4d/magisk/QuickActions;->state(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    move v1, v0

    .line 53
    :goto_1
    invoke-static {v3}, Lcom/x4d/magisk/QuickActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 54
    if-eqz v1, :cond_4

    const/4 v0, 0x2

    :goto_2
    invoke-virtual {v2, v0}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 55
    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v3}, Lcom/x4d/magisk/QuickActions;->icon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "drawable"

    invoke-virtual {p0}, Lcom/x4d/magisk/QTile;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 56
    if-eqz v0, :cond_1

    .line 57
    invoke-static {p0, v0}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/service/quicksettings/Tile;->setIcon(Landroid/graphics/drawable/Icon;)V

    .line 59
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v0, v5, :cond_2

    .line 61
    invoke-static {v3}, Lcom/x4d/magisk/QuickActions;->busy(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 62
    const-string v0, "Working\u2026"

    .line 70
    :goto_3
    invoke-virtual {v2, v0}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 72
    :cond_2
    invoke-virtual {v2}, Landroid/service/quicksettings/Tile;->updateTile()V

    goto :goto_0

    .line 73
    :catch_0
    move-exception v0

    goto :goto_0

    .line 52
    :cond_3
    invoke-static {v3}, Lcom/x4d/magisk/QuickActions;->busy(Ljava/lang/String;)Z

    move-result v0

    move v1, v0

    goto :goto_1

    .line 54
    :cond_4
    const/4 v0, 0x1

    goto :goto_2

    .line 63
    :cond_5
    if-eqz v4, :cond_7

    .line 64
    if-eqz v1, :cond_6

    const-string v0, "On"

    goto :goto_3

    :cond_6
    const-string v0, "Off"

    goto :goto_3

    .line 65
    :cond_7
    const-string v0, "ram"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/x4d/magisk/Boost;->ramFreePct(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% free"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 68
    :cond_8
    const-string v0, "Tap to clean"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3
.end method
