.class Lcom/x4d/magisk/ScriptGuard$2;
.super Ljava/lang/Object;
.source "ScriptGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ScriptGuard;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ScriptGuard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ScriptGuard;)V
    .locals 0

    .prologue
    .line 96
    iput-object p1, p0, Lcom/x4d/magisk/ScriptGuard$2;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/x4d/magisk/ScriptGuard$2;->this$0:Lcom/x4d/magisk/ScriptGuard;

    invoke-static {v0}, Lcom/x4d/magisk/ScriptKeeper;->relaxPhantomKiller(Landroid/content/Context;)V

    .line 100
    return-void
.end method
