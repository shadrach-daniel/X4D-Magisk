.class public final Lcom/x4d/magisk/RishPanel;
.super Ljava/lang/Object;
.source "RishPanel.java"


# static fields
.field private static final HINTS:[Ljava/lang/String;

.field private static final TITLES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 22
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Ad blocker (Private DNS)"

    aput-object v1, v0, v3

    const-string v1, "Animation speed"

    aput-object v1, v0, v4

    const-string v1, "Data saver"

    aput-object v1, v0, v5

    const-string v1, "Wi-Fi and Bluetooth scanning"

    aput-object v1, v0, v6

    const-string v1, "Mobile data always active"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Dark mode"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Clear app caches"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Optimise apps"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/RishPanel;->TITLES:[Ljava/lang/String;

    .line 25
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Block many ads and trackers"

    aput-object v1, v0, v3

    const-string v1, "Faster or no animations"

    aput-object v1, v0, v4

    const-string v1, "Limit background data"

    aput-object v1, v0, v5

    const-string v1, "Stop scans while switched off"

    aput-object v1, v0, v6

    const-string v1, "Turn off to save battery on Wi-Fi"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "System theme"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Free up storage"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Can take several minutes"

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/RishPanel;->HINTS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;I)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->open(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->run(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(J)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->sleep(J)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->covers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->info(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->checklist(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->test(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->lists(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->combine(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0, p1}, Lcom/x4d/magisk/RishPanel;->applyDns(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->custom(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 21
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->resolves(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static ads(Landroid/app/Activity;)V
    .locals 4

    .prologue
    .line 112
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "private_dns_mode"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "private_dns_specifier"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 114
    const-string v2, "hostname"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Active: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 115
    :goto_0
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->vpnOn(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nA VPN is on and may bypass this"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    :cond_0
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Choose what to block"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Test if it\'s blocking"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "Other blocklists"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "Turn blocking off"

    aput-object v3, v1, v2

    .line 117
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/x4d/magisk/RishPanel$3;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/RishPanel$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 126
    return-void

    .line 114
    :cond_1
    const-string v0, "Not active"

    goto :goto_0
.end method

.method private static anim(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put global window_animation_scale "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && settings put global transition_animation_scale "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && settings put global animator_duration_scale "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static applyDns(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 257
    const-string v0, "dns"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 258
    const-string v0, "Applying\u2026"

    invoke-static {p0, v0}, Lcom/x4d/magisk/RishPanel;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 259
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "private_dns_mode"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 260
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "private_dns_specifier"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 261
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/x4d/magisk/RishPanel$9;

    invoke-direct {v3, p1, p0, v0, v1}, Lcom/x4d/magisk/RishPanel$9;-><init>(Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 294
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 295
    return-void
.end method

.method private static checklist(Landroid/app/Activity;)V
    .locals 9

    .prologue
    const/4 v8, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 129
    const/4 v0, 0x6

    new-array v4, v0, [Ljava/lang/String;

    const-string v0, "Ads and trackers"

    aput-object v0, v4, v1

    const-string v0, "Malware and phishing"

    aput-object v0, v4, v3

    const-string v0, "Adult content"

    aput-object v0, v4, v8

    const/4 v0, 0x3

    const-string v2, "Social media"

    aput-object v2, v4, v0

    const/4 v0, 0x4

    const-string v2, "Gambling sites"

    aput-object v2, v4, v0

    const/4 v0, 0x5

    const-string v2, "Extra tracking (strict)"

    aput-object v2, v4, v0

    .line 131
    array-length v0, v4

    new-array v5, v0, [Z

    move v0, v1

    .line 132
    :goto_0
    array-length v2, v5

    if-ge v0, v2, :cond_1

    const-string v2, "rish"

    invoke-virtual {p0, v2, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "b"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-ge v0, v8, :cond_0

    move v2, v3

    :goto_1
    invoke-interface {v6, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    aput-boolean v2, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    goto :goto_1

    .line 133
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Block"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/RishPanel$5;

    invoke-direct {v1, v5}, Lcom/x4d/magisk/RishPanel$5;-><init>([Z)V

    .line 134
    invoke-virtual {v0, v4, v5, v1}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 138
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Apply"

    new-instance v2, Lcom/x4d/magisk/RishPanel$4;

    invoke-direct {v2, v5, p0}, Lcom/x4d/magisk/RishPanel$4;-><init>([ZLandroid/app/Activity;)V

    .line 139
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 163
    return-void
.end method

.method private static choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 101
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/x4d/magisk/RishPanel;->TITLES:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/RishPanel$2;

    invoke-direct {v1, p0, p3}, Lcom/x4d/magisk/RishPanel$2;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 105
    return-void
.end method

.method private static combine(Landroid/app/Activity;)V
    .locals 3

    .prologue
    .line 194
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Build on HostuxDNS (30 lists, gambling, no account)"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Build on NextDNS (also social media, needs account)"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Enter my hostname"

    aput-object v2, v0, v1

    .line 196
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Tick your lists, copy the DoT hostname"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/x4d/magisk/RishPanel$7;

    invoke-direct {v2, p0}, Lcom/x4d/magisk/RishPanel$7;-><init>(Landroid/app/Activity;)V

    .line 197
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 212
    return-void
.end method

.method private static covers(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 166
    const-string v0, "family.dns.hostux.net"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ads, common trackers, adult content, gambling"

    .line 173
    :goto_0
    return-object v0

    .line 167
    :cond_0
    const-string v0, "strict.dns.hostux.net"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ads, trackers, extra tracking, threats"

    goto :goto_0

    .line 168
    :cond_1
    const-string v0, "p3.freedns.controld.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "social media, ads, trackers, malware"

    goto :goto_0

    .line 169
    :cond_2
    const-string v0, "family.freedns.controld.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "adult content, ads, trackers, malware"

    goto :goto_0

    .line 170
    :cond_3
    const-string v0, "family.cloudflare-dns.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "adult content, malware"

    goto :goto_0

    .line 171
    :cond_4
    const-string v0, "p2.freedns.controld.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "ads, trackers, malware"

    goto :goto_0

    .line 172
    :cond_5
    const-string v0, "p1.freedns.controld.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "malware"

    goto :goto_0

    .line 173
    :cond_6
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static custom(Landroid/app/Activity;)V
    .locals 4

    .prologue
    .line 215
    new-instance v0, Landroid/widget/EditText;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 216
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 217
    const-string v1, "abc123.dns.nextdns.io"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 218
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Private DNS hostname"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Apply"

    new-instance v3, Lcom/x4d/magisk/RishPanel$8;

    invoke-direct {v3, v0, p0}, Lcom/x4d/magisk/RishPanel$8;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    .line 219
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 226
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 227
    return-void
.end method

.method private static dns(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put global private_dns_specifier "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && settings put global private_dns_mode hostname"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static info(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 322
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 324
    :goto_0
    return-void

    .line 323
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0
.end method

.method private static lists(Landroid/app/Activity;)V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 177
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "AdGuard"

    aput-object v1, v0, v3

    const-string v1, "HaGeZi Light"

    aput-object v1, v0, v4

    const-string v1, "HaGeZi Pro"

    aput-object v1, v0, v5

    const-string v1, "HaGeZi Ultimate (strict)"

    aput-object v1, v0, v6

    const-string v1, "OISD Full"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "StevenBlack"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "GoodbyeAds"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Combine several lists"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Custom hostname\u2026"

    aput-object v2, v0, v1

    .line 179
    const/16 v1, 0x9

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "dns.adguard-dns.com"

    aput-object v2, v1, v3

    const-string v2, "x-hagezi-light.freedns.controld.com"

    aput-object v2, v1, v4

    const-string v2, "x-hagezi-pro.freedns.controld.com"

    aput-object v2, v1, v5

    const-string v2, "x-hagezi-ultimate.freedns.controld.com"

    aput-object v2, v1, v6

    const-string v2, "x-oisd.freedns.controld.com"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    const-string v3, "x-stevenblack.freedns.controld.com"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "x-goodbyeads.freedns.controld.com"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "nextdns"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const/4 v3, 0x0

    aput-object v3, v1, v2

    .line 183
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Blocklists (one at a time)"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/x4d/magisk/RishPanel$6;

    invoke-direct {v3, v1, p0}, Lcom/x4d/magisk/RishPanel$6;-><init>([Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 191
    return-void
.end method

.method private static open(Landroid/app/Activity;I)V
    .locals 7

    .prologue
    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v0, 0x0

    .line 65
    if-nez p1, :cond_0

    move v1, v0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 87
    :pswitch_0
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "Run now"

    aput-object v2, v1, v0

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "cmd package bg-dexopt-job"

    aput-object v3, v2, v0

    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    .line 89
    :goto_1
    return-void

    .line 65
    :cond_0
    add-int/lit8 v1, p1, 0x1

    goto :goto_0

    .line 66
    :pswitch_1
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->ads(Landroid/app/Activity;)V

    goto :goto_1

    .line 68
    :pswitch_2
    const/16 v1, 0x9

    new-array v2, v1, [Ljava/lang/String;

    const-string v1, "0"

    aput-object v1, v2, v0

    const-string v1, "0.25"

    aput-object v1, v2, v4

    const-string v1, "0.5"

    aput-object v1, v2, v3

    const/4 v1, 0x3

    const-string v3, "0.75"

    aput-object v3, v2, v1

    const/4 v1, 0x4

    const-string v3, "1"

    aput-object v3, v2, v1

    const/4 v1, 0x5

    const-string v3, "1.25"

    aput-object v3, v2, v1

    const/4 v1, 0x6

    const-string v3, "1.5"

    aput-object v3, v2, v1

    const/4 v1, 0x7

    const-string v3, "1.75"

    aput-object v3, v2, v1

    const/16 v1, 0x8

    const-string v3, "2"

    aput-object v3, v2, v1

    .line 69
    array-length v1, v2

    new-array v3, v1, [Ljava/lang/String;

    .line 70
    array-length v1, v2

    new-array v4, v1, [Ljava/lang/String;

    .line 71
    :goto_2
    array-length v1, v2

    if-ge v0, v1, :cond_3

    .line 72
    if-nez v0, :cond_1

    const-string v1, "Off"

    :goto_3
    aput-object v1, v3, v0

    .line 73
    aget-object v1, v2, v0

    invoke-static {v1}, Lcom/x4d/magisk/RishPanel;->anim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    .line 71
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 72
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v2, v0

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "x"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v1, v2, v0

    const-string v6, "1"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, " (normal)"

    :goto_4
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_2
    const-string v1, ""

    goto :goto_4

    .line 75
    :cond_3
    invoke-static {p0, p1, v3, v4}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 78
    :pswitch_3
    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "On"

    aput-object v2, v1, v0

    const-string v2, "Off"

    aput-object v2, v1, v4

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "cmd netpolicy set restrict-background true"

    aput-object v3, v2, v0

    const-string v0, "cmd netpolicy set restrict-background false"

    aput-object v0, v2, v4

    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 80
    :pswitch_4
    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "Disable scanning"

    aput-object v2, v1, v0

    const-string v2, "Allow scanning"

    aput-object v2, v1, v4

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "0"

    .line 81
    invoke-static {v3}, Lcom/x4d/magisk/RishPanel;->scan(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "1"

    invoke-static {v0}, Lcom/x4d/magisk/RishPanel;->scan(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v4

    .line 80
    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 82
    :pswitch_5
    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "Off (saves battery)"

    aput-object v2, v1, v0

    const-string v2, "On"

    aput-object v2, v1, v4

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "settings put global mobile_data_always_on 0"

    aput-object v3, v2, v0

    const-string v0, "settings put global mobile_data_always_on 1"

    aput-object v0, v2, v4

    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 84
    :pswitch_6
    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "On"

    aput-object v2, v1, v0

    const-string v2, "Off"

    aput-object v2, v1, v4

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "cmd uimode night yes"

    aput-object v3, v2, v0

    const-string v0, "cmd uimode night no"

    aput-object v0, v2, v4

    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 86
    :pswitch_7
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "Clear now"

    aput-object v2, v1, v0

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "pm trim-caches 999G"

    aput-object v3, v2, v0

    invoke-static {p0, p1, v1, v2}, Lcom/x4d/magisk/RishPanel;->choose(Landroid/app/Activity;I[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 65
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method private static resolves(Ljava/lang/String;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 240
    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 241
    invoke-virtual {v1}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    .line 243
    :cond_0
    :goto_0
    return v0

    .line 242
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static run(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 331
    const-string v0, "Running\u2026"

    invoke-static {p0, v0}, Lcom/x4d/magisk/RishPanel;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 332
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/RishPanel$11;

    invoke-direct {v1, p1, p0}, Lcom/x4d/magisk/RishPanel$11;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 352
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 353
    return-void
.end method

.method private static scan(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put global wifi_scan_always_enabled "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " && settings put global ble_scan_always_enabled "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 12

    .prologue
    const/4 v11, 0x1

    const/high16 v10, 0x41c00000    # 24.0f

    const/high16 v9, 0x41000000    # 8.0f

    .line 34
    invoke-static {p0}, Lcom/x4d/magisk/RishPanel;->theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;

    move-result-object v1

    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v2, v0, Landroid/util/DisplayMetrics;->density:F

    .line 36
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 38
    const/4 v0, 0x0

    :goto_0
    sget-object v4, Lcom/x4d/magisk/RishPanel;->TITLES:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_0

    .line 40
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    mul-float v5, v10, v2

    float-to-int v5, v5

    mul-float v6, v9, v2

    float-to-int v6, v6

    mul-float v7, v10, v2

    float-to-int v7, v7

    mul-float v8, v9, v2

    float-to-int v8, v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/x4d/magisk/RishPanel;->TITLES:[Ljava/lang/String;

    aget-object v7, v7, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  \u203a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 48
    sget-object v7, Lcom/x4d/magisk/RishPanel;->HINTS:[Ljava/lang/String;

    aget-object v7, v7, v0

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 50
    const v7, -0x66000001

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v5, Lcom/x4d/magisk/RishPanel$1;

    invoke-direct {v5, p0, v0}, Lcom/x4d/magisk/RishPanel$1;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 59
    :cond_0
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 61
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Rish tweaks"

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 62
    return-void
.end method

.method private static sleep(J)V
    .locals 2

    .prologue
    .line 249
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :goto_0
    return-void

    .line 250
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static test(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 298
    const-string v0, "Testing\u2026"

    invoke-static {p0, v0}, Lcom/x4d/magisk/RishPanel;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 299
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/RishPanel$10;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/RishPanel$10;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 318
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 319
    return-void
.end method

.method private static theme(Landroid/app/Activity;)Landroid/view/ContextThemeWrapper;
    .locals 2

    .prologue
    .line 30
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 327
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 328
    return-void
.end method

.method private static vpnOn(Landroid/app/Activity;)Z
    .locals 2

    .prologue
    .line 231
    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 232
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 234
    :goto_0
    return v0

    .line 233
    :catch_0
    move-exception v0

    .line 234
    const/4 v0, 0x0

    goto :goto_0
.end method
