.class Lcom/x4d/magisk/MainActivity$51;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->bindRow(ILandroid/view/View;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$rowHolder:Lcom/x4d/magisk/MainActivity$RowHolder;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/MainActivity$RowHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1388
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$51;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$51;->val$rowHolder:Lcom/x4d/magisk/MainActivity$RowHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 1391
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$51;->val$rowHolder:Lcom/x4d/magisk/MainActivity$RowHolder;

    iget-object v0, v0, Lcom/x4d/magisk/MainActivity$RowHolder;->tg:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->flip()V

    .line 1392
    return-void
.end method
