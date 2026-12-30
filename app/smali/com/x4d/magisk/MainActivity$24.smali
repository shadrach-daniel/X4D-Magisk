.class Lcom/x4d/magisk/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->doDeepClean()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$applicationContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 786
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$24;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$24;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 789
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$24;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->deepClean(Landroid/content/Context;)Lcom/x4d/magisk/Cleaner$Deep;

    move-result-object v0

    .line 790
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deep clean done \u00b7 RAM +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->ram:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 storage +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->disk:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 791
    iget-boolean v2, v0, Lcom/x4d/magisk/Cleaner$Deep;->shell:Z

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/x4d/magisk/Cleaner$Deep;->stopped:I

    if-lez v2, :cond_0

    .line 792
    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/x4d/magisk/Cleaner$Deep;->stopped:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " apps force-stopped"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 794
    :cond_0
    iget-boolean v2, v0, Lcom/x4d/magisk/Cleaner$Deep;->junk:Z

    if-nez v2, :cond_2

    .line 795
    const-string v2, ". Allow All files access to also clean junk files."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 799
    :cond_1
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Deep clean \u00b7 RAM +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->ram:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 storage +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/x4d/magisk/Cleaner$Deep;->disk:J

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$24;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->finishClean(Ljava/lang/String;)V

    .line 801
    return-void

    .line 796
    :cond_2
    iget-boolean v2, v0, Lcom/x4d/magisk/Cleaner$Deep;->shell:Z

    if-nez v2, :cond_1

    .line 797
    const-string v2, ". Other apps\' caches need Shizuku or root at that moment."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method
