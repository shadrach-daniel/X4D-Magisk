.class Lcom/x4d/magisk/RishPanel$6;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->lists(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$hosts:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 183
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$6;->val$hosts:[Ljava/lang/String;

    iput-object p2, p0, Lcom/x4d/magisk/RishPanel$6;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 186
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$6;->val$hosts:[Ljava/lang/String;

    aget-object v0, v0, p2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$6;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$800(Landroid/app/Activity;)V

    .line 189
    :goto_0
    return-void

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$6;->val$hosts:[Ljava/lang/String;

    aget-object v0, v0, p2

    const-string v1, "nextdns"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$6;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$500(Landroid/app/Activity;)V

    goto :goto_0

    .line 188
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$6;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$6;->val$hosts:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$700(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0
.end method
