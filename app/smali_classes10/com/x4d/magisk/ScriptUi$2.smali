.class Lcom/x4d/magisk/ScriptUi$2;
.super Ljava/lang/Object;
.source "ScriptUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ScriptUi;->showLog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 130
    iput-object p1, p0, Lcom/x4d/magisk/ScriptUi$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/ScriptUi$2;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 131
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$2;->val$name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptUi;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
