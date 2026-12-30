.class Lcom/x4d/magisk/Adb$1;
.super Ljava/lang/Thread;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Adb;->run(I[Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$i:I

.field final synthetic val$processStart:Ljava/lang/Process;


# direct methods
.method constructor <init>(ILjava/lang/Process;)V
    .locals 0

    .prologue
    .line 46
    iput p1, p0, Lcom/x4d/magisk/Adb$1;->val$i:I

    iput-object p2, p0, Lcom/x4d/magisk/Adb$1;->val$processStart:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 50
    :try_start_0
    iget v0, p0, Lcom/x4d/magisk/Adb$1;->val$i:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/Adb$1;->sleep(J)V

    .line 51
    iget-object v0, p0, Lcom/x4d/magisk/Adb$1;->val$processStart:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    :goto_0
    return-void

    .line 52
    :catch_0
    move-exception v0

    goto :goto_0
.end method
