.class public final Lcom/x4d/magisk/DevCard;
.super Ljava/lang/Object;
.source "DevCard.java"


# static fields
.field private static final START_SHIZUKU:Ljava/lang/String; = "p=$(pm path moe.shizuku.privileged.api | head -n1 | cut -d: -f2); [ -n \"$p\" ] || exit 0; f=$(ls ${p%/*}/lib/*/libshizuku.so 2>/dev/null | head -n1); if [ -n \"$f\" ]; then $f; else sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh; fi"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 10
    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/DevCard;->run(Landroid/app/Activity;ILandroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 10
    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/DevCard;->put(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 10
    invoke-static {p0, p1}, Lcom/x4d/magisk/DevCard;->get(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$300(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 10
    invoke-static {p0, p1}, Lcom/x4d/magisk/DevCard;->show(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5

    .prologue
    const/16 v3, 0x18

    const/4 v0, 0x0

    .line 19
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 20
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 21
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 22
    invoke-virtual {v1, v0, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 23
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 24
    invoke-static {p0, v1}, Lcom/x4d/magisk/DevCard;->show(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 25
    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "On Developer"

    aput-object v3, v2, v0

    const/4 v3, 0x1

    const-string v4, "Off Developer"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "On Wireless"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "Off Wireless"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "On LADB & SHIZUKU"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "Off LADB & SHIZUKU"

    aput-object v4, v2, v3

    .line 26
    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_0

    .line 28
    aget-object v3, v2, v0

    new-instance v4, Lcom/x4d/magisk/DevCard$1;

    invoke-direct {v4, p0, v0, v1}, Lcom/x4d/magisk/DevCard$1;-><init>(Landroid/app/Activity;ILandroid/widget/TextView;)V

    invoke-static {p0, p1, v3, v4}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 26
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 32
    :cond_0
    return-void
.end method

.method private static get(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, p1, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private static put(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 39
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 40
    return-void
.end method

.method private static run(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .locals 1

    .prologue
    invoke-static {p1}, Lcom/x4d/magisk/ConnCard;->devCardAction(I)V

    .line 53
    new-instance v0, Lcom/x4d/magisk/DevCard$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/x4d/magisk/DevCard$2;-><init>(Landroid/app/Activity;ILandroid/widget/TextView;)V

    .line 101
    invoke-virtual {v0}, Lcom/x4d/magisk/DevCard$2;->start()V

    .line 102
    return-void
.end method

.method private static show(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .prologue
    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Developer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "development_settings_enabled"

    invoke-static {p0, v1}, Lcom/x4d/magisk/DevCard;->get(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lcom/x4d/magisk/DevCard;->word(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   USB debugging: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "adb_enabled"

    .line 48
    invoke-static {p0, v1}, Lcom/x4d/magisk/DevCard;->get(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lcom/x4d/magisk/DevCard;->word(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   Wireless: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "adb_wifi_enabled"

    .line 49
    invoke-static {p0, v1}, Lcom/x4d/magisk/DevCard;->get(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lcom/x4d/magisk/DevCard;->word(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    return-void
.end method

.method private static word(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    if-eqz p0, :cond_0

    const-string v0, "ON"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "OFF"

    goto :goto_0
.end method
