.class Lcom/x4d/magisk/WirelessRow$1;
.super Ljava/lang/Object;
.source "WirelessRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/WirelessRow;->add(Landroid/app/Activity;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$toggle:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Toggle;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 34
    iput-object p1, p0, Lcom/x4d/magisk/WirelessRow$1;->val$toggle:Lcom/x4d/magisk/Toggle;

    iput-object p2, p0, Lcom/x4d/magisk/WirelessRow$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 35
    iget-object v0, p0, Lcom/x4d/magisk/WirelessRow$1;->val$toggle:Lcom/x4d/magisk/Toggle;

    iget-object v1, p0, Lcom/x4d/magisk/WirelessRow$1;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/x4d/magisk/WirelessRow;->access$000(Landroid/app/Activity;)Z

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    return-void
.end method
