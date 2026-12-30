.class Lcom/x4d/magisk/DevAuto$1$1;
.super Ljava/lang/Object;
.source "DevAuto.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevAuto$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/DevAuto$1;

.field final synthetic val$e:Ljava/lang/String;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/DevAuto$1;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 37
    iput-object p1, p0, Lcom/x4d/magisk/DevAuto$1$1;->this$0:Lcom/x4d/magisk/DevAuto$1;

    iput-boolean p2, p0, Lcom/x4d/magisk/DevAuto$1$1;->val$ok:Z

    iput-object p3, p0, Lcom/x4d/magisk/DevAuto$1$1;->val$e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 38
    iget-object v0, p0, Lcom/x4d/magisk/DevAuto$1$1;->this$0:Lcom/x4d/magisk/DevAuto$1;

    iget-object v0, v0, Lcom/x4d/magisk/DevAuto$1;->val$cb:Lcom/x4d/magisk/DevAuto$Done;

    iget-boolean v1, p0, Lcom/x4d/magisk/DevAuto$1$1;->val$ok:Z

    iget-object v2, p0, Lcom/x4d/magisk/DevAuto$1$1;->val$e:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/x4d/magisk/DevAuto$Done;->done(ZLjava/lang/String;)V

    return-void
.end method
