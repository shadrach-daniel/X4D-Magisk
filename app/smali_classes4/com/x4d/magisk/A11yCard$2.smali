.class Lcom/x4d/magisk/A11yCard$2;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard;->build()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 165
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$2;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 1

    .prologue
    .line 167
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$2;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0, p1}, Lcom/x4d/magisk/A11yCard;->access$100(Lcom/x4d/magisk/A11yCard;Z)V

    .line 168
    return-void
.end method
