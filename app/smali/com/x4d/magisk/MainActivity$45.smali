.class Lcom/x4d/magisk/MainActivity$45;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickOvlPos()V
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
    .line 1196
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$45;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    .prologue
    .line 1199
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$45;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "ovlPos"

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1200
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$45;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 1201
    return-void
.end method
