.class Lcom/x4d/magisk/A11yGuard$1;
.super Landroid/database/ContentObserver;
.source "A11yGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yGuard;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 53
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    .prologue
    .line 56
    invoke-static {}, Lcom/x4d/magisk/A11yGuard;->check()V

    .line 57
    return-void
.end method
