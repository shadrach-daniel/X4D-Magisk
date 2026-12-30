.class Lcom/x4d/magisk/GameTune$2;
.super Ljava/lang/Object;
.source "GameTune.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/GameTune;->downscaleRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$v:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 132
    iput-object p1, p0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/GameTune$2;->val$v:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    .line 135
    iget-object v0, p0, Lcom/x4d/magisk/GameTune$2;->val$a:Landroid/app/Activity;

    const-string v1, "Downscale Factor"

    invoke-static {}, Lcom/x4d/magisk/GameTune;->access$000()[Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/x4d/magisk/GameTune$2$1;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/GameTune$2$1;-><init>(Lcom/x4d/magisk/GameTune$2;)V

    invoke-static {v0, v1, v2, v3}, Lcom/x4d/magisk/GameTune;->access$600(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 160
    return-void
.end method
