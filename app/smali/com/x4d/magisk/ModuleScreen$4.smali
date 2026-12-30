.class Lcom/x4d/magisk/ModuleScreen$4;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$4;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$4;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$100(Lcom/x4d/magisk/ModuleScreen;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$4;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$100(Lcom/x4d/magisk/ModuleScreen;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
