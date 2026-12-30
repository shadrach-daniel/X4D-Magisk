.class Lcom/x4d/magisk/X4dShizukuActivity$8$1;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/X4dShizukuActivity$8;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity$8;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 231
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->this$1:Lcom/x4d/magisk/X4dShizukuActivity$8;

    iput-object p2, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->this$1:Lcom/x4d/magisk/X4dShizukuActivity$8;

    iget-object v0, v0, Lcom/x4d/magisk/X4dShizukuActivity$8;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$fputbusy(Lcom/x4d/magisk/X4dShizukuActivity;Z)V

    .line 235
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->val$message:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->this$1:Lcom/x4d/magisk/X4dShizukuActivity$8;

    iget-object v0, v0, Lcom/x4d/magisk/X4dShizukuActivity$8;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$8$1;->val$message:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mtoast(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
