.class Lcom/x4d/magisk/MainActivity$91;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickTheme()V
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
    .line 1915
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$91;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 3

    .prologue
    .line 1918
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$91;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "theme"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 1919
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$91;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "theme"

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1920
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$91;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->recreate()V

    .line 1922
    :cond_0
    return-void
.end method
