.class Lcom/x4d/magisk/Adb$3;
.super Ljava/lang/Thread;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Adb;->ready()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 245
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 248
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    .line 249
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/x4d/magisk/Adb;->access$002(Z)Z

    .line 250
    return-void
.end method
