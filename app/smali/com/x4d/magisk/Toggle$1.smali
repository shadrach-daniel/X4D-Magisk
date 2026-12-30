.class Lcom/x4d/magisk/Toggle$1;
.super Ljava/lang/Object;
.source "Toggle.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Toggle;)V
    .locals 0

    .prologue
    .line 72
    iput-object p1, p0, Lcom/x4d/magisk/Toggle$1;->this$0:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .prologue
    .line 75
    iget-object v1, p0, Lcom/x4d/magisk/Toggle$1;->this$0:Lcom/x4d/magisk/Toggle;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v1, v0}, Lcom/x4d/magisk/Toggle;->access$002(Lcom/x4d/magisk/Toggle;F)F

    .line 76
    iget-object v0, p0, Lcom/x4d/magisk/Toggle$1;->this$0:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->invalidate()V

    .line 77
    return-void
.end method
