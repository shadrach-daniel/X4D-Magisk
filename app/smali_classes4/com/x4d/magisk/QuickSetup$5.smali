.class Lcom/x4d/magisk/QuickSetup$5;
.super Ljava/lang/Object;
.source "QuickSetup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/QuickSetup;->askOneByOne(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$hint:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 155
    iput-object p1, p0, Lcom/x4d/magisk/QuickSetup$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/QuickSetup$5;->val$hint:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/QuickSetup$5;->val$act:Landroid/app/Activity;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/x4d/magisk/QuickSetup$5;->val$hint:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/QuickSetup;->access$300(Landroid/app/Activity;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    :goto_0
    return-void

    .line 159
    :catch_0
    move-exception v0

    .line 160
    iget-object v0, p0, Lcom/x4d/magisk/QuickSetup$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/QuickSetup$5;->val$hint:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/x4d/magisk/QuickSetup;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method
