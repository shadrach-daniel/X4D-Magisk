.class Lcom/x4d/magisk/ConnCard$2;
.super Ljava/lang/Object;
.source "ConnCard.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ConnCard;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ConnCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ConnCard;)V
    .locals 0

    .prologue
    .line 136
    iput-object p1, p0, Lcom/x4d/magisk/ConnCard$2;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 1

    .prologue
    .line 139
    iget-object v0, p0, Lcom/x4d/magisk/ConnCard$2;->this$0:Lcom/x4d/magisk/ConnCard;

    invoke-static {v0, p1}, Lcom/x4d/magisk/ConnCard;->access$100(Lcom/x4d/magisk/ConnCard;Z)V

    .line 140
    return-void
.end method
