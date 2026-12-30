.class Lcom/x4d/magisk/SignerScreen$1;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;)V
    .locals 0

    .prologue
    .line 62
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$1;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 65
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$1;->this$0:Lcom/x4d/magisk/SignerScreen;

    invoke-virtual {v0}, Lcom/x4d/magisk/SignerScreen;->close()V

    .line 66
    return-void
.end method
