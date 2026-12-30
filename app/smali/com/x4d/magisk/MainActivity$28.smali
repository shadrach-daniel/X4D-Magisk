.class Lcom/x4d/magisk/MainActivity$28;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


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

.field final synthetic val$zArr:[Z


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 886
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$28;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$28;->val$zArr:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1

    .prologue
    .line 889
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$28;->val$zArr:[Z

    aput-boolean p3, v0, p2

    .line 890
    return-void
.end method
