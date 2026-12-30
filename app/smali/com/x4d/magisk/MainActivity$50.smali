.class Lcom/x4d/magisk/MainActivity$50;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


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

.field final synthetic val$app:Lcom/x4d/magisk/Games$App;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Games$App;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1382
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$50;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$50;->val$app:Lcom/x4d/magisk/Games$App;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 2

    .prologue
    .line 1385
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$50;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$50;->val$app:Lcom/x4d/magisk/Games$App;

    iget-object v1, v1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/x4d/magisk/MainActivity;->pickGame(Ljava/lang/String;Z)V

    .line 1386
    return-void
.end method
