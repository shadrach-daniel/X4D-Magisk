.class Lcom/x4d/magisk/MainActivity$34;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickSaverLvl()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$iArr:[I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 998
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$34;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$34;->val$iArr:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 3

    .prologue
    .line 1001
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$34;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "saverLvl"

    iget-object v2, p0, Lcom/x4d/magisk/MainActivity$34;->val$iArr:[I

    aget v2, v2, p1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1002
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$34;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 1003
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$34;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$34;->val$iArr:[I

    aget v0, v0, p1

    if-nez v0, :cond_0

    const-string v0, "Back to the system\'s own level."

    :goto_0
    invoke-virtual {v1, v0}, Lcom/x4d/magisk/MainActivity;->saverApply(Ljava/lang/String;)V

    .line 1004
    return-void

    .line 1003
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Battery saver will start at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/x4d/magisk/MainActivity$34;->val$iArr:[I

    aget v2, v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "%."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
