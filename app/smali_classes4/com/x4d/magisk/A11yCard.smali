.class public final Lcom/x4d/magisk/A11yCard;
.super Ljava/lang/Object;
.source "A11yCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/A11yCard$Picker;,
        Lcom/x4d/magisk/A11yCard$Item;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x37a9

.field private static final BLUE:I = -0xc08035

.field private static final CARD:I = -0xe8e8e9

.field private static final DIM:I = -0x66000001

.field static final DIR:Ljava/lang/String; = "/storage/emulated/0/mtcapsule-watchdog-module"

.field private static final LOCK:Ljava/lang/Object;

.field private static final LOGF:Ljava/lang/String; = "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watchdog.log"

.field static final NAME:Ljava/lang/String; = "accessibility-watchdog.sh"

.field private static final PANEL:I = -0xdfdfe0

.field private static final TOK:Ljava/util/regex/Pattern;

.field private static final WATCH:Ljava/lang/String; = "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watch.txt"

.field private static final WHITE:I = -0x19000001

.field static final WHY:Ljava/lang/String; = "Why this exists: apps that rely on an accessibility service (auto clickers, key mappers, island / notch tools, screen helpers) silently stop working when Android crashes that service, leaves it stuck on \"connecting\", or a battery saver / game booster kills the app. Settings still shows it as ON, so you only notice when it is already dead, and you have to switch it off and on by hand.\n\nWhat it does: it checks the apps you pick every few seconds. If one is crashed, stuck or gone, it switches that app\'s accessibility service off and on again, confirms it came back and stops retrying once it is healthy. After 4 failed tries it logs it, waits 5 minutes and tries again, so it never gives up silently. If a watched app\'s accessibility is OFF, it switches it back ON right away. To keep an app off, remove it from Choose apps. Healthy apps are left alone. Needs Shizuku (or root), same as the other scripts."


# instance fields
.field private final act:Landroid/app/Activity;

.field private volatile busy:Z

.field private summary:Landroid/widget/TextView;

.field private toggle:Lcom/x4d/magisk/Toggle;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/x4d/magisk/A11yCard;->LOCK:Ljava/lang/Object;

    .line 58
    const-string v0, "[A-Za-z0-9][A-Za-z0-9._$/]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/x4d/magisk/A11yCard;->TOK:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/A11yCard;->ui:Landroid/os/Handler;

    .line 84
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    .line 85
    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$100(Lcom/x4d/magisk/A11yCard;Z)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/x4d/magisk/A11yCard;->onSwitch(Z)V

    return-void
.end method

.method static synthetic access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 52
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/x4d/magisk/A11yCard;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1100(Lcom/x4d/magisk/A11yCard;F)I
    .locals 1

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 52
    invoke-static {p0, p1}, Lcom/x4d/magisk/A11yCard;->labelOf(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1600()Ljava/util/regex/Pattern;
    .locals 1

    .prologue
    .line 52
    sget-object v0, Lcom/x4d/magisk/A11yCard;->TOK:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static synthetic access$200(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0}, Lcom/x4d/magisk/A11yCard;->showLog()V

    return-void
.end method

.method static synthetic access$400(Lcom/x4d/magisk/A11yCard;)Lcom/x4d/magisk/Toggle;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->toggle:Lcom/x4d/magisk/Toggle;

    return-object v0
.end method

.method static synthetic access$500(Lcom/x4d/magisk/A11yCard;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0}, Lcom/x4d/magisk/A11yCard;->refreshSummary()V

    return-void
.end method

.method static synthetic access$700(Lcom/x4d/magisk/A11yCard;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->summary:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$802(Lcom/x4d/magisk/A11yCard;Z)Z
    .locals 0

    .prologue
    .line 52
    iput-boolean p1, p0, Lcom/x4d/magisk/A11yCard;->busy:Z

    return p1
.end method

.method static synthetic access$900(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/x4d/magisk/A11yCard;->toast(Ljava/lang/String;)V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 4

    .prologue
    .line 95
    :try_start_0
    new-instance v0, Lcom/x4d/magisk/A11yCard;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/A11yCard;-><init>(Landroid/app/Activity;)V

    .line 96
    invoke-direct {v0}, Lcom/x4d/magisk/A11yCard;->build()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/x4d/magisk/A11yCard;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 97
    invoke-direct {v0}, Lcom/x4d/magisk/A11yCard;->loadState()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    :goto_0
    return-void

    .line 98
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private build()Landroid/view/View;
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v7, 0x1

    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 149
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v1

    invoke-direct {p0, v8}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 152
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 153
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 154
    const v2, -0xe8e8e9

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 155
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 158
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 159
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 160
    const-string v2, "Accessibility Watchdog"

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0x19000001

    invoke-direct {p0, v2, v3, v4, v7}, Lcom/x4d/magisk/A11yCard;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 161
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 162
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v2, Lcom/x4d/magisk/Toggle;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    const v4, -0xc08035

    invoke-direct {v2, v3, v4}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/x4d/magisk/A11yCard;->toggle:Lcom/x4d/magisk/Toggle;

    .line 165
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard;->toggle:Lcom/x4d/magisk/Toggle;

    new-instance v3, Lcom/x4d/magisk/A11yCard$2;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/A11yCard$2;-><init>(Lcom/x4d/magisk/A11yCard;)V

    invoke-virtual {v2, v3}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 170
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard;->toggle:Lcom/x4d/magisk/Toggle;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    const-string v1, "Why this exists: apps that rely on an accessibility service (auto clickers, key mappers, island / notch tools, screen helpers) silently stop working when Android crashes that service, leaves it stuck on \"connecting\", or a battery saver / game booster kills the app. Settings still shows it as ON, so you only notice when it is already dead, and you have to switch it off and on by hand.\n\nWhat it does: it checks the apps you pick every few seconds. If one is crashed, stuck or gone, it switches that app\'s accessibility service off and on again, confirms it came back and stops retrying once it is healthy. After 4 failed tries it logs it, waits 5 minutes and tries again, so it never gives up silently. If a watched app\'s accessibility is OFF, it switches it back ON right away. To keep an app off, remove it from Choose apps. Healthy apps are left alone. Needs Shizuku (or root), same as the other scripts."

    const v2, -0x66000001

    invoke-direct {p0, v1, v8, v2, v5}, Lcom/x4d/magisk/A11yCard;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 174
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 175
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v3

    invoke-virtual {v1, v5, v2, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 176
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    const-string v1, "Watching: \u2026"

    const v2, -0x19000001

    invoke-direct {p0, v1, v8, v2, v7}, Lcom/x4d/magisk/A11yCard;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/A11yCard;->summary:Landroid/widget/TextView;

    .line 179
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard;->summary:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    invoke-virtual {v1, v5, v5, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 180
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard;->summary:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 183
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 185
    const-string v2, "Log"

    invoke-direct {p0, v2, v5}, Lcom/x4d/magisk/A11yCard;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 186
    new-instance v3, Lcom/x4d/magisk/A11yCard$3;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/A11yCard$3;-><init>(Lcom/x4d/magisk/A11yCard;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    const-string v2, "Choose apps"

    invoke-direct {p0, v2, v7}, Lcom/x4d/magisk/A11yCard;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 193
    new-instance v3, Lcom/x4d/magisk/A11yCard$4;

    invoke-direct {v3, p0}, Lcom/x4d/magisk/A11yCard$4;-><init>(Lcom/x4d/magisk/A11yCard;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 199
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v5, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 200
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    return-object v0
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41100000    # 9.0f

    const v1, -0xc08035

    .line 133
    const/high16 v2, 0x41500000    # 13.0f

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    :goto_0
    invoke-direct {p0, p1, v2, v0, v6}, Lcom/x4d/magisk/A11yCard;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 134
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    invoke-direct {p0, v4}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 137
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 138
    if-eqz p2, :cond_1

    .line 139
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 144
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    return-object v0

    :cond_0
    move v0, v1

    .line 133
    goto :goto_0

    .line 141
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 142
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_1
.end method

.method private dp(F)I
    .locals 2

    .prologue
    .line 104
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private static entry(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 356
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 357
    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 358
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_0
    move v1, v2

    .line 361
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-nez v3, :cond_1

    .line 362
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 364
    :cond_1
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 365
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_2

    sget-object v1, Lcom/x4d/magisk/A11yCard;->TOK:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 368
    :goto_1
    return-object v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private static labelOf(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 429
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 430
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 431
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p1

    .line 435
    :cond_0
    :goto_0
    return-object p1

    .line 433
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private loadState()V
    .locals 2

    .prologue
    .line 207
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$5;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$5;-><init>(Lcom/x4d/magisk/A11yCard;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 223
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 224
    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 108
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 109
    int-to-float v1, p1

    invoke-direct {p0, v1}, Lcom/x4d/magisk/A11yCard;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v3, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 110
    return-object v0
.end method

.method private onSwitch(Z)V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 252
    iget-boolean v0, p0, Lcom/x4d/magisk/A11yCard;->busy:Z

    if-eqz v0, :cond_1

    .line 253
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard;->toggle:Lcom/x4d/magisk/Toggle;

    if-nez p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0, v1}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 254
    const-string v0, "One moment\u2026"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/A11yCard;->toast(Ljava/lang/String;)V

    .line 290
    :goto_1
    return-void

    .line 253
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 257
    :cond_1
    iput-boolean v1, p0, Lcom/x4d/magisk/A11yCard;->busy:Z

    .line 258
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "accessibility-watchdog.sh"

    invoke-static {v1}, Lcom/x4d/magisk/ScriptRunner;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/x4d/magisk/Prefs;->setBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 259
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$7;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/A11yCard$7;-><init>(Lcom/x4d/magisk/A11yCard;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 289
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_1
.end method

.method private static pkgOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 372
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 373
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 294
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 295
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 297
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    .line 298
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 301
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static readLines()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 337
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 339
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watch.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 340
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    .line 351
    :goto_0
    return-object v0

    .line 343
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-direct {v3, v4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 345
    :goto_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 346
    const-string v3, "\r"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 349
    :catch_0
    move-exception v1

    goto :goto_0

    .line 348
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method private refreshSummary()V
    .locals 6

    .prologue
    const/4 v1, 0x1

    .line 228
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->watched()Ljava/util/Set;

    move-result-object v2

    .line 229
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    const-string v0, "Watching: nothing yet. Tap Choose apps."

    .line 244
    :goto_0
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/x4d/magisk/A11yCard$6;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/A11yCard$6;-><init>(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 249
    return-void

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 233
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Watching "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v1, :cond_2

    const-string v0, " app: "

    :goto_1
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 235
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 236
    if-nez v1, :cond_1

    .line 237
    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    :cond_1
    const/4 v1, 0x0

    .line 240
    invoke-static {v3, v0}, Lcom/x4d/magisk/A11yCard;->labelOf(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 233
    :cond_2
    const-string v0, " apps: "

    goto :goto_1

    .line 242
    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method static seed(Landroid/content/Context;)V
    .locals 5

    .prologue
    .line 305
    sget-object v1, Lcom/x4d/magisk/A11yCard;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 307
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v2, "/storage/emulated/0/mtcapsule-watchdog-module"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 308
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 309
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "accessibility-watchdog.sh"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    .line 310
    new-instance v3, Ljava/io/File;

    const-string v4, "accessibility-watchdog.sh"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 311
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 312
    :goto_0
    if-eqz v0, :cond_0

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_1

    .line 313
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 314
    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 315
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 316
    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {v3, v0, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 318
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v2, "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watch.txt"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_2

    .line 320
    const-string v2, "# Accessibility Watchdog - apps to watch\n#\n# A line without # = watched. A line with # = not watched.\n# Easiest: use Manager Files > Accessibility Watchdog > Choose apps.\n# A plain package name (com.example.app) watches every accessibility service of it.\n# Changes apply within a few seconds. No restart needed.\n#\n# ---- apps ----\n"

    .line 325
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 326
    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 327
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 328
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 329
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    :cond_2
    :goto_1
    :try_start_1
    monitor-exit v1

    .line 334
    return-void

    .line 311
    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    .line 333
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 331
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method static setWatch(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 9

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x1

    .line 394
    sget-object v5, Lcom/x4d/magisk/A11yCard;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 396
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/A11yCard;->seed(Landroid/content/Context;)V

    .line 397
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->readLines()Ljava/util/List;

    move-result-object v0

    .line 398
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 400
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v2, v4

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 401
    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->entry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 402
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 403
    if-eqz v8, :cond_4

    invoke-static {v8}, Lcom/x4d/magisk/A11yCard;->pkgOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 405
    const-string v0, "#"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    .line 406
    :goto_1
    if-eqz p2, :cond_2

    .line 407
    if-eqz v0, :cond_1

    :goto_2
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    move v0, v1

    .line 414
    :goto_4
    const/16 v2, 0xa

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v0

    .line 415
    goto :goto_0

    :cond_0
    move v0, v4

    .line 405
    goto :goto_1

    .line 407
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 409
    :cond_2
    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 422
    :catch_0
    move-exception v0

    .line 424
    :goto_6
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 425
    return-void

    :cond_3
    move-object v0, v3

    .line 409
    goto :goto_5

    .line 412
    :cond_4
    :try_start_2
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v2

    goto :goto_4

    .line 416
    :cond_5
    if-nez v2, :cond_6

    if-eqz p2, :cond_6

    .line 417
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 419
    :cond_6
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watch.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 420
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 421
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_6

    .line 424
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method private showLog()V
    .locals 2

    .prologue
    .line 440
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$8;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$8;-><init>(Lcom/x4d/magisk/A11yCard;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 479
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 480
    return-void
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .prologue
    .line 114
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 117
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    if-eqz p4, :cond_0

    .line 119
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 121
    :cond_0
    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 125
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/A11yCard$1;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/A11yCard$1;-><init>(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 130
    return-void
.end method

.method public static visible(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 89
    const-string v0, "accessibility-watchdog.sh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/x4d/magisk/ScriptRunner;->visible(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static watched()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 377
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 378
    sget-object v2, Lcom/x4d/magisk/A11yCard;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 379
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->readLines()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 380
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 381
    const-string v4, "#"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 384
    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->entry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 385
    if-eqz v0, :cond_0

    .line 386
    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->pkgOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 389
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 390
    return-object v1
.end method
