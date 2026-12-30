.class Lcom/x4d/magisk/ModuleScreen$10;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Lcom/x4d/magisk/ModuleScreen$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->onSwitch(Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;

.field final synthetic val$on:Z

.field final synthetic val$s:Lcom/x4d/magisk/ModuleScreen$Script;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;ZLcom/x4d/magisk/ModuleScreen$Script;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 431
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$10;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-boolean p2, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$on:Z

    iput-object p3, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 434
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$on:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$Script;->path:Ljava/lang/String;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$10;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptRunner;->stop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
