.class Lcom/x4d/magisk/MainActivity$42;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->moduleMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;)V
    .locals 0

    .prologue
    .line 1152
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$42;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    .prologue
    .line 1155
    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$42;->this$0:Lcom/x4d/magisk/MainActivity;

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/x4d/magisk/MainActivity;->moduleDo(Z)V

    .line 1156
    return-void

    .line 1155
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
