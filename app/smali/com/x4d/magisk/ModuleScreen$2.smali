.class Lcom/x4d/magisk/ModuleScreen$2;
.super Ljava/lang/Object;
.source "ModuleScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleScreen;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ModuleScreen;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ModuleScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$2;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 119
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$2;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-static {p1}, Lcom/x4d/magisk/ModuleScreen;->access$000(Lcom/x4d/magisk/ModuleScreen;)V

    return-void
.end method
