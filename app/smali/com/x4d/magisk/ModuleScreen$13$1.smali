.class Lcom/x4d/magisk/ModuleScreen$13$1;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/ModuleScreen$13;

.field final synthetic val$fMsg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen$13;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 516
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->this$1:Lcom/x4d/magisk/ModuleScreen$13;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->val$fMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->this$1:Lcom/x4d/magisk/ModuleScreen$13;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->access$1902(Lcom/x4d/magisk/ModuleScreen;Z)Z

    .line 520
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->this$1:Lcom/x4d/magisk/ModuleScreen$13;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$400(Lcom/x4d/magisk/ModuleScreen;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->this$1:Lcom/x4d/magisk/ModuleScreen$13;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->val$fMsg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->access$1400(Lcom/x4d/magisk/ModuleScreen;Ljava/lang/String;)V

    .line 522
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$13$1;->this$1:Lcom/x4d/magisk/ModuleScreen$13;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$13;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$2000(Lcom/x4d/magisk/ModuleScreen;)V

    :cond_0
    return-void
.end method
