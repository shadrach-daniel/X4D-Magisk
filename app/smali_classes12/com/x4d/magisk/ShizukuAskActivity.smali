.class public Lcom/x4d/magisk/ShizukuAskActivity;
.super Landroid/app/Activity;
.source "ShizukuAskActivity.java"


# instance fields
.field private answered:Z

.field private code:I

.field private dialog:Landroid/app/AlertDialog;

.field private pid:I

.field private tries:I

.field private final ui:Landroid/os/Handler;

.field private uid:I


# direct methods
.method static bridge synthetic -$$Nest$mreply(Lcom/x4d/magisk/ShizukuAskActivity;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/x4d/magisk/ShizukuAskActivity;->reply(ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwaitThenAsk(Lcom/x4d/magisk/ShizukuAskActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/x4d/magisk/ShizukuAskActivity;->waitThenAsk(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method private reply(ZZ)V
    .locals 3

    .line 85
    iget-boolean v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->answered:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->answered:Z

    .line 88
    :try_start_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 89
    const-string v2, "shizuku:request-permission-reply-allowed"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 90
    const-string p1, "shizuku:request-permission-reply-is-onetime"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 91
    iget p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->uid:I

    iget p2, p0, Lcom/x4d/magisk/ShizukuAskActivity;->pid:I

    iget v2, p0, Lcom/x4d/magisk/ShizukuAskActivity;->code:I

    invoke-static {p1, p2, v2, v1}, Lrikka/shizuku/Shizuku;->dispatchPermissionConfirmationResult(IIILandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 93
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Could not send the answer: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 95
    :goto_0
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->finish()V

    return-void
.end method

.method private waitThenAsk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    .line 36
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 37
    iget v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->tries:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->tries:I

    const/16 v2, 0x32

    if-le v0, v2, :cond_0

    .line 38
    const-string p1, "Shizuku server is not connected. Try again."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 39
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->finish()V

    return-void

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/ShizukuAskActivity$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/x4d/magisk/ShizukuAskActivity$1;-><init>(Lcom/x4d/magisk/ShizukuAskActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p0, 0x64

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 50
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Allow "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "?"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 51
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\nwants to run commands with ADB shell access through X4D."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 52
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/x4d/magisk/ShizukuAskActivity$5;

    invoke-direct {p2, p0}, Lcom/x4d/magisk/ShizukuAskActivity$5;-><init>(Lcom/x4d/magisk/ShizukuAskActivity;)V

    .line 53
    const-string v0, "Allow always"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/x4d/magisk/ShizukuAskActivity$4;

    invoke-direct {p2, p0}, Lcom/x4d/magisk/ShizukuAskActivity$4;-><init>(Lcom/x4d/magisk/ShizukuAskActivity;)V

    .line 59
    const-string v0, "Only this time"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/x4d/magisk/ShizukuAskActivity$3;

    invoke-direct {p2, p0}, Lcom/x4d/magisk/ShizukuAskActivity$3;-><init>(Lcom/x4d/magisk/ShizukuAskActivity;)V

    .line 65
    const-string v0, "Deny"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/x4d/magisk/ShizukuAskActivity$2;

    invoke-direct {p2, p0}, Lcom/x4d/magisk/ShizukuAskActivity$2;-><init>(Lcom/x4d/magisk/ShizukuAskActivity;)V

    .line 71
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->dialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    .line 78
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 79
    iget-object p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 80
    iget-object p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->dialog:Landroid/app/AlertDialog;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setFilterTouchesWhenObscured(Z)V

    .line 81
    iget-object p0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->dialog:Landroid/app/AlertDialog;

    const/4 p1, -0x3

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setFilterTouchesWhenObscured(Z)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "uid"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->uid:I

    .line 24
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pid"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->pid:I

    .line 25
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "requestCode"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/x4d/magisk/ShizukuAskActivity;->code:I

    .line 26
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "applicationInfo"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 27
    iget v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->uid:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->pid:I

    if-ltz v0, :cond_0

    if-eqz p1, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/x4d/magisk/ShizukuAskActivity;->waitThenAsk(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 28
    :cond_0
    invoke-virtual {p0}, Lcom/x4d/magisk/ShizukuAskActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 101
    iget-object v0, p0, Lcom/x4d/magisk/ShizukuAskActivity;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 102
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
