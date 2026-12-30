.class Lcom/x4d/magisk/X4dShizukuActivity$7;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->list(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dShizukuActivity;

.field final synthetic val$uid:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity;I)V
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

    .line 195
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$7;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    iput p2, p0, Lcom/x4d/magisk/X4dShizukuActivity$7;->val$uid:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 199
    :try_start_0
    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$7;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-static {p1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mservice(Lcom/x4d/magisk/X4dShizukuActivity;)Lmoe/shizuku/server/IShizukuService;

    move-result-object p1

    iget v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$7;->val$uid:I

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    const/4 p2, 0x4

    :goto_0
    const/4 v1, 0x6

    invoke-interface {p1, v0, v1, p2}, Lmoe/shizuku/server/IShizukuService;->updateFlagsForUid(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 201
    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$7;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Could not change it: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mtoast(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    return-void
.end method
