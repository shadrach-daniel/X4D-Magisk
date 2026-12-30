.class Lcom/x4d/magisk/ConnCard$6;
.super Ljava/lang/Thread;
.source "ConnCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->findExistingLink()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 203
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$6;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 207
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->access$700()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$6;->this$0:Lcom/x4d/magisk/ConnCard;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->access$802(Lcom/x4d/magisk/ConnCard;Z)Z

    .line 211
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$6;->this$0:Lcom/x4d/magisk/ConnCard;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/ConnCard;->access$900(Lcom/x4d/magisk/ConnCard;Ljava/lang/String;)V

    .line 212
    return-void

    .line 208
    :catch_0
    move-exception v0

    goto :goto_0
.end method
