.class Lcom/x4d/magisk/ModuleScreen$11$1;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Lcom/x4d/magisk/ModuleScreen$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen$11;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/ModuleScreen$11;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$11$1;->this$1:Lcom/x4d/magisk/ModuleScreen$11;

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

    .line 466
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$11$1;->this$1:Lcom/x4d/magisk/ModuleScreen$11;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$11;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$11$1;->this$1:Lcom/x4d/magisk/ModuleScreen$11;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$11;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->access$1700(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$11$1;->this$1:Lcom/x4d/magisk/ModuleScreen$11;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$11;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$Script;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " deleted."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
