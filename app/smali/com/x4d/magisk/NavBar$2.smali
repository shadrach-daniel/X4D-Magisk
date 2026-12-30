.class Lcom/x4d/magisk/NavBar$2;
.super Ljava/lang/Object;
.source "NavBar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/NavBar;->select(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/NavBar;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/NavBar;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 90
    iput-object p1, p0, Lcom/x4d/magisk/NavBar$2;->this$0:Lcom/x4d/magisk/NavBar;

    iput p2, p0, Lcom/x4d/magisk/NavBar$2;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .prologue
    .line 93
    iget-object v0, p0, Lcom/x4d/magisk/NavBar$2;->this$0:Lcom/x4d/magisk/NavBar;

    invoke-static {v0}, Lcom/x4d/magisk/NavBar;->access$100(Lcom/x4d/magisk/NavBar;)[F

    move-result-object v1

    iget v2, p0, Lcom/x4d/magisk/NavBar$2;->val$i:I

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    aput v0, v1, v2

    .line 94
    iget-object v0, p0, Lcom/x4d/magisk/NavBar$2;->this$0:Lcom/x4d/magisk/NavBar;

    invoke-virtual {v0}, Lcom/x4d/magisk/NavBar;->invalidate()V

    .line 95
    return-void
.end method
