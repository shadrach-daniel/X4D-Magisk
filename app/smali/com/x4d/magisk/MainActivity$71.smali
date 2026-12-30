.class Lcom/x4d/magisk/MainActivity$71;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/MainActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)Lcom/x4d/magisk/Toggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/MainActivity;

.field final synthetic val$str3:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1690
    iput-object p1, p0, Lcom/x4d/magisk/MainActivity$71;->this$0:Lcom/x4d/magisk/MainActivity;

    iput-object p2, p0, Lcom/x4d/magisk/MainActivity$71;->val$str3:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 2

    .prologue
    .line 1693
    iget-object v0, p0, Lcom/x4d/magisk/MainActivity$71;->this$0:Lcom/x4d/magisk/MainActivity;

    iget-object v1, p0, Lcom/x4d/magisk/MainActivity$71;->val$str3:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1694
    return-void
.end method
