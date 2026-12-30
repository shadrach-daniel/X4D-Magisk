.class Lcom/x4d/magisk/MainActivity$47;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->buildGames()Landroid/view/View;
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
    .line 1282
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$47;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 1

    .prologue
    .line 1285
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$47;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0, p1}, Lcom/x4d/magisk/MainActivity;->access$1002(Lcom/x4d/magisk/MainActivity;Z)Z

    .line 1286
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$47;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$1100(Lcom/x4d/magisk/MainActivity;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1287
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$47;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->scanGames()V

    .line 1288
    return-void
.end method
