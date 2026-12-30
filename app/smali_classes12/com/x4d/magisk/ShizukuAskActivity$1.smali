.class Lcom/x4d/magisk/ShizukuAskActivity$1;
.super Ljava/lang/Object;
.source "ShizukuAskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ShizukuAskActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->this$0:Lcom/x4d/magisk/ShizukuAskActivity;

    iput-object p2, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->val$label:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->this$0:Lcom/x4d/magisk/ShizukuAskActivity;

    iget-object v1, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->val$label:Ljava/lang/String;

    iget-object p0, p0, Lcom/x4d/magisk/ShizukuAskActivity$1;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/x4d/magisk/ShizukuAskActivity;->-$$Nest$mwaitThenAsk(Lcom/x4d/magisk/ShizukuAskActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
