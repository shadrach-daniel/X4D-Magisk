.class Lcom/x4d/magisk/MainActivity$63;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->buildConfig()Landroid/view/View;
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
    .line 1573
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$63;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 1576
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$63;->this$0:Lcom/x4d/magisk/MainActivity;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->showTab(I)V

    .line 1577
    return-void
.end method
