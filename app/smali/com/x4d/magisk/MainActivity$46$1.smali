.class Lcom/x4d/magisk/MainActivity$46$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$46;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$46;

.field final synthetic val$upVar:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$46;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1236
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$46$1;->val$upVar:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1239
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$802(Lcom/x4d/magisk/MainActivity;Z)Z

    .line 1240
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$900(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/GlassLayout;->setBusy(Z)V

    .line 1241
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refresh()V

    .line 1242
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->val$upVar:Z

    if-nez v0, :cond_0

    .line 1243
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "Setup failed. Check that Shizuku is still running."

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 1249
    :goto_0
    return-void

    .line 1244
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/Caps;->standalone(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1245
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "Done. The watchdog now works even when Shizuku is off."

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0

    .line 1247
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$46$1;->this$1:Lcom/x4d/magisk/MainActivity$46;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$46;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "Granted what Shizuku allows. Usage access may still need turning on."

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    goto :goto_0
.end method
