.class public final synthetic Lrikka/rish/Rish$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lrikka/rish/Rish;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lrikka/rish/Rish;[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrikka/rish/Rish$0;->f$0:Lrikka/rish/Rish;

    iput-object p2, p0, Lrikka/rish/Rish$0;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lrikka/rish/Rish$0;->f$0:Lrikka/rish/Rish;

    iget-object p0, p0, Lrikka/rish/Rish$0;->f$1:[Ljava/lang/String;

    invoke-static {v0, p0}, Lrikka/rish/Rish;->$r8$lambda$7O_uU57OxewbHzVMPxIlt0AmsUw(Lrikka/rish/Rish;[Ljava/lang/String;)V

    return-void
.end method
