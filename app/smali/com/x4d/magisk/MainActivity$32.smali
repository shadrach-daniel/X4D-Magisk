.class Lcom/x4d/magisk/MainActivity$32;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/MainActivity$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->pickKeep()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$iArr:[I


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 950
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$32;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$32;->val$iArr:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 3

    .prologue
    .line 953
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$32;->this$0:Lcom/x4d/magisk/MainActivity;

    const-string v1, "keepMin"

    iget-object v2, p0, Lcom/x4d/magisk/MainActivity$32;->val$iArr:[I

    aget v2, v2, p1

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 954
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$32;->this$0:Lcom/x4d/magisk/MainActivity;

    invoke-virtual {v0}, Lcom/x4d/magisk/MainActivity;->refreshWatchToggles()V

    .line 955
    return-void
.end method
