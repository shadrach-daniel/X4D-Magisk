.class Lcom/x4d/magisk/X4dShizukuActivity$10;
.super Ljava/lang/Object;
.source "X4dShizukuActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dShizukuActivity;->present(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/X4dShizukuActivity;

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$10;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    iput-object p2, p0, Lcom/x4d/magisk/X4dShizukuActivity$10;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 327
    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity$10;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Lcom/x4d/magisk/X4dShizukuActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    const-string p2, "X4D Shizuku log"

    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity$10;->val$report:Ljava/lang/String;

    .line 328
    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 329
    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity$10;->this$0:Lcom/x4d/magisk/X4dShizukuActivity;

    const-string p1, "Copied"

    invoke-static {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->-$$Nest$mtoast(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    return-void
.end method
