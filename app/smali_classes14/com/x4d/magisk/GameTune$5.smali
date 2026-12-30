.class Lcom/x4d/magisk/GameTune$5;
.super Lcom/x4d/magisk/GameTune$Job;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune;->launch(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$hz:I

.field final synthetic val$r:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;I)V
    .locals 1

    .prologue
    .line 223
    iput p1, p0, Lcom/x4d/magisk/GameTune$5;->val$hz:I

    iput-object p2, p0, Lcom/x4d/magisk/GameTune$5;->val$a:Landroid/app/Activity;

    iput p3, p0, Lcom/x4d/magisk/GameTune$5;->val$r:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/x4d/magisk/GameTune$Job;-><init>(Lcom/x4d/magisk/GameTune$1;)V

    return-void
.end method


# virtual methods
.method run()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 225
    iget v0, p0, Lcom/x4d/magisk/GameTune$5;->val$hz:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/GameTune$5;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/GameTune$5;->val$hz:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/Hz;->force(Landroid/content/Context;I)V

    .line 226
    :cond_0
    iget v0, p0, Lcom/x4d/magisk/GameTune$5;->val$r:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/GameTune$5;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/GameTune$5;->val$r:I

    invoke-static {v0, v1}, Lcom/x4d/magisk/GameTune;->access$800(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 227
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$5;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/GameTune;->access$300(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 228
    const-string v0, "Game settings re-applied"

    return-object v0
.end method
