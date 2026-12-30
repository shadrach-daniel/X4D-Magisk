.class Lcom/x4d/magisk/X4dBridge$3;
.super Ljava/lang/Object;
.source "X4dBridge.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/X4dBridge;->ask(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$remove:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 176
    iput-object p1, p0, Lcom/x4d/magisk/X4dBridge$3;->val$a:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/x4d/magisk/X4dBridge$3;->val$remove:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 179
    iget-object v0, p0, Lcom/x4d/magisk/X4dBridge$3;->val$a:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/x4d/magisk/X4dBridge$3;->val$remove:Z

    invoke-static {v0, v1}, Lcom/x4d/magisk/X4dBridge;->apply(Landroid/app/Activity;Z)V

    .line 180
    return-void
.end method
