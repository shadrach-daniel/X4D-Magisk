.class public Lcom/x4d/magisk/AdbActivity;
.super Landroid/app/Activity;
.source "AdbActivity.java"


# instance fields
.field private box:Landroid/widget/LinearLayout;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/AdbActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 10
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/x4d/magisk/AdbActivity;)V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Lcom/x4d/magisk/AdbActivity;->check()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 9

    .prologue
    const/4 v8, 0x1

    .line 16
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->apply(Landroid/app/Activity;)V

    .line 18
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "vTheme"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 19
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 20
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 21
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 22
    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    move-object v3, v0

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 23
    const-string v4, "Glass, Dark, Light or your own wallpaper"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "row"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    const/4 v6, 0x2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    const/4 v6, 0x3

    const-class v7, Landroid/view/View;

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 25
    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 26
    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "Wireless debugging (LADB)"

    aput-object v6, v3, v5

    const/4 v5, 0x1

    const-string v6, "Pair this phone with itself over Wi-Fi so features work without Shizuku or root"

    aput-object v6, v3, v5

    const/4 v5, 0x2

    const v6, -0xad0030

    .line 27
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v5

    const/4 v5, 0x3

    const/4 v6, 0x0

    aput-object v6, v3, v5

    .line 26
    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 28
    new-instance v5, Lcom/x4d/magisk/AdbActivity$1;

    invoke-direct {v5, p0}, Lcom/x4d/magisk/AdbActivity$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 32
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 33
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v2, v3, v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0}, Lcom/x4d/magisk/GameTune;->launch(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    :goto_0
    return-void

    .line 44
    :catch_0
    move-exception v1

    .line 45
    const-string v1, "Could not add the LADB setting"

    invoke-static {p0, v1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private check()V
    .locals 2

    .prologue
    .line 81
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    const-string v1, "Checking..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    new-instance v0, Lcom/x4d/magisk/AdbActivity$5;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/AdbActivity$5;-><init>(Lcom/x4d/magisk/AdbActivity;)V

    .line 87
    invoke-virtual {v0}, Lcom/x4d/magisk/AdbActivity$5;->start()V

    .line 88
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const v5, -0xad0030

    const/4 v4, 0x0

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-static {p0}, Lcom/x4d/magisk/Glass;->screen(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    .line 51
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 52
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    const-string v2, "Wireless debugging pairing\n\nThis lets X4D Magisk run ADB commands on your own phone, without a PC, Shizuku or root. You pair once, using a 6-digit code.\n\n1. Connect to Wi-Fi.\n2. Tap Start pairing and allow notifications.\n3. In Developer options, turn on Wireless debugging and open it.\n4. Tap Pair device with pairing code. Keep that popup open.\n5. Pull down notifications, tap Enter pairing code and type the 6 digits.\n\nAfter a restart, open the app on Wi-Fi to reconnect. To remove access, tap Forget on X4D@Magisk in Wireless debugging."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object v2, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    invoke-static {p0, v2, v5}, Lcom/x4d/magisk/Glass;->card(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;)V

    .line 57
    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    const-string v2, "Start pairing"

    new-instance v3, Lcom/x4d/magisk/AdbActivity$3;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/AdbActivity$3;-><init>(Lcom/x4d/magisk/AdbActivity;)V

    invoke-static {p0, v1, v2, v3}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 70
    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    const-string v2, "Reconnect"

    new-instance v3, Lcom/x4d/magisk/AdbActivity$4;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/AdbActivity$4;-><init>(Lcom/x4d/magisk/AdbActivity;)V

    invoke-static {p0, v1, v2, v3}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 73
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    .line 74
    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 75
    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v0, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 76
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/AdbActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/x4d/magisk/PersistAdb;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    iget-object v0, p0, Lcom/x4d/magisk/AdbActivity;->box:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/x4d/magisk/DevCard;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p0}, Lcom/x4d/magisk/Theme;->apply(Landroid/app/Activity;)V

    .line 78
    return-void
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 79
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lcom/x4d/magisk/AdbActivity;->check()V

    return-void
.end method
