.class Lcom/x4d/magisk/A11yCard$Picker$6$1;
.super Ljava/lang/Object;
.source "A11yCard.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/A11yCard$Picker$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/x4d/magisk/A11yCard$Item;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lcom/x4d/magisk/A11yCard$Picker$6;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/A11yCard$Picker$6;)V
    .locals 0

    .prologue
    .line 685
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker$6$1;->this$2:Lcom/x4d/magisk/A11yCard$Picker$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/x4d/magisk/A11yCard$Item;Lcom/x4d/magisk/A11yCard$Item;)I
    .locals 2

    .prologue
    .line 687
    iget-object v0, p1, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    iget-object v1, p2, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 685
    check-cast p1, Lcom/x4d/magisk/A11yCard$Item;

    check-cast p2, Lcom/x4d/magisk/A11yCard$Item;

    invoke-virtual {p0, p1, p2}, Lcom/x4d/magisk/A11yCard$Picker$6$1;->compare(Lcom/x4d/magisk/A11yCard$Item;Lcom/x4d/magisk/A11yCard$Item;)I

    move-result v0

    return v0
.end method
