.class Lrikka/shizuku/Shizuku$8;
.super Ljava/lang/Object;
.source "Shizuku.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/shizuku/Shizuku;->scheduleBinderDeadListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;


# direct methods
.method constructor <init>(Lrikka/shizuku/Shizuku$ListenerHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 377
    iput-object p1, p0, Lrikka/shizuku/Shizuku$8;->val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 377
    iget-object v0, p0, Lrikka/shizuku/Shizuku$8;->val$holder:Lrikka/shizuku/Shizuku$ListenerHolder;

    invoke-static {v0}, Lrikka/shizuku/Shizuku$ListenerHolder;->access$900(Lrikka/shizuku/Shizuku$ListenerHolder;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lrikka/shizuku/Shizuku$OnBinderDeadListener;

    invoke-interface {v0}, Lrikka/shizuku/Shizuku$OnBinderDeadListener;->onBinderDead()V

    return-void
.end method
