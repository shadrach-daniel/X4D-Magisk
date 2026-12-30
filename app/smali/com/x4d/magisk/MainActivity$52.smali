.class Lcom/x4d/magisk/MainActivity$52;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->loadIcon(Ljava/lang/String;Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1416
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$52;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$52;->val$str:Ljava/lang/String;

    iput-object p3, p0, Lcom/x4d/magisk/MainActivity$52;->val$imageView:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1420
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$52;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$52;->val$str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1421
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$52;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$1500(Lcom/x4d/magisk/MainActivity;)Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/x4d/magisk/MainActivity$52;->val$str:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1422
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$52;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-static {v1}, Lcom/x4d/magisk/MainActivity;->access$000(Lcom/x4d/magisk/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/MainActivity$52$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/MainActivity$52$1;-><init>(Lcom/x4d/magisk/MainActivity$52;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 1432
    :goto_0
    return-void

    .line 1430
    :catch_0
    move-exception v0

    goto :goto_0
.end method
