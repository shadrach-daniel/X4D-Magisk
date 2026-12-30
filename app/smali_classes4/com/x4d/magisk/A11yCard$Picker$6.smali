.class Lcom/x4d/magisk/A11yCard$Picker$6;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker;->openAdd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/A11yCard$Picker;

.field final synthetic val$add:Landroid/app/AlertDialog;

.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$res:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker;Ljava/util/List;Landroid/app/AlertDialog;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 672
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iput-object p2, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->val$all:Ljava/util/List;

    iput-object p3, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->val$add:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->val$res:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 674
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 675
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 676
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 677
    iget-object v3, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 680
    new-instance v3, Lcom/x4d/magisk/A11yCard$Item;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/x4d/magisk/A11yCard$Item;-><init>(Lcom/x4d/magisk/A11yCard$1;)V

    .line 681
    iget-object v4, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v4, v3, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    .line 682
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    .line 683
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->val$all:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 685
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->val$all:Ljava/util/List;

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$6$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$6$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker$6;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 690
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker$6;->this$1:Lcom/x4d/magisk/A11yCard$Picker;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$6$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$6$2;-><init>(Lcom/x4d/magisk/A11yCard$Picker$6;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 695
    return-void
.end method
