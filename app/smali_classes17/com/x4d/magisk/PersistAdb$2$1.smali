.class Lcom/x4d/magisk/PersistAdb$2$1;
.super Ljava/lang/Object;
.source "PersistAdb.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PersistAdb$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/PersistAdb$2;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/PersistAdb$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 215
    iput-object p1, p0, Lcom/x4d/magisk/PersistAdb$2$1;->this$0:Lcom/x4d/magisk/PersistAdb$2;

    iput-object p2, p0, Lcom/x4d/magisk/PersistAdb$2$1;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 218
    iget-object v0, p0, Lcom/x4d/magisk/PersistAdb$2$1;->this$0:Lcom/x4d/magisk/PersistAdb$2;

    iget-object v0, v0, Lcom/x4d/magisk/PersistAdb$2;->val$tv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/PersistAdb$2$1;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    return-void
.end method
