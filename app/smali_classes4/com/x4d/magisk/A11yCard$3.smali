.class Lcom/x4d/magisk/A11yCard$3;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->build()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 186
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$3;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$3;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/A11yLogs;->open(Landroid/app/Activity;)V

    .line 189
    return-void
.end method
