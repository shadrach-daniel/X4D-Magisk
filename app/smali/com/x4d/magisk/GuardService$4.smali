.class Lcom/x4d/magisk/GuardService$4;
.super Ljava/lang/Object;
.source "GuardService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GuardService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GuardService;

.field final synthetic val$applicationContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GuardService;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 135
    iput-object p1, p0, Lcom/x4d/magisk/GuardService$4;->this$0:Lcom/x4d/magisk/GuardService;

    iput-object p2, p0, Lcom/x4d/magisk/GuardService$4;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 139
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$4;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Caps;->exemptBattery(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    :goto_0
    return-void

    .line 140
    :catch_0
    move-exception v0

    goto :goto_0
.end method
