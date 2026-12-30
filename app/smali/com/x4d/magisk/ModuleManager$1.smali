.class Lcom/x4d/magisk/ModuleManager$1;
.super Ljava/lang/Object;
.source "ModuleManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ModuleManager;->list()Ljava/util/List;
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
        "Lcom/x4d/magisk/ModuleManager$Mod;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/x4d/magisk/ModuleManager$Mod;Lcom/x4d/magisk/ModuleManager$Mod;)I
    .locals 2

    .prologue
    .line 83
    iget-object v0, p1, Lcom/x4d/magisk/ModuleManager$Mod;->name:Ljava/lang/String;

    iget-object v1, p2, Lcom/x4d/magisk/ModuleManager$Mod;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 80
    check-cast p1, Lcom/x4d/magisk/ModuleManager$Mod;

    check-cast p2, Lcom/x4d/magisk/ModuleManager$Mod;

    invoke-virtual {p0, p1, p2}, Lcom/x4d/magisk/ModuleManager$1;->compare(Lcom/x4d/magisk/ModuleManager$Mod;Lcom/x4d/magisk/ModuleManager$Mod;)I

    move-result v0

    return v0
.end method
