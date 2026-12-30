.class public abstract Lcom/x4d/magisk/QWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "QWidget.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisabled(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 29
    invoke-static {p1}, Lcom/x4d/magisk/QuickWidgets;->disarmIfNone(Landroid/content/Context;)V

    .line 30
    return-void
.end method

.method public onEnabled(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 24
    invoke-static {p1}, Lcom/x4d/magisk/QuickWidgets;->arm(Landroid/content/Context;)V

    .line 25
    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 4

    .prologue
    .line 13
    invoke-static {p1}, Lcom/x4d/magisk/QuickWidgets;->arm(Landroid/content/Context;)V

    .line 14
    array-length v1, p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    aget v2, p3, v0

    .line 16
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/QWidget;->type()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/x4d/magisk/QuickWidgets;->build(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 20
    :cond_0
    return-void

    .line 17
    :catch_0
    move-exception v2

    goto :goto_1
.end method

.method abstract type()Ljava/lang/String;
.end method
