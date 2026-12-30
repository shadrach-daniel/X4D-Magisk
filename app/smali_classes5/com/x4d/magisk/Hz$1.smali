.class Lcom/x4d/magisk/Hz$1;
.super Ljava/lang/Object;
.source "Hz.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Hz;->pick(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$iArr:[I

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;[ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 295
    iput-object p1, p0, Lcom/x4d/magisk/Hz$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/Hz$1;->val$iArr:[I

    iput-object p3, p0, Lcom/x4d/magisk/Hz$1;->val$textView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 298
    iget-object v0, p0, Lcom/x4d/magisk/Hz$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/Hz$1;->val$iArr:[I

    aget v1, v1, p2

    iget-object v2, p0, Lcom/x4d/magisk/Hz$1;->val$textView:Landroid/widget/TextView;

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Hz;->apply(Landroid/app/Activity;ILandroid/widget/TextView;)V

    .line 299
    return-void
.end method
