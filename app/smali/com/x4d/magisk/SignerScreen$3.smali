.class Lcom/x4d/magisk/SignerScreen$3;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;)V
    .locals 0

    .prologue
    .line 143
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$3;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$3;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$200(Lcom/x4d/magisk/SignerScreen;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$3;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-static {v0}, Lcom/x4d/magisk/SignerScreen;->access$200(Lcom/x4d/magisk/SignerScreen;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 149
    :cond_0
    return-void
.end method
