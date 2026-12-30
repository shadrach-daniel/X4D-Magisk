.class Lcom/x4d/magisk/MainActivity$30;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->doJunkDelete(Lcom/x4d/magisk/Cleaner$Scan;[Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$applicationContext:Landroid/content/Context;

.field final synthetic val$scan:Lcom/x4d/magisk/Cleaner$Scan;

.field final synthetic val$zArr:[Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Cleaner$Scan;[ZLandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 915
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$30;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$30;->val$scan:Lcom/x4d/magisk/Cleaner$Scan;

    iput-object p3, p0, Lcom/x4d/magisk/MainActivity$30;->val$zArr:[Z

    iput-object p4, p0, Lcom/x4d/magisk/MainActivity$30;->val$applicationContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 918
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$30;->val$scan:Lcom/x4d/magisk/Cleaner$Scan;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$30;->val$zArr:[Z

    invoke-static {v0, v1}, Lcom/x4d/magisk/Cleaner;->deleteJunk(Lcom/x4d/magisk/Cleaner$Scan;[Z)J

    move-result-wide v4

    .line 919
    const-wide/16 v0, 0x0

    .line 920
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    .line 921
    :goto_0
    if-eqz v2, :cond_0

    .line 922
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$30;->val$applicationContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Cleaner;->cleanCaches(Landroid/content/Context;)J

    move-result-wide v0

    .line 924
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Junk clean \u00b7 freed "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-long v6, v4, v0

    invoke-static {v6, v7}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/x4d/magisk/Boost;->log(Ljava/lang/String;)V

    .line 925
    iget-object v3, p0, Lcom/x4d/magisk/MainActivity$30;->this$0:Lcom/x4d/magisk/MainActivity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Junk cleaned \u00b7 freed "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v4, v5}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " + "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of app caches"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/x4d/magisk/MainActivity;->finishClean(Ljava/lang/String;)V

    .line 926
    return-void

    .line 920
    :cond_1
    const/4 v2, 0x0

    goto :goto_0

    .line 925
    :cond_2
    const-string v0, ". App caches need Shizuku or root at that moment."

    goto :goto_1
.end method
