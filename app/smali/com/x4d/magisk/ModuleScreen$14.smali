.class Lcom/x4d/magisk/ModuleScreen$14;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Lcom/x4d/magisk/ModuleScreen$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->onPicked(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$uris:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 556
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$14;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$14;->val$uris:Ljava/util/List;

    iput-object p3, p0, Lcom/x4d/magisk/ModuleScreen$14;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 559
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 560
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 561
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 565
    :cond_0
    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$14;->val$uris:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Uri;

    .line 566
    iget-object v5, p0, Lcom/x4d/magisk/ModuleScreen$14;->val$app:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/x4d/magisk/ModuleScreen;->access$2100(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/x4d/magisk/ModuleScreen;->access$2200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 567
    invoke-static {v5}, Lcom/x4d/magisk/ModuleScreen;->access$2300(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 571
    :cond_1
    iget-object v6, p0, Lcom/x4d/magisk/ModuleScreen$14;->val$app:Landroid/content/Context;

    invoke-static {v6, v4}, Lcom/x4d/magisk/ModuleScreen;->access$2400(Landroid/content/Context;Landroid/net/Uri;)[B

    move-result-object v4

    .line 572
    new-instance v6, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v6, v4, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v4, "\r\n"

    const-string v8, "\n"

    invoke-virtual {v6, v4, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "\r"

    invoke-virtual {v4, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 573
    new-instance v6, Ljava/io/FileOutputStream;

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v6, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 574
    invoke-virtual {v4, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 575
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    .line 579
    const-string v0, "Only .sh scripts can be added."

    return-object v0

    .line 581
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Added "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    if-ne v2, v1, :cond_4

    const-string v1, " script."

    goto :goto_1

    :cond_4
    const-string v1, " scripts."

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-lez v3, :cond_5

    .line 582
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " Skipped "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " that weren\'t .sh."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    const-string v1, ""

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
