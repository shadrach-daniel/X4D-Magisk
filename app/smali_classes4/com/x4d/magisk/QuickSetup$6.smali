.class Lcom/x4d/magisk/QuickSetup$6;
.super Ljava/lang/Object;
.source "QuickSetup.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/QuickSetup;->requestNext(Landroid/app/Activity;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer",
        "<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$hint:Ljava/lang/String;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 175
    iput-object p1, p0, Lcom/x4d/magisk/QuickSetup$6;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/x4d/magisk/QuickSetup$6;->val$i:I

    iput-object p3, p0, Lcom/x4d/magisk/QuickSetup$6;->val$hint:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Integer;)V
    .locals 3

    .prologue
    .line 177
    iget-object v0, p0, Lcom/x4d/magisk/QuickSetup$6;->val$act:Landroid/app/Activity;

    iget v1, p0, Lcom/x4d/magisk/QuickSetup$6;->val$i:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/x4d/magisk/QuickSetup$6;->val$hint:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/QuickSetup;->access$300(Landroid/app/Activity;ILjava/lang/String;)V

    .line 178
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 175
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/x4d/magisk/QuickSetup$6;->accept(Ljava/lang/Integer;)V

    return-void
.end method
