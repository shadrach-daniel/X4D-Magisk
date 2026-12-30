.class Lcom/x4d/magisk/MainActivity$62;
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
    .line 1561
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$62;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 1564
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$62;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->pickDns()V

    .line 1565
    return-void
.end method
