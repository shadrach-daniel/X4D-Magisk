.class Lcom/x4d/magisk/MainActivity$29;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->junkDialog(Lcom/x4d/magisk/Cleaner$Scan;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$intentSystemCacheIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 898
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$29;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$29;->val$intentSystemCacheIntent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 902
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$29;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$29;->val$intentSystemCacheIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lcom/x4d/magisk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 905
    :goto_0
    return-void

    .line 903
    :catch_0
    move-exception v0

    goto :goto_0
.end method
