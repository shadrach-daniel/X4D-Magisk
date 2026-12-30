.class Lcom/x4d/magisk/MainActivity$53$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$53;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$53;

.field final synthetic val$listScan:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$53;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1469
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$53$1;->val$listScan:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1472
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$1300(Lcom/x4d/magisk/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1473
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$1300(Lcom/x4d/magisk/MainActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$53$1;->val$listScan:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1474
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v1, v1, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$1602(Lcom/x4d/magisk/MainActivity;Ljava/util/Set;)Ljava/util/Set;

    .line 1475
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$1100(Lcom/x4d/magisk/MainActivity;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1476
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$1700(Lcom/x4d/magisk/MainActivity;)Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 1477
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$53$1;->this$1:Lcom/x4d/magisk/MainActivity$53;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$53;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->updateGamesSub()V

    .line 1478
    return-void
.end method
