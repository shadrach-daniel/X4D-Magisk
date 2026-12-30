.class Lcom/x4d/magisk/X4dShizukuActivity$6;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dShizukuActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$6;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 86
    :try_start_0
    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$6;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x1c86

    invoke-virtual {p1, v0, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 88
    :catchall_0
    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$6;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    const-string p1, "No folder picker on this phone."

    invoke-static {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mtoast(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    return-void
.end method
