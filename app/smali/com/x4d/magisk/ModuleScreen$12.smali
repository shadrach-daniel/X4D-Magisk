.class Lcom/x4d/magisk/ModuleScreen$12;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;->askDeleteAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;

.field final synthetic val$all:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;Ljava/util/List;)V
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

    .line 482
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$12;->this$0:Lcom/x4d/magisk/ModuleScreen;

    iput-object p2, p0, Lcom/x4d/magisk/ModuleScreen$12;->val$all:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 485
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$12;->this$0:Lcom/x4d/magisk/ModuleScreen;

    new-instance p2, Lcom/x4d/magisk/ModuleScreen$12$1;

    invoke-direct {p2, p0}, Lcom/x4d/magisk/ModuleScreen$12$1;-><init>(Lcom/x4d/magisk/ModuleScreen$12;)V

    invoke-static {p1, p2}, Lcom/x4d/magisk/ModuleScreen;->access$1800(Lcom/x4d/magisk/ModuleScreen;Lcom/x4d/magisk/ModuleScreen$Task;)V

    return-void
.end method
