.class Lcom/x4d/magisk/ThemeActivity$2;
.super Ljava/lang/Object;
.source "ThemeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ThemeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ThemeActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ThemeActivity;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/x4d/magisk/ThemeActivity$2;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 49
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$2;->this$0:Lcom/x4d/magisk/ThemeActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.OPENABLE"

    .line 50
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x5

    .line 49
    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/ThemeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 51
    return-void
.end method
