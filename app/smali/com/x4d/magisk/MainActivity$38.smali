.class Lcom/x4d/magisk/MainActivity$38;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickOvlTarget()V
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
    .line 1074
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$38;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 3

    .prologue
    .line 1077
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$38;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "ovlTarget"

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1078
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$38;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 1079
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$38;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "ovlPkgs"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 1080
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$38;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->pickOvlApps()V

    .line 1082
    :cond_0
    return-void
.end method
