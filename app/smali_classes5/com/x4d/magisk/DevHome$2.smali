.class Lcom/x4d/magisk/DevHome$2;
.super Ljava/lang/Object;
.source "DevHome.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$devVal:Landroid/widget/TextView;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$self:[Ljava/lang/Runnable;

.field final synthetic val$tg:Lcom/x4d/magisk/Toggle;

.field final synthetic val$wifiVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/x4d/magisk/Toggle;Landroid/widget/TextView;Landroid/os/Handler;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 95
    iput-object p1, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/x4d/magisk/DevHome$2;->val$devVal:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/x4d/magisk/DevHome$2;->val$tg:Lcom/x4d/magisk/Toggle;

    iput-object p5, p0, Lcom/x4d/magisk/DevHome$2;->val$hint:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/x4d/magisk/DevHome$2;->val$h:Landroid/os/Handler;

    iput-object p7, p0, Lcom/x4d/magisk/DevHome$2;->val$self:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/16 v1, -0x37a9

    const v0, -0xad0030

    const/4 v10, 0x0

    .line 98
    :try_start_0
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->can(Landroid/content/Context;)Z

    move-result v6

    .line 99
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->devOn(Landroid/content/Context;)Z

    move-result v5

    .line 100
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->usbOn(Landroid/content/Context;)Z

    move-result v4

    .line 101
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->wifiOn(Landroid/content/Context;)Z

    move-result v2

    .line 102
    invoke-static {}, Lcom/x4d/magisk/Adb;->ready()Z

    move-result v7

    .line 103
    if-eqz v6, :cond_7

    if-nez v5, :cond_7

    sget-boolean v3, Lcom/x4d/magisk/DevAuto;->manualOff:Z

    if-nez v3, :cond_7

    iget-object v3, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    const-string v8, "devAuto"

    const/4 v9, 0x0

    invoke-static {v3, v8, v9}, Lcom/x4d/magisk/Prefs;->bool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 104
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->enable(Landroid/content/Context;)Z

    .line 105
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->devOn(Landroid/content/Context;)Z

    move-result v5

    .line 106
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->usbOn(Landroid/content/Context;)Z

    move-result v4

    .line 107
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/x4d/magisk/DevAuto;->wifiOn(Landroid/content/Context;)Z

    move-result v2

    move v3, v2

    .line 109
    :goto_0
    iget-object v8, p0, Lcom/x4d/magisk/DevHome$2;->val$devVal:Landroid/widget/TextView;

    if-eqz v5, :cond_0

    const-string v2, "ON"

    :goto_1
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v2, p0, Lcom/x4d/magisk/DevHome$2;->val$devVal:Landroid/widget/TextView;

    if-eqz v5, :cond_1

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    if-eqz v7, :cond_2

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const-string v1, "Connected"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const v1, -0xad0030

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    :goto_3
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$tg:Lcom/x4d/magisk/Toggle;

    const/4 v1, 0x0

    invoke-virtual {v0, v5, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 115
    if-nez v6, :cond_4

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$hint:Landroid/widget/TextView;

    const-string v1, "Needs a one-time permission. Flip the switch to grant it."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    :goto_4
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/DevHome$2;->val$self:[Ljava/lang/Runnable;

    aget-object v1, v1, v10

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 122
    return-void

    .line 109
    :cond_0
    :try_start_1
    const-string v2, "OFF"

    goto :goto_1

    :cond_1
    move v0, v1

    .line 110
    goto :goto_2

    .line 112
    :cond_2
    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const-string v1, "On, not connected"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const/16 v1, -0x37a9

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 119
    :catch_0
    move-exception v0

    goto :goto_4

    .line 113
    :cond_3
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const-string v1, "Off"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$wifiVal:Landroid/widget/TextView;

    const v1, -0x66000001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 116
    :cond_4
    if-nez v5, :cond_5

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$hint:Landroid/widget/TextView;

    const-string v1, "Detected off. Flip to turn it on."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 117
    :cond_5
    if-nez v4, :cond_6

    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$hint:Landroid/widget/TextView;

    const-string v1, "Developer options is on, but USB debugging is off."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 118
    :cond_6
    iget-object v0, p0, Lcom/x4d/magisk/DevHome$2;->val$hint:Landroid/widget/TextView;

    const-string v1, "Flip off to hide Developer options. ADB and Shizuku keep running."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :cond_7
    move v3, v2

    goto/16 :goto_0
.end method
