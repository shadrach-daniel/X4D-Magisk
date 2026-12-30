.class Lcom/x4d/magisk/ShizukuAskActivity$5;
.super Ljava/lang/Object;
.source "ShizukuAskActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ShizukuAskActivity;->waitThenAsk(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ShizukuAskActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ShizukuAskActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/x4d/magisk/ShizukuAskActivity$5;->this$0:Lcom/x4d/magisk/ShizukuAskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/x4d/magisk/ShizukuAskActivity$5;->this$0:Lcom/x4d/magisk/ShizukuAskActivity;

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/ShizukuAskActivity;->-$$Nest$mreply(Lcom/x4d/magisk/ShizukuAskActivity;ZZ)V

    return-void
.end method
