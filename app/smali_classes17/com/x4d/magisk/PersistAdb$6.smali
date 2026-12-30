.class Lcom/x4d/magisk/PersistAdb$6;
.super Ljava/lang/Object;
.source "PersistAdb.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/PersistAdb;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$info:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 278
    iput-object p1, p0, Lcom/x4d/magisk/PersistAdb$6;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/PersistAdb$6;->val$info:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 281
    iget-object v0, p0, Lcom/x4d/magisk/PersistAdb$6;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/PersistAdb$6;->val$info:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/PersistAdb;->access$100(Landroid/app/Activity;Landroid/widget/TextView;Z)V

    .line 282
    return-void
.end method
