.class Lcom/x4d/magisk/ModuleScreen$5$1;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/ModuleScreen$5;

.field final synthetic val$fAccess:Z

.field final synthetic val$fProblem:Ljava/lang/String;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen$5;ZLjava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 232
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iput-boolean p2, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fAccess:Z

    iput-object p3, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$found:Ljava/util/List;

    iput-object p4, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fProblem:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 235
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$400(Lcom/x4d/magisk/ModuleScreen;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 238
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-boolean v1, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fAccess:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->access$502(Lcom/x4d/magisk/ModuleScreen;Z)Z

    .line 239
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$found:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ModuleScreen;->access$602(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)Ljava/util/List;

    .line 240
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$700(Lcom/x4d/magisk/ModuleScreen;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 241
    iget-boolean v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fAccess:Z

    if-nez v0, :cond_1

    .line 242
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$800(Lcom/x4d/magisk/ModuleScreen;)V

    goto :goto_0

    .line 243
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fProblem:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 244
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$700(Lcom/x4d/magisk/ModuleScreen;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v1, v1, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v2, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->val$fProblem:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/x4d/magisk/ModuleScreen;->access$900(Lcom/x4d/magisk/ModuleScreen;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 246
    :cond_2
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$5$1;->this$1:Lcom/x4d/magisk/ModuleScreen$5;

    iget-object v0, v0, Lcom/x4d/magisk/ModuleScreen$5;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$1000(Lcom/x4d/magisk/ModuleScreen;)V

    :goto_0
    return-void
.end method
