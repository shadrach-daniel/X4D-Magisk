.class Lrikka/shizuku/Shizuku$10;
.super Ljava/lang/Object;
.source "Shizuku.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/shizuku/Shizuku;->scheduleRequestPermissionResultListener(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;

.field final synthetic val$requestCode:I

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lrikka/shizuku/Shizuku$ListenerHolder;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 432
    iput-object p1, p0, Lrikka/shizuku/Shizuku$10;->val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;

    iput p2, p0, Lrikka/shizuku/Shizuku$10;->val$requestCode:I

    iput p3, p0, Lrikka/shizuku/Shizuku$10;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 432
    iget-object v0, p0, Lrikka/shizuku/Shizuku$10;->val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;

    invoke-static {v0}, Lrikka/shizuku/Shizuku$ListenerHolder;->access$900(Lrikka/shizuku/Shizuku$ListenerHolder;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    iget v1, p0, Lrikka/shizuku/Shizuku$10;->val$requestCode:I

    iget v2, p0, Lrikka/shizuku/Shizuku$10;->val$result:I

    invoke-interface {v0, v1, v2}, Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;->onRequestPermissionResult(II)V

    return-void
.end method
