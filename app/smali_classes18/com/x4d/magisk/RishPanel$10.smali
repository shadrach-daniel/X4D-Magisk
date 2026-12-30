.class Lcom/x4d/magisk/RishPanel$10;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->test(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 299
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$10;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 303
    const-string v0, "example.com"

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$900(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 304
    const-string v0, "No internet or DNS isn\'t responding."

    .line 313
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$10;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/RishPanel$10$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/RishPanel$10$1;-><init>(Lcom/x4d/magisk/RishPanel$10;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 317
    return-void

    .line 306
    :cond_0
    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "ad.doubleclick.net"

    aput-object v0, v3, v2

    const/4 v0, 0x1

    const-string v1, "pagead2.googlesyndication.com"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "googleads.g.doubleclick.net"

    aput-object v1, v3, v0

    .line 308
    array-length v4, v3

    move v1, v2

    move v0, v2

    :goto_1
    if-ge v1, v4, :cond_2

    aget-object v2, v3, v1

    invoke-static {v2}, Lcom/x4d/magisk/RishPanel;->access$900(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 309
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " test ad domains blocked.\nGambling test (bet365.com): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 310
    const-string v0, "bet365.com"

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$900(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "not blocked"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    const-string v0, "blocked"

    goto :goto_2
.end method
