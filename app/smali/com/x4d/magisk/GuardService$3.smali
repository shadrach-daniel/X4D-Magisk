.class Lcom/x4d/magisk/GuardService$3;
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
    .line 125
    iput-object p1, p0, Lcom/x4d/magisk/GuardService$3;->this$0:Lcom/x4d/magisk/GuardService;

    iput-object p2, p0, Lcom/x4d/magisk/GuardService$3;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 128
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$3;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/LocalShell;->grantDump(Landroid/content/Context;)V

    .line 129
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$3;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Saver;->apply(Landroid/content/Context;)Z

    .line 130
    iget-object v0, p0, Lcom/x4d/magisk/GuardService$3;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Perf;->probe(Landroid/content/Context;)V

    .line 131
    return-void
.end method
