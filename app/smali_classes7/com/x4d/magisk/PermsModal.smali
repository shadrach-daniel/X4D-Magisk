.class public final Lcom/x4d/magisk/PermsModal;
.super Ljava/lang/Object;
.source "PermsModal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/x4d/magisk/PermsModal$Item;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x37a9

.field private static final DIM:I = -0x66000001

.field private static final GREEN:I = -0xad0030


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1}, Lcom/x4d/magisk/PermsModal;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1, p2}, Lcom/x4d/magisk/PermsModal;->open(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0, p1}, Lcom/x4d/magisk/PermsModal;->autoGrant(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static autoGrant(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .prologue
    .line 186
    const-string v0, "Granting what the shell can grant\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 187
    new-instance v0, Lcom/x4d/magisk/PermsModal$1;

    invoke-direct {v0, p0, p1}, Lcom/x4d/magisk/PermsModal$1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 213
    invoke-virtual {v0}, Lcom/x4d/magisk/PermsModal$1;->start()V

    .line 214
    return-void
.end method

.method private static details(Landroid/app/Activity;)Landroid/content/Intent;
    .locals 1

    .prologue
    .line 152
    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private static files(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 63
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    .line 66
    :cond_0
    :goto_0
    return v0

    .line 64
    :cond_1
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 65
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 14

    .prologue
    const/4 v13, -0x1

    const v5, -0x66000001

    const/high16 v12, 0x41400000    # 12.0f

    const/4 v11, 0x1

    const/4 v2, 0x0

    .line 217
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 218
    new-instance v6, Lcom/x4d/magisk/PermsModal$2;

    invoke-direct {v6, p0, p1}, Lcom/x4d/magisk/PermsModal$2;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 221
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->missing(Landroid/content/Context;)I

    move-result v3

    .line 222
    if-nez v3, :cond_0

    const-string v0, "All permissions allowed"

    move-object v1, v0

    :goto_0
    const/high16 v4, 0x41980000    # 19.0f

    .line 223
    if-nez v3, :cond_2

    const v0, -0xad0030

    .line 222
    :goto_1
    invoke-static {p0, v1, v4, v0, v11}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 224
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    const-string v0, "Tap a row to open its setting on your phone. This list updates when you come back."

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p0, v0, v1, v5, v2}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 226
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v12}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->items(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    move v1, v2

    .line 229
    :goto_2
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_9

    .line 230
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/PermsModal$Item;

    .line 231
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    const/16 v3, 0x10

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 233
    invoke-static {p0, v12}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v12}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v10}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v3, v4, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 234
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 235
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 236
    iget-boolean v3, v0, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    if-eqz v3, :cond_3

    const v3, 0x1a54d8b0

    :goto_3
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 237
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    iget-boolean v3, v0, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    if-eqz v3, :cond_5

    const-string v3, "\u2713"

    :goto_4
    const/high16 v9, 0x41900000    # 18.0f

    iget-boolean v4, v0, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    if-eqz v4, :cond_7

    const v4, -0xad0030

    :goto_5
    invoke-static {p0, v3, v9, v4, v11}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 239
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 240
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41e00000    # 28.0f

    invoke-static {p0, v9}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 243
    iget-object v4, v0, Lcom/x4d/magisk/PermsModal$Item;->title:Ljava/lang/String;

    const/high16 v9, 0x41700000    # 15.0f

    invoke-static {p0, v4, v9, v13, v11}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    iget-object v4, v0, Lcom/x4d/magisk/PermsModal$Item;->sub:Ljava/lang/String;

    invoke-static {p0, v4, v12, v5, v2}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 246
    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {p0, v9}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {p0, v10}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v9, v2, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 247
    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    const-string v3, "\u203a"

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v3, v4, v5, v2}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    new-instance v3, Lcom/x4d/magisk/PermsModal$3;

    invoke-direct {v3, p0, v0, v6}, Lcom/x4d/magisk/PermsModal$3;-><init>(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 253
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 254
    invoke-virtual {p1, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_2

    .line 222
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v3, v11, :cond_1

    const-string v0, " permission needs you"

    :goto_6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto/16 :goto_0

    :cond_1
    const-string v0, " permissions need you"

    goto :goto_6

    .line 223
    :cond_2
    const/16 v0, -0x37a9

    goto/16 :goto_1

    .line 236
    :cond_3
    iget-boolean v3, v0, Lcom/x4d/magisk/PermsModal$Item;->optional:Z

    if-eqz v3, :cond_4

    const v3, 0x14ffffff

    goto/16 :goto_3

    :cond_4
    const v3, 0x26ffc857

    goto/16 :goto_3

    .line 238
    :cond_5
    iget-boolean v3, v0, Lcom/x4d/magisk/PermsModal$Item;->optional:Z

    if-eqz v3, :cond_6

    const-string v3, "\u2013"

    goto/16 :goto_4

    :cond_6
    const-string v3, "!"

    goto/16 :goto_4

    :cond_7
    iget-boolean v4, v0, Lcom/x4d/magisk/PermsModal$Item;->optional:Z

    if-eqz v4, :cond_8

    move v4, v5

    goto/16 :goto_5

    :cond_8
    const/16 v4, -0x37a9

    goto/16 :goto_5

    .line 256
    :cond_9
    const-string v0, "Grant automatically (Shizuku, root or LADB)"

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v0, v1, v13, v11}, Lcom/x4d/magisk/PermsModal;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 257
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 258
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 259
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 260
    const v3, -0xb21c01

    const/16 v4, 0x5a

    invoke-static {v3, v4}, Lcom/x4d/magisk/UI;->alpha(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 261
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 262
    new-instance v1, Lcom/x4d/magisk/PermsModal$4;

    invoke-direct {v1, p0, v6}, Lcom/x4d/magisk/PermsModal$4;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 266
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 267
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    return-void
.end method

.method private static go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 137
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    :goto_0
    return-void

    .line 138
    :catch_0
    move-exception v0

    .line 140
    :try_start_1
    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 141
    :catch_1
    move-exception v0

    .line 142
    const-string v0, "Could not open that setting."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private static items(Landroid/content/Context;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/PermsModal$Item;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v9, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 79
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 80
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->requested(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v8

    .line 81
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "usage"

    const-string v2, "Usage access"

    const-string v3, "Sees which app is on screen so the watchdog knows your game"

    invoke-static {p0}, Lcom/x4d/magisk/Caps;->usage(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    const-string v0, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "overlay"

    const-string v2, "Display over other apps"

    const-string v3, "Needed for the Stats overlay"

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_0
    const-string v0, "android.permission.WRITE_SETTINGS"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 86
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "write"

    const-string v2, "Modify system settings"

    const-string v3, "Lets tweaks and refresh rate change system values"

    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_1
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "notif"

    const-string v2, "Notifications"

    const-string v3, "Shows the watchdog notification"

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->notifs(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "battery"

    const-string v2, "Battery: unrestricted"

    const-string v3, "Stops Android from putting the watchdog to sleep"

    invoke-static {p0}, Lcom/x4d/magisk/Caps;->battery(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    const-string v0, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 91
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "secure"

    const-string v2, "Secure settings"

    const-string v3, "Granted once through Shizuku, root or LADB. No phone screen for this one"

    invoke-static {p0}, Lcom/x4d/magisk/Caps;->secure(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    :cond_2
    const-string v0, "android.permission.DUMP"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 94
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "dump"

    const-string v2, "System info (DUMP)"

    const-string v3, "Reads FPS and system state. Granted through Shizuku, root or LADB"

    const-string v4, "android.permission.DUMP"

    invoke-virtual {p0, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_6

    move v4, v6

    :goto_0
    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_3
    const-string v0, "android.permission.MANAGE_EXTERNAL_STORAGE"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 97
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "files"

    const-string v2, "All files access"

    const-string v3, "Needed to clean junk files"

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->files(Landroid/content/Context;)Z

    move-result v4

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    :cond_4
    const-string v0, "android.permission.REQUEST_INSTALL_PACKAGES"

    invoke-interface {v8, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 101
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    .line 102
    :goto_1
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "install"

    const-string v2, "Install unknown apps"

    const-string v3, "Needed to install modules and updates"

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    :cond_5
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v4

    .line 105
    new-instance v0, Lcom/x4d/magisk/PermsModal$Item;

    const-string v1, "shizuku"

    const-string v2, "Shizuku, root or LADB"

    .line 106
    if-ne v4, v9, :cond_7

    const-string v3, "Connected"

    :goto_2
    if-ne v4, v9, :cond_9

    move v4, v6

    :goto_3
    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/PermsModal$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 105
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    return-object v7

    :cond_6
    move v4, v5

    .line 94
    goto :goto_0

    .line 101
    :catch_0
    move-exception v0

    move v4, v5

    goto :goto_1

    .line 106
    :cond_7
    if-ne v4, v6, :cond_8

    const-string v3, "Shizuku is running, tap to allow this app"

    goto :goto_2

    :cond_8
    const-string v3, "Not connected. Optional once everything above is granted"

    goto :goto_2

    :cond_9
    move v4, v5

    goto :goto_3
.end method

.method public static label(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 122
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->missing(Landroid/content/Context;)I

    move-result v0

    .line 123
    if-nez v0, :cond_0

    const-string v0, "Permissions ready"

    :goto_0
    return-object v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Review permissions \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to allow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static missing(Landroid/content/Context;)I
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 112
    .line 114
    :try_start_0
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->items(Landroid/content/Context;)Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    move v2, v0

    move v1, v0

    .line 115
    :goto_0
    :try_start_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/PermsModal$Item;

    iget-boolean v0, v0, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    if-nez v0, :cond_1

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/PermsModal$Item;

    iget-boolean v0, v0, Lcom/x4d/magisk/PermsModal$Item;->optional:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v0, :cond_1

    add-int/lit8 v0, v1, 0x1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    move v1, v0

    goto :goto_0

    .line 116
    :catch_0
    move-exception v1

    move v1, v0

    .line 118
    :cond_0
    :goto_2
    return v1

    .line 116
    :catch_1
    move-exception v0

    goto :goto_2

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method private static notifs(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 72
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 74
    :goto_0
    return v0

    .line 73
    :catch_0
    move-exception v0

    .line 74
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static open(Landroid/app/Activity;Lcom/x4d/magisk/PermsModal$Item;Ljava/lang/Runnable;)V
    .locals 3

    .prologue
    .line 156
    iget-object v0, p1, Lcom/x4d/magisk/PermsModal$Item;->key:Ljava/lang/String;

    .line 157
    const-string v1, "usage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 158
    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    .line 182
    :goto_0
    return-void

    .line 159
    :cond_0
    const-string v1, "overlay"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 160
    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto :goto_0

    .line 161
    :cond_1
    const-string v1, "write"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 162
    const-string v0, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto :goto_0

    .line 163
    :cond_2
    const-string v1, "notif"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 164
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 165
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 166
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto :goto_0

    .line 167
    :cond_3
    const-string v1, "battery"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 168
    const-string v0, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto :goto_0

    .line 169
    :cond_4
    const-string v1, "files"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 170
    const-string v0, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto :goto_0

    .line 171
    :cond_5
    const-string v1, "install"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 172
    const-string v0, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 173
    :cond_6
    const-string v1, "shizuku"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 174
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->requestPermission()V

    goto/16 :goto_0

    :cond_7
    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->openShizuku(Landroid/content/Context;)Z

    goto/16 :goto_0

    .line 176
    :cond_8
    iget-boolean v0, p1, Lcom/x4d/magisk/PermsModal$Item;->ok:Z

    if-nez v0, :cond_9

    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    .line 177
    invoke-static {p0, p2}, Lcom/x4d/magisk/PermsModal;->autoGrant(Landroid/app/Activity;Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 179
    :cond_9
    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/PermsModal;->details(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/PermsModal;->go(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Intent;)V

    goto/16 :goto_0
.end method

.method private static pkgIntent(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .prologue
    .line 148
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    return-object v0
.end method

.method private static requested(Landroid/content/Context;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 50
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 52
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1000

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 53
    iget-object v0, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 54
    const/4 v0, 0x0

    :goto_0
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    :catch_0
    move-exception v0

    .line 58
    :cond_0
    return-object v1
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 4

    .prologue
    .line 272
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 273
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 274
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 275
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 276
    invoke-static {p0, v0}, Lcom/x4d/magisk/PermsModal;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 277
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 278
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 279
    new-instance v2, Landroid/app/AlertDialog$Builder;

    const v3, 0x10302d1

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 280
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Close"

    const/4 v3, 0x0

    .line 281
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 282
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 283
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 284
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/PermsModal$5;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/PermsModal$5;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    :goto_0
    return-void

    .line 289
    :catch_0
    move-exception v0

    .line 290
    const-string v0, "Could not open the permissions list."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private static tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 127
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 130
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    if-eqz p4, :cond_0

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 132
    :cond_0
    return-object v0
.end method
