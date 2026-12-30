.class abstract Lcom/x4d/magisk/GameTune$Job;
.super Ljava/lang/Object;
.source "GameTune.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/GameTune;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Job"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/x4d/magisk/GameTune$1;)V
    .locals 0

    .prologue
    .line 74
    invoke-direct {p0}, Lcom/x4d/magisk/GameTune$Job;-><init>()V

    return-void
.end method


# virtual methods
.method abstract run()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
