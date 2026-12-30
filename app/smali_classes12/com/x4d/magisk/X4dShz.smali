.class public final Lcom/x4d/magisk/X4dShz;
.super Ljava/lang/Object;
.source "X4dShz.java"


# static fields
.field static final START:Ljava/lang/String; = "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5

    invoke-static {p0, p1}, Lcom/x4d/magisk/Auto;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 32
    :try_start_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    const-string v1, "Shizuku (built in)\nStart, allowed apps, rish terminal  \u203a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    .line 34
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 35
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 36
    const-string v2, "sans-serif-medium"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 37
    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 38
    invoke-static {p0, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 39
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v2, 0x41c00000    # 24.0f

    const v4, -0xad0030

    .line 40
    invoke-static {p0, v2, v4}, Lcom/x4d/magisk/UI;->card(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 41
    new-instance v2, Lcom/x4d/magisk/X4dShz$1;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/X4dShz$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 48
    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v2, v3, v3, v3, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 49
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static grant(Landroid/content/Context;)V
    .locals 2

    const-string v0, "pm grant "

    if-eqz p0, :cond_0

    .line 21
    :try_start_0
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 22
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result v1

    if-nez v1, :cond_0

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method static off(Landroid/content/Context;)Z
    .locals 2

    .line 66
    const-string v0, "ladb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "shizukuOff"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static onBoot(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/x4d/magisk/Auto;->boot(Landroid/content/Context;)V

    return-void
.end method

.method static start(Landroid/content/Context;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )"

    if-eqz v0, :cond_0

    .line 72
    invoke-static {v2}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    return v1

    .line 75
    :cond_0
    const-string v0, "ladb"

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "paired"

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 76
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 77
    invoke-static {v2}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;

    return v1

    :cond_1
    return v3
.end method
