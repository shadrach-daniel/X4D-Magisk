.class Lcom/x4d/magisk/ThemeActivity$3;
.super Ljava/lang/Object;
.source "ThemeActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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
    .line 57
    iput-object p1, p0, Lcom/x4d/magisk/ThemeActivity$3;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .prologue
    .line 58
    iget-object v1, p0, Lcom/x4d/magisk/ThemeActivity$3;->this$0:Lcom/x4d/magisk/ThemeActivity;

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v1, v0}, Lcom/x4d/magisk/ThemeActivity;->access$202(Lcom/x4d/magisk/ThemeActivity;I)I

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
