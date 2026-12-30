.class Lcom/x4d/magisk/Games$1;
.super Ljava/lang/Object;
.source "Games.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Games;->scan(Landroid/content/Context;Z)Ljava/util/List;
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
        "Lcom/x4d/magisk/Games$App;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$setGames:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 58
    iput-object p1, p0, Lcom/x4d/magisk/Games$1;->val$setGames:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/x4d/magisk/Games$App;Lcom/x4d/magisk/Games$App;)I
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, -0x1

    .line 61
    iget-object v2, p0, Lcom/x4d/magisk/Games$1;->val$setGames:Ljava/util/Set;

    iget-object v3, p1, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 62
    iget-object v3, p0, Lcom/x4d/magisk/Games$1;->val$setGames:Ljava/util/Set;

    iget-object v4, p2, Lcom/x4d/magisk/Games$App;->pkg:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eq v2, v3, :cond_2

    .line 63
    if-eqz v2, :cond_1

    .line 68
    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    .line 63
    goto :goto_0

    .line 65
    :cond_2
    iget-boolean v2, p1, Lcom/x4d/magisk/Games$App;->game:Z

    iget-boolean v3, p2, Lcom/x4d/magisk/Games$App;->game:Z

    if-eq v2, v3, :cond_3

    .line 66
    iget-boolean v2, p1, Lcom/x4d/magisk/Games$App;->game:Z

    if-nez v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 68
    :cond_3
    iget-object v0, p1, Lcom/x4d/magisk/Games$App;->label:Ljava/lang/String;

    iget-object v1, p2, Lcom/x4d/magisk/Games$App;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 58
    check-cast p1, Lcom/x4d/magisk/Games$App;

    check-cast p2, Lcom/x4d/magisk/Games$App;

    invoke-virtual {p0, p1, p2}, Lcom/x4d/magisk/Games$1;->compare(Lcom/x4d/magisk/Games$App;Lcom/x4d/magisk/Games$App;)I

    move-result v0

    return v0
.end method
