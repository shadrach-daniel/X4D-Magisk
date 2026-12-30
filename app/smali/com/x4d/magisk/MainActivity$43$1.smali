.class Lcom/x4d/magisk/MainActivity$43$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$43;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$43;

.field final synthetic val$strInstall:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$43;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1174
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$43$1;->this$1:Lcom/x4d/magisk/MainActivity$43;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$43$1;->val$strInstall:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1177
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$43$1;->this$1:Lcom/x4d/magisk/MainActivity$43;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$43;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$43$1;->val$strInstall:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1178
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$43$1;->this$1:Lcom/x4d/magisk/MainActivity$43;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$43;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 1179
    return-void
.end method
