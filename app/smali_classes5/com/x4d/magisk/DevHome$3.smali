.class Lcom/x4d/magisk/DevHome$3;
.super Ljava/lang/Object;
.source "DevHome.java"

# interfaces
.implements Lcom/x4d/magisk/Toggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/DevHome;->addTo(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$tg:Lcom/x4d/magisk/Toggle;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/x4d/magisk/Toggle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 126
    iput-object p1, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/DevHome$3;->val$tg:Lcom/x4d/magisk/Toggle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 128
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 129
    if-nez p1, :cond_0

    .line 152
    :goto_0
    return-void

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/x4d/magisk/DevHome$3$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/DevHome$3$1;-><init>(Lcom/x4d/magisk/DevHome$3;)V

    invoke-static {v0, v1}, Lcom/x4d/magisk/DevAuto;->grant(Landroid/app/Activity;Lcom/x4d/magisk/DevAuto$Done;)V

    goto :goto_0

    .line 144
    :cond_1
    if-eqz p1, :cond_2

    .line 145
    const/4 v0, 0x0

    sput-boolean v0, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 146
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z

    goto :goto_0

    .line 148
    :cond_2
    sput-boolean v2, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    .line 149
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/DevAuto;->disableMaster(Landroid/content/Context;)Z

    .line 150
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$3;->val$a:Landroid/app/Activity;

    const-string v1, "Developer options off. Local ADB and Shizuku keep running."

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
