.class Lcom/x4d/magisk/RishPanel$4;
.super Ljava/lang/Object;
.source "RishPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/RishPanel;->checklist(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$c:[Z


# direct methods
.method constructor <init>([ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 139
    iput-object p1, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    iput-object p2, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 142
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    aget-boolean v3, v0, v1

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    aget-boolean v4, v0, v2

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    const/4 v5, 0x2

    aget-boolean v5, v0, v5

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    const/4 v6, 0x3

    aget-boolean v6, v0, v6

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    const/4 v7, 0x4

    aget-boolean v7, v0, v7

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    const/4 v8, 0x5

    aget-boolean v8, v0, v8

    .line 143
    const/4 v0, 0x0

    .line 144
    if-nez v3, :cond_2

    if-nez v4, :cond_2

    if-nez v5, :cond_2

    if-nez v6, :cond_2

    if-nez v7, :cond_2

    if-nez v8, :cond_2

    .line 145
    :goto_0
    if-eqz v6, :cond_0

    if-nez v5, :cond_1

    if-nez v7, :cond_1

    if-nez v8, :cond_1

    :cond_0
    if-eqz v8, :cond_3

    if-nez v5, :cond_1

    if-eqz v7, :cond_3

    .line 146
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->access$500(Landroid/app/Activity;)V

    .line 147
    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    const-string v1, "No ready preset has that mix. Build your own."

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$600(Landroid/app/Activity;Ljava/lang/String;)V

    .line 161
    :goto_1
    return-void

    :cond_2
    move v2, v1

    .line 144
    goto :goto_0

    .line 149
    :cond_3
    if-eqz v7, :cond_5

    const-string v0, "family.dns.hostux.net"

    .line 156
    :cond_4
    :goto_2
    iget-object v3, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    const-string v4, "rish"

    invoke-virtual {v3, v4, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 157
    :goto_3
    iget-object v4, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    array-length v4, v4

    if-ge v1, v4, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/x4d/magisk/RishPanel$4;->val$c:[Z

    aget-boolean v5, v5, v1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 150
    :cond_5
    if-eqz v8, :cond_6

    const-string v0, "strict.dns.hostux.net"

    goto :goto_2

    .line 151
    :cond_6
    if-eqz v6, :cond_7

    const-string v0, "p3.freedns.controld.com"

    goto :goto_2

    .line 152
    :cond_7
    if-eqz v5, :cond_8

    if-eqz v3, :cond_8

    const-string v0, "family.freedns.controld.com"

    goto :goto_2

    .line 153
    :cond_8
    if-eqz v5, :cond_9

    const-string v0, "family.cloudflare-dns.com"

    goto :goto_2

    .line 154
    :cond_9
    if-eqz v3, :cond_a

    const-string v0, "p2.freedns.controld.com"

    goto :goto_2

    .line 155
    :cond_a
    if-eqz v4, :cond_4

    const-string v0, "p1.freedns.controld.com"

    goto :goto_2

    .line 158
    :cond_b
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 159
    if-eqz v2, :cond_c

    iget-object v0, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    const-string v1, "settings put global private_dns_mode opportunistic"

    invoke-static {v0, v1}, Lcom/x4d/magisk/RishPanel;->access$100(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    .line 160
    :cond_c
    iget-object v1, p0, Lcom/x4d/magisk/RishPanel$4;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/x4d/magisk/RishPanel;->access$700(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1
.end method
