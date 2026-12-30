.class Lcom/x4d/magisk/RishPanel$7;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->combine(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 197
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    .line 200
    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$7;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$800(Landroid/app/Activity;)V

    .line 210
    :goto_0
    return-void

    .line 204
    :cond_0
    if-nez p2, :cond_1

    const-string v0, "https://dns.hostux.net/en/profiles.html#profile-sources"

    .line 206
    :goto_1
    :try_start_0
    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$7;->val$a:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 207
    :catch_0
    move-exception v0

    .line 208
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$7;->val$a:Landroid/app/Activity;

    const-string v1, "Couldn\'t open the browser"

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$600(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 204
    :cond_1
    const-string v0, "https://my.nextdns.io"

    goto :goto_1
.end method
