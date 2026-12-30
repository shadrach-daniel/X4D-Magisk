.class Lcom/x4d/magisk/X4dShizukuActivity$1;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/X4dShizukuActivity;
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

    .line 40
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$1;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 43
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$1;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mrefresh(Lcom/x4d/magisk/X4dShizukuActivity;)V

    .line 44
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$1;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {v0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$fgetui(Lcom/x4d/magisk/X4dShizukuActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
