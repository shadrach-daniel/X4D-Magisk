.class Lcom/x4d/magisk/MainActivity$33$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$33;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$33;

.field final synthetic val$zApply:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$33;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 969
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$33$1;->this$1:Lcom/x4d/magisk/MainActivity$33;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$33$1;->val$zApply:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 972
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$33$1;->this$1:Lcom/x4d/magisk/MainActivity$33;

    iget-object v1, v0, Lcom/x4d/magisk/MainActivity$33;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity$33$1;->val$zApply:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$33$1;->this$1:Lcom/x4d/magisk/MainActivity$33;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$33;->val$str:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v0}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 973
    return-void

    .line 972
    :cond_0
    const-string v0, "Couldn\'t change it. Run Review permissions first."

    goto :goto_0
.end method
