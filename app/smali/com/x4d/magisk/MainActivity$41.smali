.class Lcom/x4d/magisk/MainActivity$41;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->showAppDialog(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$linkedHashSet:Ljava/util/LinkedHashSet;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Ljava/util/List;Ljava/util/LinkedHashSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1120
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$41;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$41;->val$list:Ljava/util/List;

    iput-object p3, p0, Lcom/x4d/magisk/MainActivity$41;->val$linkedHashSet:Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 2

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$41;->val$list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/Games$App;

    iget-object v0, v0, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    .line 1124
    if-eqz p3, :cond_0

    .line 1125
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$41;->val$linkedHashSet:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1129
    :goto_0
    return-void

    .line 1127
    :cond_0
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$41;->val$linkedHashSet:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method
