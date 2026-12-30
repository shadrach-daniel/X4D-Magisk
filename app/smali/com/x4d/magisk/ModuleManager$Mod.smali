.class public final Lcom/x4d/magisk/ModuleManager$Mod;
.super Ljava/lang/Object;
.source "ModuleManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/ModuleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Mod"
.end annotation


# instance fields
.field public author:Ljava/lang/String;

.field public desc:Ljava/lang/String;

.field public disabled:Z

.field public id:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public removing:Z

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
