.class Lcom/x4d/magisk/ModuleScreen$12$1;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Lcom/x4d/magisk/ModuleScreen$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen$12;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/ModuleScreen$12;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 485
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$12$1;->this$1:Lcom/x4d/magisk/ModuleScreen$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$12$1;->this$1:Lcom/x4d/magisk/ModuleScreen$12;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$12;->val$all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/x4d/magisk/ModuleScreen$Script;

    .line 490
    iget-object v3, p0, Lcom/x4d/magisk/ModuleScreen$12$1;->this$1:Lcom/x4d/magisk/ModuleScreen$12;

    iget-object v3, v3, Lcom/x4d/magisk/ModuleScreen$12;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v3, v2}, Lcom/x4d/magisk/ModuleScreen;->access$1700(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 493
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " deleted."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
