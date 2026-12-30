.class Lcom/x4d/magisk/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->sheet(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILcom/x4d/magisk/MainActivity$Pick;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$i3:I

.field final synthetic val$pick:Lcom/x4d/magisk/MainActivity$Pick;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/MainActivity$Pick;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 442
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$8;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$8;->val$pick:Lcom/x4d/magisk/MainActivity$Pick;

    iput p3, p0, Lcom/x4d/magisk/MainActivity$8;->val$i3:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 445
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$8;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->dismissSheet()V

    .line 446
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$8;->val$pick:Lcom/x4d/magisk/MainActivity$Pick;

    iget v1, p0, Lcom/x4d/magisk/MainActivity$8;->val$i3:I

    invoke-interface {v0, v1}, Lcom/x4d/magisk/MainActivity$Pick;->onPick(I)V

    .line 447
    return-void
.end method
