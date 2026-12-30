.class Lcom/x4d/magisk/ModuleScreen$9;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->makeRow(Lcom/x4d/magisk/ModuleScreen$Script;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;

.field final synthetic val$s:Lcom/x4d/magisk/ModuleScreen$Script;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V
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

    .line 409
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$9;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$9;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 412
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$9;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$9;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    invoke-static {p1, v0}, Lcom/x4d/magisk/ModuleScreen;->access$1600(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;)V

    return-void
.end method
