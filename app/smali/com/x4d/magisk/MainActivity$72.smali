.class Lcom/x4d/magisk/MainActivity$72;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$toggle:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1697
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$72;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$72;->val$toggle:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 1700
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$72;->val$toggle:Lcom/x4d/magisk/Toggle;

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->flip()V

    .line 1701
    return-void
.end method
