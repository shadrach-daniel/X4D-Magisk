.class Lcom/x4d/magisk/GameTune$4;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune;->pickRefresh(Lcom/x4d/magisk/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$rates:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/x4d/magisk/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 197
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$4;->val$rates:Ljava/util/List;

    iput-object p2, p0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 200
    if-nez p2, :cond_0

    const/4 v0, 0x0

    .line 201
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    const-string v2, "refresh"

    invoke-static {v1, v2, v0}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 202
    iget-object v1, p0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v1}, Lcom/x4d/magisk/MainActivity;->refreshConfig()V

    .line 203
    iget-object v1, p0, Lcom/x4d/magisk/GameTune$4;->val$a:Lcom/x4d/magisk/MainActivity;

    new-instance v2, Lcom/x4d/magisk/GameTune$4$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/GameTune$4$1;-><init>(Lcom/x4d/magisk/GameTune$4;I)V

    invoke-static {v1, v2}, Lcom/x4d/magisk/GameTune;->access$500(Landroid/app/Activity;Lcom/x4d/magisk/GameTune$Job;)V

    .line 213
    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$4;->val$rates:Ljava/util/List;

    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method
