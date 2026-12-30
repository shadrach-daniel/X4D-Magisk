.class Lcom/x4d/magisk/X4dShizukuActivity$5;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 76
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$5;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$5;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mshowLog(Lcom/x4d/magisk/X4dShizukuActivity;)V

    return-void
.end method
