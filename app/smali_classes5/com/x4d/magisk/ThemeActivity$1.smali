.class Lcom/x4d/magisk/ThemeActivity$1;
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

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ThemeActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 35
    iput-object p1, p0, Lcom/x4d/magisk/ThemeActivity$1;->this$0:Lcom/x4d/magisk/ThemeActivity;

    iput p2, p0, Lcom/x4d/magisk/ThemeActivity$1;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 36
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$1;->this$0:Lcom/x4d/magisk/ThemeActivity;

    iget v1, p0, Lcom/x4d/magisk/ThemeActivity$1;->val$n:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/ThemeActivity;->access$002(Lcom/x4d/magisk/ThemeActivity;I)I

    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$1;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v0}, Lcom/x4d/magisk/ThemeActivity;->access$100(Lcom/x4d/magisk/ThemeActivity;)V

    return-void
.end method
