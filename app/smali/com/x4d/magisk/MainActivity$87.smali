.class Lcom/x4d/magisk/MainActivity$87;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->buildWatch()Landroid/view/View;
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
    .line 1837
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$87;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 1840
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$87;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v0}, Lcom/x4d/magisk/MainActivity;->access$2300(Lcom/x4d/magisk/MainActivity;)Lcom/x4d/magisk/Toggle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/x4d/magisk/Toggle;->flip()V

    .line 1841
    return-void
.end method
