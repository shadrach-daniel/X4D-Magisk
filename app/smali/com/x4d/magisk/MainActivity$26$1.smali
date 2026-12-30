.class Lcom/x4d/magisk/MainActivity$26$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity$26;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/MainActivity$26;

.field final synthetic val$scanScanJunk:Lcom/x4d/magisk/Cleaner$Scan;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity$26;Lcom/x4d/magisk/Cleaner$Scan;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 843
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$26$1;->this$1:Lcom/x4d/magisk/MainActivity$26;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$26$1;->val$scanScanJunk:Lcom/x4d/magisk/Cleaner$Scan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 846
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$26$1;->this$1:Lcom/x4d/magisk/MainActivity$26;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$26;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$502(Lcom/x4d/magisk/MainActivity;Z)Z

    .line 847
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$26$1;->this$1:Lcom/x4d/magisk/MainActivity$26;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$26;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$26$1;->val$scanScanJunk:Lcom/x4d/magisk/Cleaner$Scan;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->junkDialog(Lcom/x4d/magisk/Cleaner$Scan;)V

    .line 848
    return-void
.end method
