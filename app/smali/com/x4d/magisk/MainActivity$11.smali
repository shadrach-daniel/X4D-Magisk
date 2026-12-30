.class Lcom/x4d/magisk/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->buildHome()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$fDp:F

.field final synthetic val$linearGradient:Landroid/graphics/LinearGradient;

.field final synthetic val$matrix:Landroid/graphics/Matrix;

.field final synthetic val$textViewMedium:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Landroid/graphics/Matrix;FLandroid/graphics/LinearGradient;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 504
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$11;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$11;->val$matrix:Landroid/graphics/Matrix;

    iput p3, p0, Lcom/x4d/magisk/MainActivity$11;->val$fDp:F

    iput-object p4, p0, Lcom/x4d/magisk/MainActivity$11;->val$linearGradient:Landroid/graphics/LinearGradient;

    iput-object p5, p0, Lcom/x4d/magisk/MainActivity$11;->val$textViewMedium:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .prologue
    .line 507
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$11;->val$matrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget v2, p0, Lcom/x4d/magisk/MainActivity$11;->val$fDp:F

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 508
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$11;->val$linearGradient:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$11;->val$matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 509
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$11;->val$textViewMedium:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->invalidate()V

    .line 510
    return-void
.end method
