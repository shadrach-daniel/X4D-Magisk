.class Lcom/x4d/magisk/SignerScreen$5;
.super Ljava/lang/Object;
.source "SignerScreen.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/SignerScreen;->makeRow(Lcom/x4d/magisk/ShizukuSigner$App;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/SignerScreen;

.field final synthetic val$a:Lcom/x4d/magisk/ShizukuSigner$App;

.field final synthetic val$tg:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 269
    iput-object p1, p0, Lcom/x4d/magisk/SignerScreen$5;->this$0:Lcom/x4d/magisk/SignerScreen;

    iput-object p2, p0, Lcom/x4d/magisk/SignerScreen$5;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iput-object p3, p0, Lcom/x4d/magisk/SignerScreen$5;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 3

    .prologue
    .line 272
    iget-object v0, p0, Lcom/x4d/magisk/SignerScreen$5;->this$0:Lcom/x4d/magisk/SignerScreen;

    iget-object v1, p0, Lcom/x4d/magisk/SignerScreen$5;->val$a:Lcom/x4d/magisk/ShizukuSigner$App;

    iget-object v2, p0, Lcom/x4d/magisk/SignerScreen$5;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-static {v0, v1, v2, p1}, Lcom/x4d/magisk/SignerScreen;->access$700(Lcom/x4d/magisk/SignerScreen;Lcom/x4d/magisk/ShizukuSigner$App;Lcom/x4d/magisk/Toggle;Z)V

    .line 273
    return-void
.end method
