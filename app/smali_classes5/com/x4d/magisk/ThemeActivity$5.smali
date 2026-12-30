.class Lcom/x4d/magisk/ThemeActivity$5;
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
    .line 77
    iput-object p1, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    .line 79
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    const-string v1, "theme"

    iget-object v2, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v2}, Lcom/x4d/magisk/ThemeActivity;->access$000(Lcom/x4d/magisk/ThemeActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 80
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    const-string v1, "wallAlpha"

    iget-object v2, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v2}, Lcom/x4d/magisk/ThemeActivity;->access$300(Lcom/x4d/magisk/ThemeActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 81
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    const-string v1, "adapt"

    iget-object v2, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v2}, Lcom/x4d/magisk/ThemeActivity;->access$200(Lcom/x4d/magisk/ThemeActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 82
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    const-class v3, Lcom/x4d/magisk/MainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x10008000

    .line 83
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 82
    invoke-virtual {v0, v1}, Lcom/x4d/magisk/ThemeActivity;->startActivity(Landroid/content/Intent;)V

    .line 84
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$5;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/ThemeActivity;->finish()V

    .line 85
    return-void
.end method
