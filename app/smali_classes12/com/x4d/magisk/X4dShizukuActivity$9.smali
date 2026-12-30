.class Lcom/x4d/magisk/X4dShizukuActivity$9;
.super Ljava/lang/Thread;
.source "X4dShizukuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->showLog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dShizukuActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$9;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$9;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mreport(Lcom/x4d/magisk/X4dShizukuActivity;)Ljava/lang/String;

    move-result-object v0

    .line 257
    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity$9;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$fgetui(Lcom/x4d/magisk/X4dShizukuActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/X4dShizukuActivity$9$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/X4dShizukuActivity$9$1;-><init>(Lcom/x4d/magisk/X4dShizukuActivity$9;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
