.class Lcom/x4d/magisk/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->scroller(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;)V
    .locals 0

    .prologue
    .line 336
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$5;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 2

    .prologue
    .line 339
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$5;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$100(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/LiquidBackground;

    move-result-object v0

    int-to-float v1, p3

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/LiquidBackground;->setScroll(F)V

    .line 340
    return-void
.end method
