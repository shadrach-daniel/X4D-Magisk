.class Lcom/x4d/magisk/ModuleScreen$8;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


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

.field final synthetic val$toggle:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$8;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$8;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iput-object p3, p0, Lcom/x4d/magisk/ModuleScreen$8;->val$toggle:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 3

    .line 389
    iget-object v0, p0, Lcom/x4d/magisk/ModuleScreen$8;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iget-object v1, p0, Lcom/x4d/magisk/ModuleScreen$8;->val$s:Lcom/x4d/magisk/ModuleScreen$Script;

    iget-object v2, p0, Lcom/x4d/magisk/ModuleScreen$8;->val$toggle:Lcom/x4d/magisk/Toggle;

    invoke-static {v0, v1, v2, p1}, Lcom/x4d/magisk/ModuleScreen;->access$1500(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Script;Lcom/x4d/magisk/Toggle;Z)V

    return-void
.end method
