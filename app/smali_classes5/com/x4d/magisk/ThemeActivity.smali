.class public Lcom/x4d/magisk/ThemeActivity;
.super Landroid/app/Activity;
.source "ThemeActivity.java"


# instance fields
.field private adapt:I

.field private alpha:I

.field private custom:Landroid/widget/LinearLayout;

.field private label:Landroid/widget/TextView;

.field private mode:I

.field private final opts:[Landroid/widget/TextView;

.field private preview:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 14
    const/4 v0, 0x5

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->opts:[Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/ThemeActivity;)I
    .locals 1

    .prologue
    .line 9
    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    return v0
.end method

.method static synthetic access$002(Lcom/x4d/magisk/ThemeActivity;I)I
    .locals 0

    .prologue
    .line 9
    iput p1, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    return p1
.end method

.method static synthetic access$100(Lcom/x4d/magisk/ThemeActivity;)V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Lcom/x4d/magisk/ThemeActivity;->show()V

    return-void
.end method

.method static synthetic access$200(Lcom/x4d/magisk/ThemeActivity;)I
    .locals 1

    .prologue
    .line 9
    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->adapt:I

    return v0
.end method

.method static synthetic access$202(Lcom/x4d/magisk/ThemeActivity;I)I
    .locals 0

    .prologue
    .line 9
    iput p1, p0, Lcom/x4d/magisk/ThemeActivity;->adapt:I

    return p1
.end method

.method static synthetic access$300(Lcom/x4d/magisk/ThemeActivity;)I
    .locals 1

    .prologue
    .line 9
    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    return v0
.end method

.method static synthetic access$302(Lcom/x4d/magisk/ThemeActivity;I)I
    .locals 0

    .prologue
    .line 9
    iput p1, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    return p1
.end method

.method static synthetic access$400(Lcom/x4d/magisk/ThemeActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 9
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$500(Lcom/x4d/magisk/ThemeActivity;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 9
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    return-object v0
.end method

.method private show()V
    .locals 7

    .prologue
    const/4 v6, 0x3

    const/4 v1, 0x0

    .line 17
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->accent(Landroid/content/Context;)I

    move-result v3

    move v2, v1

    .line 18
    :goto_0
    const/4 v0, 0x5

    if-ge v2, v0, :cond_1

    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->opts:[Landroid/widget/TextView;

    aget-object v4, v0, v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    if-ne v2, v0, :cond_0

    const-string v0, "\u25cf  "

    :goto_1
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v5, Lcom/x4d/magisk/Theme;->NAMES:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    goto :goto_1

    .line 19
    :cond_1
    iget-object v2, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    if-lt v0, v6, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 20
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wallpaper opacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 22
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    const/16 v1, 0x320

    invoke-static {p0, v1}, Lcom/x4d/magisk/Theme;->load(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 23
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    iget v1, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 24
    iget-object v1, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    if-ne v0, v6, :cond_3

    const/4 v0, -0x1

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 25
    return-void

    .line 19
    :cond_2
    const/16 v0, 0x8

    goto :goto_2

    .line 24
    :cond_3
    const v0, -0xefefec

    goto :goto_3
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .prologue
    .line 97
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-nez p3, :cond_1

    .line 110
    :cond_0
    :goto_0
    return-void

    .line 99
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/x4d/magisk/ThemeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 100
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-static {p0}, Lcom/x4d/magisk/Theme;->wall(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 101
    const/16 v2, 0x4000

    new-array v2, v2, [B

    .line 103
    :goto_1
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 106
    :catch_0
    move-exception v0

    .line 107
    const-string v0, "Could not load that image"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 109
    :goto_2
    invoke-direct {p0}, Lcom/x4d/magisk/ThemeActivity;->show()V

    goto :goto_0

    .line 104
    :cond_2
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 105
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .prologue
    const/4 v9, -0x2

    const/4 v1, 0x1

    const/4 v8, -0x1

    const/4 v2, 0x0

    .line 27
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    if-eqz p1, :cond_0

    const-string v0, "m"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    .line 29
    if-eqz p1, :cond_1

    const-string v0, "a"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    .line 30
    if-eqz p1, :cond_2

    const-string v0, "c"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    :goto_2
    iput v0, p0, Lcom/x4d/magisk/ThemeActivity;->adapt:I

    .line 31
    invoke-static {p0}, Lcom/x4d/magisk/Glass;->screen(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 32
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    move v0, v2

    .line 33
    :goto_3
    const/4 v5, 0x5

    if-ge v0, v5, :cond_3

    .line 35
    iget-object v5, p0, Lcom/x4d/magisk/ThemeActivity;->opts:[Landroid/widget/TextView;

    sget-object v6, Lcom/x4d/magisk/Theme;->NAMES:[Ljava/lang/String;

    aget-object v6, v6, v0

    new-instance v7, Lcom/x4d/magisk/ThemeActivity$1;

    invoke-direct {v7, p0, v0}, Lcom/x4d/magisk/ThemeActivity$1;-><init>(Lcom/x4d/magisk/ThemeActivity;I)V

    invoke-static {p0, v3, v6, v7}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v5, v0

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 28
    :cond_0
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->mode(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 29
    :cond_1
    const-string v0, "wallAlpha"

    const/16 v3, 0x32

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    goto :goto_1

    .line 30
    :cond_2
    const-string v0, "adapt"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    goto :goto_2

    .line 39
    :cond_3
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    .line 40
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 41
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    .line 43
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 44
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x435c0000    # 220.0f

    invoke-static {p0, v5}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v0, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 45
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 46
    iget-object v5, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/x4d/magisk/ThemeActivity;->preview:Landroid/widget/ImageView;

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    const-string v5, "Choose wallpaper"

    new-instance v6, Lcom/x4d/magisk/ThemeActivity$2;

    invoke-direct {v6, p0}, Lcom/x4d/magisk/ThemeActivity$2;-><init>(Lcom/x4d/magisk/ThemeActivity;)V

    invoke-static {p0, v0, v5, v6}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 53
    new-instance v5, Landroid/widget/Switch;

    invoke-direct {v5, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 54
    const-string v0, "Match UI colors to wallpaper (off keeps stock colors)"

    invoke-virtual {v5, v0}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 55
    invoke-virtual {v5, v8}, Landroid/widget/Switch;->setTextColor(I)V

    .line 56
    iget v0, p0, Lcom/x4d/magisk/ThemeActivity;->adapt:I

    if-ne v0, v1, :cond_4

    move v0, v1

    :goto_4
    invoke-virtual {v5, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 57
    new-instance v0, Lcom/x4d/magisk/ThemeActivity$3;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/ThemeActivity$3;-><init>(Lcom/x4d/magisk/ThemeActivity;)V

    invoke-virtual {v5, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 60
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    const v1, -0xad0030

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Glass;->card(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/x4d/magisk/GlassLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v1}, Lcom/x4d/magisk/GlassLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    .line 62
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    div-int/lit8 v1, v4, 0x2

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 63
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/ThemeActivity;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 65
    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 66
    iget v1, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 67
    new-instance v1, Lcom/x4d/magisk/ThemeActivity$4;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ThemeActivity$4;-><init>(Lcom/x4d/magisk/ThemeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 76
    iget-object v1, p0, Lcom/x4d/magisk/ThemeActivity;->custom:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    const-string v0, "Apply"

    new-instance v1, Lcom/x4d/magisk/ThemeActivity$5;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/ThemeActivity$5;-><init>(Lcom/x4d/magisk/ThemeActivity;)V

    invoke-static {p0, v3, v0, v1}, Lcom/x4d/magisk/Glass;->button(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 87
    invoke-static {p0}, Lcom/x4d/magisk/Theme;->apply(Landroid/app/Activity;)V

    .line 88
    invoke-direct {p0}, Lcom/x4d/magisk/ThemeActivity;->show()V

    .line 89
    return-void

    :cond_4
    move v0, v2

    .line 56
    goto :goto_4
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 91
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 92
    const-string v0, "m"

    iget v1, p0, Lcom/x4d/magisk/ThemeActivity;->mode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 93
    const-string v0, "a"

    iget v1, p0, Lcom/x4d/magisk/ThemeActivity;->alpha:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 94
    const-string v0, "c"

    iget v1, p0, Lcom/x4d/magisk/ThemeActivity;->adapt:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 95
    return-void
.end method
