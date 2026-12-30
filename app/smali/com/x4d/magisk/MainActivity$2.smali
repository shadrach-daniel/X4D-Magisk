.class Lcom/x4d/magisk/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/NavBar$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->onCreate(Landroid/os/Bundle;)V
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
    .line 162
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$2;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelect(I)V
    .locals 1

    .prologue
    .line 165
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$2;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0, p1}, Lcom/x4d/magisk/MainActivity;->showTab(I)V

    .line 166
    return-void
.end method
