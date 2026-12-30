.class Lcom/x4d/magisk/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->finishClean(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 743
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$21;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$21;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 746
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$21;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/MainActivity;->access$502(Lcom/x4d/magisk/MainActivity;Z)Z

    .line 747
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$21;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$21;->val$str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->say(Ljava/lang/String;)V

    .line 748
    return-void
.end method
