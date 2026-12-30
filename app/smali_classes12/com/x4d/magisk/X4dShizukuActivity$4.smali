.class Lcom/x4d/magisk/X4dShizukuActivity$4;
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

    .line 70
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$4;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 73
    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$4;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$4;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    const-class v1, Lcom/x4d/magisk/AdbActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
