.class public Lcom/x4d/magisk/X4dShizukuActivity;
.super Landroid/app/Activity;
.source "X4dShizukuActivity.java"


# static fields
.field private static final ALLOWED:I = 0x2

.field private static final DENIED:I = 0x4

.field private static final MASK:I = 0x6

.field private static final PERMISSION:Ljava/lang/String; = "moe.shizuku.manager.permission.API_V23"

.field private static final PICK:I = 0x1c86


# instance fields
.field private apps:Landroid/widget/LinearLayout;

.field private volatile busy:Z

.field private status:Landroid/widget/TextView;

.field private final tick:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private wasRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetui(Lcom/x4d/magisk/X4dShizukuActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcom/x4d/magisk/X4dShizukuActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mpresent(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->present(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreport(Lcom/x4d/magisk/X4dShizukuActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->report()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mservice(Lcom/x4d/magisk/X4dShizukuActivity;)Lmoe/shizuku/server/IShizukuService;
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->service()Lmoe/shizuku/server/IShizukuService;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowLog(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->showLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Lcom/x4d/magisk/X4dShizukuActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->stop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoast(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->ui:Landroid/os/Handler;

    .line 40
    new-instance v0, Lcom/x4d/magisk/X4dShizukuActivity$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/X4dShizukuActivity$1;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    iput-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 1

    .line 127
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private list(Z)V
    .locals 12

    .line 165
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/16 v0, 0xd

    if-nez p1, :cond_0

    .line 167
    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    const-string v1, "Start Shizuku to see and change allowed apps."

    invoke-direct {p0, v1, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 170
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 171
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v2, 0x1000

    .line 172
    invoke-virtual {p1, v2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catchall_0
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 173
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v4, :cond_1

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 174
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    const/16 v5, 0x2710

    if-lt v4, v5, :cond_1

    .line 175
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 177
    iget-object v5, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    .line 178
    iget-object v5, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v7, v5

    move v8, v6

    move v9, v8

    :goto_1
    if-ge v8, v7, :cond_3

    aget-object v10, v5, v8

    const-string v11, "moe.shizuku.manager.permission.API_V23"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    move v9, v6

    .line 182
    :cond_3
    :try_start_0
    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->service()Lmoe/shizuku/server/IShizukuService;

    move-result-object v5

    const/4 v7, 0x6

    invoke-interface {v5, v4, v7}, Lmoe/shizuku/server/IShizukuService;->getFlagsForUid(II)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v9, :cond_4

    if-eqz v5, :cond_1

    .line 188
    :cond_4
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    new-instance v7, Landroid/widget/Switch;

    invoke-direct {v7, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 190
    iget-object v8, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v8, p1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, -0x1

    .line 191
    invoke-virtual {v7, v3}, Landroid/widget/Switch;->setTextColor(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 192
    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v7, v6, v8, v6, v3}, Landroid/widget/Switch;->setPadding(IIII)V

    and-int/lit8 v5, v5, 0x2

    const/4 v3, 0x1

    if-eqz v5, :cond_5

    move v6, v3

    .line 193
    :cond_5
    invoke-virtual {v7, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 194
    invoke-virtual {v7, v3}, Landroid/widget/Switch;->setFilterTouchesWhenObscured(Z)V

    .line 195
    new-instance v3, Lcom/x4d/magisk/X4dShizukuActivity$7;

    invoke-direct {v3, p0, v4}, Lcom/x4d/magisk/X4dShizukuActivity$7;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 205
    iget-object v3, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 207
    :cond_6
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    const-string v1, "No app has asked for Shizuku yet."

    invoke-direct {p0, v1, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method private prefOff(Z)V
    .locals 2

    .line 211
    const-string v0, "ladb"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "shizukuOff"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private present(Ljava/lang/String;)V
    .locals 3

    .line 312
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 313
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 314
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41300000    # 11.0f

    .line 315
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    .line 316
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 317
    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 318
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 319
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 321
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Shizuku log"

    .line 322
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 323
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$10;

    invoke-direct {v1, p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity$10;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;Ljava/lang/String;)V

    .line 324
    const-string p0, "Copy"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Close"

    const/4 v0, 0x0

    .line 332
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 333
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method private refresh()V
    .locals 8

    .line 142
    const-string v0, "Stopped"

    .line 0
    const-string v1, "Running ("

    const/4 v2, 0x0

    .line 144
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 146
    :try_start_1
    iget-object v4, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    invoke-static {}, Lrikka/shizuku/Shizuku;->getUid()I

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "root"

    goto :goto_0

    :cond_0
    const-string v5, "ADB"

    :goto_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->getVersion()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", API "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 147
    :cond_1
    iget-boolean v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->busy:Z

    if-nez v1, :cond_2

    .line 148
    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move v3, v2

    .line 151
    :catchall_1
    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    :cond_2
    :goto_1
    :try_start_2
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/X4dBridge;->realShizuku(Landroid/content/pm/PackageManager;Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 155
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    const-string v1, "\nThe original Shizuku app is still installed. Uninstall it, then tap Start."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    .line 158
    :catch_0
    iget-boolean v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->wasRunning:Z

    if-ne v3, v0, :cond_3

    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_4

    .line 159
    :cond_3
    iput-boolean v3, p0, Lcom/x4d/magisk/X4dShizukuActivity;->wasRunning:Z

    .line 160
    invoke-direct {p0, v3}, Lcom/x4d/magisk/X4dShizukuActivity;->list(Z)V

    :cond_4
    return-void
.end method

.method private report()Ljava/lang/String;
    .locals 12

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Android "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (API "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "), "

    .line 270
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\npaired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    const-string v1, "ladb"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/x4d/magisk/X4dShizukuActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "paired"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 272
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " ladbOff="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " shizukuOff="

    .line 273
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/x4d/magisk/X4dShz;->off(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 275
    :try_start_0
    const-string v4, "binder="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    .line 277
    const-string v5, "binder error: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 279
    :goto_0
    const-string v4, "--- apps that ask for Shizuku\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/16 v5, 0x1000

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v2

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/PackageInfo;

    .line 282
    iget-object v7, v6, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v7, :cond_0

    iget-object v7, v6, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 283
    iget-object v7, v6, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v8, v7

    move v9, v2

    :goto_2
    if-ge v9, v8, :cond_0

    aget-object v10, v7, v9

    .line 284
    const-string v11, "moe.shizuku.manager.permission.API_V23"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 285
    iget-object v6, v6, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    if-nez v5, :cond_3

    .line 291
    const-string p0, "(none)\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v2, "D=/data/local/tmp/x4d$(id -u); id; echo pid=$(pidof shizuku_server); ls -l $D; echo \'--- server.log\'; tail -n 60 $D/server.log; P=$(pidof shizuku_server); echo \'--- server\'; [ -n \"$P\" ] && logcat -d --pid=$P 2>/dev/null | tail -n 200; echo \'--- clients\'; logcat -d -t 4000 2>/dev/null | grep -E \'ShizukuProvider|ShizukuApplication|AndroidRuntime|X4dShizuku|ShizukuAsk|process is bad\' | grep -v adbd | tail -n 60"

    if-eqz p0, :cond_4

    .line 297
    :try_start_2
    const-string p0, "via root\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/x4d/magisk/RootShell;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    .line 298
    invoke-static {}, Lcom/x4d/magisk/ConnCard;->ladbOff()Z

    move-result p0

    if-nez p0, :cond_5

    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 299
    const-string p0, "via local ADB\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/x4d/magisk/Adb;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 300
    :cond_5
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 301
    const-string p0, "via Shizuku\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 303
    :cond_6
    const-string p0, "No shell available: no root and local ADB is not connected.\nADB says: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/x4d/magisk/Adb;->last:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    .line 306
    const-string v1, "Could not collect: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 308
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private service()Lmoe/shizuku/server/IShizukuService;
    .locals 0

    .line 138
    invoke-static {}, Lrikka/shizuku/Shizuku;->getBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lmoe/shizuku/server/IShizukuService$Stub;->asInterface(Landroid/os/IBinder;)Lmoe/shizuku/server/IShizukuService;

    move-result-object p0

    return-object p0
.end method

.method private showLog()V
    .locals 1

    .line 252
    const-string v0, "Collecting..."

    invoke-direct {p0, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->toast(Ljava/lang/String;)V

    .line 253
    new-instance v0, Lcom/x4d/magisk/X4dShizukuActivity$9;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/X4dShizukuActivity$9;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    .line 264
    invoke-virtual {v0}, Lcom/x4d/magisk/X4dShizukuActivity$9;->start()V

    return-void
.end method

.method private start()V
    .locals 2

    .line 215
    iget-boolean v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 216
    iput-boolean v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->busy:Z

    const/4 v0, 0x0

    .line 217
    invoke-direct {p0, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->prefOff(Z)V

    .line 218
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    const-string v1, "Starting..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    new-instance v0, Lcom/x4d/magisk/X4dShizukuActivity$8;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/X4dShizukuActivity$8;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    .line 239
    invoke-virtual {v0}, Lcom/x4d/magisk/X4dShizukuActivity$8;->start()V

    return-void
.end method

.method private stop()V
    .locals 1

    const/4 v0, 0x1

    .line 243
    invoke-direct {p0, v0}, Lcom/x4d/magisk/X4dShizukuActivity;->prefOff(Z)V

    .line 245
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->service()Lmoe/shizuku/server/IShizukuService;

    move-result-object p0

    invoke-interface {p0}, Lmoe/shizuku/server/IShizukuService;->exit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private text(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 118
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    .line 120
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    .line 121
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 122
    invoke-static {p0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p2, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 134
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    const/16 v0, 0x1c86

    if-ne p1, v0, :cond_6

    const/4 p1, -0x1

    if-ne p2, p1, :cond_6

    if-eqz p3, :cond_6

    .line 339
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 341
    :try_start_0
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 342
    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    .line 343
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string p2, "document_id"

    const-string v2, "_display_name"

    filled-new-array {p2, v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    const-string v0, "rish_shizuku.dex"

    const-string v1, "rish"

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    .line 346
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    .line 347
    invoke-interface {p2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 348
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 349
    :cond_1
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z

    goto :goto_0

    .line 352
    :cond_2
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 354
    :cond_3
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object p1

    move p2, v2

    :goto_1
    const/4 v0, 0x2

    if-ge p2, v0, :cond_5

    aget-object v0, p1, p2

    .line 355
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "application/octet-stream"

    invoke-static {v1, p3, v3, v0}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 356
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 357
    invoke-virtual {p0}, Lcom/x4d/magisk/X4dShizukuActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    const/high16 v3, 0x10000

    .line 358
    new-array v3, v3, [B

    .line 359
    :goto_2
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {v1, v3, v2, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2

    .line 360
    :cond_4
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 361
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 363
    :cond_5
    const-string p1, "Exported rish and rish_shizuku.dex"

    invoke-direct {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 365
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Export failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/x4d/magisk/X4dShizukuActivity;->toast(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 53
    invoke-static {p0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 54
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 55
    const-string v1, "Shizuku (built in)"

    const/16 v2, 0x16

    invoke-direct {p0, v1, v2}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    const-string v1, "Checking..."

    const/16 v2, 0xe

    invoke-direct {p0, v1, v2}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->status:Landroid/widget/TextView;

    .line 57
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dShizukuActivity$2;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    const-string v2, "Start"

    invoke-direct {p0, v2, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$3;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dShizukuActivity$3;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    const-string v2, "Stop"

    invoke-direct {p0, v2, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$4;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dShizukuActivity$4;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    const-string v2, "Pair local ADB"

    invoke-direct {p0, v2, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$5;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dShizukuActivity$5;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    const-string v2, "Show log"

    invoke-direct {p0, v2, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    new-instance v1, Lcom/x4d/magisk/X4dShizukuActivity$6;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/X4dShizukuActivity$6;-><init>(Lcom/x4d/magisk/X4dShizukuActivity;)V

    const-string v2, "Export rish files"

    invoke-direct {p0, v2, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->button(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Lcom/x4d/magisk/X4dBridge;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 92
    const-string v1, "rish: copy both files into your terminal app\'s home folder, then run  RISH_APPLICATION_ID=com.termux sh rish  (use your terminal\'s package name)."

    const/16 v2, 0xc

    invoke-direct {p0, v1, v2}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    const-string v1, "Allowed apps"

    const/16 v2, 0x12

    invoke-direct {p0, v1, v2}, Lcom/x4d/magisk/X4dShizukuActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    .line 95
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->apps:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    const v0, -0xf4f6f7

    .line 99
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 100
    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 101
    invoke-virtual {p0, v1}, Lcom/x4d/magisk/X4dShizukuActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/X4dShizukuActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 114
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 106
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->wasRunning:Z

    .line 108
    iget-object v0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lcom/x4d/magisk/X4dShizukuActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
