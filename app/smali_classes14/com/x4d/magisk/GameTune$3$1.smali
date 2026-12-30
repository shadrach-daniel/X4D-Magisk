.class Lcom/x4d/magisk/GameTune$3$1;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/GameTune$3;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/GameTune$3;)V
    .locals 0

    .prologue
    .line 170
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 173
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$3$1;->this$0:Lcom/x4d/magisk/GameTune$3;

    iget-object v0, v0, Lcom/x4d/magisk/GameTune$3;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/x4d/magisk/GameTune$3$1$1;

    invoke-direct {v1, p0, p2}, Lcom/x4d/magisk/GameTune$3$1$1;-><init>(Lcom/x4d/magisk/GameTune$3$1;I)V

    invoke-static {v0, v1}, Lcom/x4d/magisk/GameTune;->access$500(Landroid/app/Activity;Lcom/x4d/magisk/GameTune$Job;)V

    .line 186
    return-void
.end method
