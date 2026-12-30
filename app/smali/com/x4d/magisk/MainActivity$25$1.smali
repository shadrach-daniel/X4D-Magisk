.class Lcom/x4d/magisk/MainActivity$25$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$25;

.field final synthetic val$zGrantStorage:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$25;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 819
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$25$1;->this$1:Lcom/x4d/magisk/MainActivity$25;

    iput-boolean p2, p0, Lcom/x4d/magisk/MainActivity$25$1;->val$zGrantStorage:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 822
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$25$1;->this$1:Lcom/x4d/magisk/MainActivity$25;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$25;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$502(Lcom/x4d/magisk/MainActivity;Z)Z

    .line 823
    iget-boolean v0, p0, Lcom/x4d/magisk/MainActivity$25$1;->val$zGrantStorage:Z

    if-nez v0, :cond_0

    .line 824
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$25$1;->this$1:Lcom/x4d/magisk/MainActivity$25;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$25;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->askAllFiles()V

    .line 828
    :goto_0
    return-void

    .line 826
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$25$1;->this$1:Lcom/x4d/magisk/MainActivity$25;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$25;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->runJunkClean()V

    goto :goto_0
.end method
