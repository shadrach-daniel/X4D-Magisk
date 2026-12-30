.class Lcom/x4d/magisk/AdbActivity$4;
.super Ljava/lang/Object;
.source "AdbActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/AdbActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/AdbActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/AdbActivity;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lcom/x4d/magisk/AdbActivity$4;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity$4;->this$0:Lcom/x4d/magisk/AdbActivity;

    invoke-static {v0}, Lcom/x4d/magisk/AdbActivity;->access$100(Lcom/x4d/magisk/AdbActivity;)V

    return-void
.end method
