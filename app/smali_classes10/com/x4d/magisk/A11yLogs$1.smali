.class Lcom/x4d/magisk/A11yLogs$1;
.super Ljava/lang/Object;
.source "A11yLogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yLogs;->open(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$pkgs:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 75
    iput-object p1, p0, Lcom/x4d/magisk/A11yLogs$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/A11yLogs$1;->val$pkgs:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 77
    iget-object v1, p0, Lcom/x4d/magisk/A11yLogs$1;->val$a:Landroid/app/Activity;

    if-nez p2, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-static {v1, v0}, Lcom/x4d/magisk/A11yLogs;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 78
    return-void

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/A11yLogs$1;->val$pkgs:Ljava/util/List;

    add-int/lit8 v2, p2, -0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method
