.class Lcom/x4d/magisk/ModuleScreen$7;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->showAccessPrompt()V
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

    .line 299
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$7;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const-string p1, "package:"

    .line 303
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$7;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {v0}, Lcom/x4d/magisk/ModuleScreen;->access$1300(Lcom/x4d/magisk/ModuleScreen;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$7;->this$0:Lcom/x4d/magisk/ModuleScreen;

    .line 304
    invoke-static {p1}, Lcom/x4d/magisk/ModuleScreen;->access$1300(Lcom/x4d/magisk/ModuleScreen;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 303
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 307
    :catchall_0
    :try_start_1
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$7;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {p1}, Lcom/x4d/magisk/ModuleScreen;->access$1300(Lcom/x4d/magisk/ModuleScreen;)Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 309
    :catchall_1
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$7;->this$0:Lcom/x4d/magisk/ModuleScreen;

    const-string v0, "Open Settings > Apps > X4D > Permissions and allow All files access."

    invoke-static {p1, v0}, Lcom/x4d/magisk/ModuleScreen;->access$1400(Lcom/x4d/magisk/ModuleScreen;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
