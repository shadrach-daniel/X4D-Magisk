.class Lcom/x4d/magisk/X4dShizukuActivity$9$1;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/x4d/magisk/X4dShizukuActivity$9;

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity$9;Ljava/lang/String;)V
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

    .line 257
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$9$1;->this$1:Lcom/x4d/magisk/X4dShizukuActivity$9;

    iput-object p2, p0, Lcom/x4d/magisk/X4dShizukuActivity$9$1;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$9$1;->this$1:Lcom/x4d/magisk/X4dShizukuActivity$9;

    iget-object v0, v0, Lcom/x4d/magisk/X4dShizukuActivity$9;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$9$1;->val$report:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mpresent(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    return-void
.end method
