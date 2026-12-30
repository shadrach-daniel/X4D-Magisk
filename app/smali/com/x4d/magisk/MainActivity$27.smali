.class Lcom/x4d/magisk/MainActivity$27;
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

.field final synthetic val$scan:Lcom/x4d/magisk/Cleaner$Scan;

.field final synthetic val$zArr:[Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Lcom/x4d/magisk/Cleaner$Scan;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 891
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$27;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$27;->val$scan:Lcom/x4d/magisk/Cleaner$Scan;

    iput-object p3, p0, Lcom/x4d/magisk/MainActivity$27;->val$zArr:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    .line 894
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$27;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$27;->val$scan:Lcom/x4d/magisk/Cleaner$Scan;

    iget-object v2, p0, Lcom/x4d/magisk/MainActivity$27;->val$zArr:[Z

    invoke-virtual {v0, v1, v2}, Lcom/x4d/magisk/MainActivity;->doJunkDelete(Lcom/x4d/magisk/Cleaner$Scan;[Z)V

    .line 895
    return-void
.end method
