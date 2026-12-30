.class Lcom/x4d/magisk/Perms$1;
.super Ljava/lang/Thread;
.source "Perms.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Perms;->restore(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$wanted:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 68
    iput-object p1, p0, Lcom/x4d/magisk/Perms$1;->val$wanted:Ljava/lang/String;

    iput-object p2, p0, Lcom/x4d/magisk/Perms$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v4, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 70
    const/4 v0, 0x0

    .line 72
    :try_start_0
    invoke-static {}, Lcom/x4d/magisk/RootShell;->probeBlocking()Z

    .line 73
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    if-eq v3, v4, :cond_0

    .line 74
    :try_start_1
    invoke-static {}, Lcom/x4d/magisk/Adb;->connect()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 76
    :cond_0
    :goto_0
    :try_start_2
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v3

    if-ne v3, v4, :cond_5

    .line 77
    iget-object v0, p0, Lcom/x4d/magisk/Perms$1;->val$wanted:Ljava/lang/String;

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    iget-object v0, p0, Lcom/x4d/magisk/Perms$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/Perms;->access$000(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 80
    iget-object v0, p0, Lcom/x4d/magisk/Perms$1;->val$wanted:Ljava/lang/String;

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_1
    if-ge v0, v5, :cond_1

    aget-object v6, v4, v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    and-int/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 81
    :cond_1
    if-eqz v2, :cond_4

    .line 82
    iget-object v0, p0, Lcom/x4d/magisk/Perms$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/Perms;->access$100(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "cmds"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 83
    const-string v0, "Permissions restored."
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 94
    :cond_2
    :goto_2
    invoke-static {v1}, Lcom/x4d/magisk/Perms;->access$302(Z)Z

    .line 96
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/x4d/magisk/Perms$1;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/x4d/magisk/Perms$1$1;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/Perms$1$1;-><init>(Lcom/x4d/magisk/Perms$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 99
    :cond_3
    return-void

    .line 85
    :cond_4
    :try_start_3
    const/4 v0, 0x0

    goto :goto_2

    .line 87
    :cond_5
    invoke-static {}, Lcom/x4d/magisk/Perms;->access$200()Z

    move-result v2

    if-nez v2, :cond_2

    .line 88
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/x4d/magisk/Perms;->access$202(Z)Z

    .line 89
    const-string v0, "To restore permissions, turn on Wireless debugging and tap Reconnect."
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    .line 91
    :catch_0
    move-exception v0

    .line 92
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Permissions not restored yet: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 74
    :catch_1
    move-exception v3

    goto/16 :goto_0
.end method
