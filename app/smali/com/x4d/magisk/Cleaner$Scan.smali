.class public final Lcom/x4d/magisk/Cleaner$Scan;
.super Ljava/lang/Object;
.source "Cleaner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/Cleaner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Scan"
.end annotation


# instance fields
.field public apkB:J

.field public final apks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public emptyDirs:I

.field public thumbB:J

.field public final thumbs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public final tmp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public tmpB:J

.field public final trash:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public trashB:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->tmp:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->thumbs:Ljava/util/List;

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->trash:Ljava/util/List;

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->apks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bytes(I)J
    .locals 2

    .prologue
    .line 47
    packed-switch p1, :pswitch_data_0

    .line 56
    :pswitch_0
    const-wide/16 v0, 0x0

    .line 58
    :goto_0
    return-wide v0

    .line 49
    :pswitch_1
    iget-wide v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->tmpB:J

    goto :goto_0

    .line 51
    :pswitch_2
    iget-wide v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->thumbB:J

    goto :goto_0

    .line 53
    :pswitch_3
    iget-wide v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->trashB:J

    goto :goto_0

    .line 58
    :pswitch_4
    iget-wide v0, p0, Lcom/x4d/magisk/Cleaner$Scan;->apkB:J

    goto :goto_0

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public describe(I)Ljava/lang/String;
    .locals 2

    .prologue
    .line 63
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/x4d/magisk/Cleaner$Scan;->emptyDirs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " found"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/x4d/magisk/Cleaner$Scan;->bytes(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->fmt(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
