.class Lcom/x4d/magisk/ConnCard$3;
.super Ljava/lang/Object;
.source "ConnCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 142
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$3;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 145
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->access$200()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->requestPermission()V

    .line 146
    :cond_0
    return-void
.end method
