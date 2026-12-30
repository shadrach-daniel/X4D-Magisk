.class Lcom/x4d/magisk/MainActivity$67;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickFps()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;)V
    .locals 0

    .prologue
    .line 1649
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$67;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 3

    .prologue
    .line 1652
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$67;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "fps"

    invoke-static {}, Lcom/x4d/magisk/MainActivity;->access$2000()[I

    move-result-object v2

    aget v2, v2, p1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1653
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$67;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshConfig()V

    .line 1654
    return-void
.end method
