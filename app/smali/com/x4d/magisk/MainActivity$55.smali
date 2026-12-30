.class Lcom/x4d/magisk/MainActivity$55;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->buildConfig()Landroid/view/View;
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
    .line 1499
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$55;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 2

    .prologue
    .line 1502
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$55;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "frameCtl"

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1503
    return-void
.end method
