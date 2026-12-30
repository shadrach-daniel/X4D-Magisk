.class Lcom/x4d/magisk/ModuleScreen$3;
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

    .line 140
    iput-object p1, p0, Lcom/x4d/magisk/ModuleScreen$3;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 143
    iget-object p1, p0, Lcom/x4d/magisk/ModuleScreen$3;->this$0:Lcom/x4d/magisk/ModuleScreen;

    invoke-virtual {p1}, Lcom/x4d/magisk/ModuleScreen;->startPick()V

    return-void
.end method
