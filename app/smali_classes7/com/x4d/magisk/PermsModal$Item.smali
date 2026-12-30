.class final Lcom/x4d/magisk/PermsModal$Item;
.super Ljava/lang/Object;
.source "PermsModal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/PermsModal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final ok:Z

.field final optional:Z

.field final sub:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/x4d/magisk/PermsModal$Item;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/x4d/magisk/PermsModal$Item;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/PermsModal$Item;->sub:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    iput-boolean p5, p0, Lcom/x4d/magisk/PermsModal$Item;->optional:Z

    .line 46
    return-void
.end method
