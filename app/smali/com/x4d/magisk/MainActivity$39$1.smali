.class Lcom/x4d/magisk/MainActivity$39$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$39;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$39;

.field final synthetic val$listScan:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$39;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1092
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$39$1;->this$1:Lcom/x4d/magisk/MainActivity$39;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$39$1;->val$listScan:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1095
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$39$1;->this$1:Lcom/x4d/magisk/MainActivity$39;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$39;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$39$1;->val$listScan:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->showAppDialog(Ljava/util/List;)V

    .line 1096
    return-void
.end method
