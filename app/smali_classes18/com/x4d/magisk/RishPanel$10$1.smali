.class Lcom/x4d/magisk/RishPanel$10$1;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/RishPanel$10;

.field final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/RishPanel$10;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 313
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$10$1;->this$0:Lcom/x4d/magisk/RishPanel$10;

    iput-object p2, p0, Lcom/x4d/magisk/RishPanel$10$1;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 315
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$10$1;->this$0:Lcom/x4d/magisk/RishPanel$10;

    iget-object v0, v0, Lcom/x4d/magisk/RishPanel$10;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$10$1;->val$m:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$1200(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
