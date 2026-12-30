.class final Lcom/x4d/magisk/A11yCard$Picker;
.super Ljava/lang/Object;
.source "A11yCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/A11yCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Picker"
.end annotation


# instance fields
.field private dlg:Landroid/app/AlertDialog;

.field private rows:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lcom/x4d/magisk/A11yCard;


# direct methods
.method private constructor <init>(Lcom/x4d/magisk/A11yCard;)V
    .locals 0

    .prologue
    .line 491
    iput-object p1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/x4d/magisk/A11yCard;Lcom/x4d/magisk/A11yCard$1;)V
    .locals 0

    .prologue
    .line 491
    invoke-direct {p0, p1}, Lcom/x4d/magisk/A11yCard$Picker;-><init>(Lcom/x4d/magisk/A11yCard;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/app/AlertDialog;
    .locals 1

    .prologue
    .line 491
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->dlg:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/x4d/magisk/A11yCard$Picker;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 491
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    return-object v0
.end method


# virtual methods
.method addRow(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .prologue
    const/high16 v6, 0x41100000    # 9.0f

    const/high16 v4, 0x41000000    # 8.0f

    const/4 v5, 0x1

    .line 736
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 737
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 738
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1, v4}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v1

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v4}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 739
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x19000001

    invoke-static {v1, p2, v2, v3, v5}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 740
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 741
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 742
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 743
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x66000001

    const/4 v4, 0x0

    invoke-static {v1, p3, v2, v3, v4}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 744
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 745
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 746
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 747
    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$8;

    invoke-direct {v1, p0, p1, p4}, Lcom/x4d/magisk/A11yCard$Picker$8;-><init>(Lcom/x4d/magisk/A11yCard$Picker;Landroid/app/AlertDialog;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 763
    return-object v0
.end method

.method fillAdd(Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/AlertDialog;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/A11yCard$Item;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 711
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 712
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 713
    const/16 v0, 0x2e

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {}, Lcom/x4d/magisk/A11yCard;->access$1600()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    const-string v0, "Use package name"

    invoke-virtual {p0, p1, v0, p4, p4}, Lcom/x4d/magisk/A11yCard$Picker;->addRow(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 716
    :cond_0
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->watched()Ljava/util/Set;

    move-result-object v4

    .line 718
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/A11yCard$Item;

    .line 719
    iget-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 722
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    iget-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 725
    :cond_2
    iget-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    iget-object v7, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    iget-object v0, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    invoke-virtual {p0, p1, v6, v7, v0}, Lcom/x4d/magisk/A11yCard$Picker;->addRow(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    add-int/lit8 v0, v1, 0x1

    const/16 v1, 0x96

    if-lt v0, v1, :cond_4

    .line 730
    :goto_1
    if-nez v0, :cond_3

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_3

    .line 731
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const-string v1, "No app matches."

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x66000001

    invoke-static {v0, v1, v3, v4, v2}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    :cond_3
    return-void

    :cond_4
    move v1, v0

    .line 729
    goto :goto_0

    :cond_5
    move v0, v1

    goto :goto_1
.end method

.method load()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/x4d/magisk/A11yCard$Item;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 547
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 548
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 549
    const-string v1, ""

    .line 551
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "enabled_accessibility_services"

    invoke-static {v0, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    move-result-object v0

    .line 552
    if-eqz v0, :cond_5

    :goto_0
    move-object v1, v0

    .line 558
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    const-string v4, "accessibility"

    invoke-virtual {v0, v4}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 559
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->getInstalledAccessibilityServiceList()Ljava/util/List;

    move-result-object v0

    .line 560
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/accessibilityservice/AccessibilityServiceInfo;

    .line 561
    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v0

    iget-object v5, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 562
    iget-object v0, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/x4d/magisk/A11yCard$Item;

    .line 563
    if-nez v0, :cond_1

    .line 564
    new-instance v0, Lcom/x4d/magisk/A11yCard$Item;

    const/4 v6, 0x0

    invoke-direct {v0, v6}, Lcom/x4d/magisk/A11yCard$Item;-><init>(Lcom/x4d/magisk/A11yCard$1;)V

    .line 565
    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iput-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    .line 566
    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-static {v2, v6}, Lcom/x4d/magisk/A11yCard;->access$1500(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 568
    :try_start_2
    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 571
    :goto_3
    :try_start_3
    iget-object v6, v0, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v6, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 574
    const/4 v5, 0x1

    iput-boolean v5, v0, Lcom/x4d/magisk/A11yCard$Item;->a11yOn:Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    .line 577
    :catch_0
    move-exception v0

    .line 579
    :cond_2
    invoke-static {}, Lcom/x4d/magisk/A11yCard;->watched()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 580
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 581
    new-instance v4, Lcom/x4d/magisk/A11yCard$Item;

    invoke-direct {v4, v8}, Lcom/x4d/magisk/A11yCard$Item;-><init>(Lcom/x4d/magisk/A11yCard$1;)V

    .line 582
    iput-object v0, v4, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    .line 583
    invoke-static {v2, v0}, Lcom/x4d/magisk/A11yCard;->access$1500(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    .line 584
    iput-boolean v7, v4, Lcom/x4d/magisk/A11yCard$Item;->extra:Z

    .line 586
    :try_start_4
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iput-object v5, v4, Lcom/x4d/magisk/A11yCard$Item;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    .line 589
    :goto_5
    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 592
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 593
    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$3;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$3;-><init>(Lcom/x4d/magisk/A11yCard$Picker;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 601
    return-object v0

    .line 587
    :catch_1
    move-exception v5

    goto :goto_5

    .line 569
    :catch_2
    move-exception v6

    goto :goto_3

    .line 555
    :catch_3
    move-exception v0

    goto/16 :goto_1

    :cond_5
    move-object v0, v1

    goto/16 :goto_0
.end method

.method open()V
    .locals 11

    .prologue
    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v10, 0x41200000    # 10.0f

    const/high16 v9, 0x40800000    # 4.0f

    const/4 v8, 0x0

    const/4 v7, -0x1

    .line 496
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 497
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 498
    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const-string v2, "Switch on the apps to watch. These are the apps that have an accessibility service. Can\'t see yours? Tap \"Add app\"."

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x66000001

    invoke-static {v1, v2, v3, v4, v8}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 500
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v9}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    iget-object v5, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 501
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 503
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    .line 504
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 505
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v10}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v10}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    iget-object v5, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v5, v9}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v5

    invoke-virtual {v2, v3, v8, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 506
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v7, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "Apps to watch"

    .line 509
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Done"

    const/4 v2, 0x0

    .line 510
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Add app"

    const/4 v2, 0x0

    .line 511
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->dlg:Landroid/app/AlertDialog;

    .line 512
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->dlg:Landroid/app/AlertDialog;

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$1;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$1;-><init>(Lcom/x4d/magisk/A11yCard$Picker;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 517
    invoke-virtual {p0}, Lcom/x4d/magisk/A11yCard$Picker;->refresh()V

    .line 518
    return-void
.end method

.method openAdd()V
    .locals 11

    .prologue
    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v10, 0x41200000    # 10.0f

    const/4 v7, 0x1

    const/4 v9, -0x1

    const/4 v8, 0x0

    .line 651
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v1}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 652
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 653
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 654
    const-string v2, "Search app name or type a package name"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 655
    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 656
    const v2, -0x19000001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 657
    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 658
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 659
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 660
    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    iget-object v5, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v5

    invoke-virtual {v2, v3, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 661
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 663
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 664
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 665
    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v10}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    iget-object v5, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v5, v10}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v5

    iget-object v6, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v6, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v6

    invoke-virtual {v3, v4, v8, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 666
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v9, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 667
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v4

    const v5, 0x10302d1

    invoke-direct {v2, v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v4, "Add app"

    .line 669
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Cancel"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 670
    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const-string v4, "Loading apps\u2026"

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x66000001

    invoke-static {v2, v4, v5, v6, v8}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 671
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 672
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/x4d/magisk/A11yCard$Picker$6;

    invoke-direct {v5, p0, v2, v0, v3}, Lcom/x4d/magisk/A11yCard$Picker$6;-><init>(Lcom/x4d/magisk/A11yCard$Picker;Ljava/util/List;Landroid/app/AlertDialog;Landroid/widget/LinearLayout;)V

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 696
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 697
    new-instance v4, Lcom/x4d/magisk/A11yCard$Picker$7;

    invoke-direct {v4, p0, v0, v3, v2}, Lcom/x4d/magisk/A11yCard$Picker$7;-><init>(Lcom/x4d/magisk/A11yCard$Picker;Landroid/app/AlertDialog;Landroid/widget/LinearLayout;Ljava/util/List;)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 708
    return-void
.end method

.method refresh()V
    .locals 6

    .prologue
    .line 521
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 522
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->rows:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const-string v2, "Loading\u2026"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x66000001

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/x4d/magisk/A11yCard$Picker$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/A11yCard$Picker$2;-><init>(Lcom/x4d/magisk/A11yCard$Picker;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 543
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 544
    return-void
.end method

.method row(Lcom/x4d/magisk/A11yCard$Item;Z)Landroid/view/View;
    .locals 10

    .prologue
    const/high16 v5, 0x42100000    # 36.0f

    const/4 v9, -0x2

    const/4 v8, 0x1

    const/high16 v7, 0x41000000    # 8.0f

    const/4 v6, 0x0

    .line 605
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 606
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 607
    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 608
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v0

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v2

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 609
    new-instance v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 610
    iget-object v2, p1, Lcom/x4d/magisk/A11yCard$Item;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_0

    .line 611
    iget-object v2, p1, Lcom/x4d/magisk/A11yCard$Item;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 613
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v3, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v5}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v0}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 615
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 616
    iget-object v0, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    iget-object v3, p1, Lcom/x4d/magisk/A11yCard$Item;->label:Ljava/lang/String;

    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x19000001

    invoke-static {v0, v3, v4, v5, v8}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 617
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 618
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 619
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/x4d/magisk/A11yCard$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v0, p1, Lcom/x4d/magisk/A11yCard$Item;->a11yOn:Z

    if-eqz v0, :cond_1

    const-string v0, "  \u2022  accessibility ON"

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 621
    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v5, 0x41300000    # 11.0f

    iget-boolean v0, p1, Lcom/x4d/magisk/A11yCard$Item;->a11yOn:Z

    if-eqz v0, :cond_3

    const v0, -0xc08035

    :goto_1
    invoke-static {v4, v3, v5, v0, v6}, Lcom/x4d/magisk/A11yCard;->access$1000(Lcom/x4d/magisk/A11yCard;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 622
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 623
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 624
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v6, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 626
    iget-object v3, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v3

    iget-object v4, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v4, v7}, Lcom/x4d/magisk/A11yCard;->access$1100(Lcom/x4d/magisk/A11yCard;F)I

    move-result v4

    invoke-virtual {v0, v3, v6, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 627
    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    new-instance v0, Lcom/x4d/magisk/Toggle;

    iget-object v2, p0, Lcom/x4d/magisk/A11yCard$Picker;->this$0:Lcom/x4d/magisk/A11yCard;

    invoke-static {v2}, Lcom/x4d/magisk/A11yCard;->access$000(Lcom/x4d/magisk/A11yCard;)Landroid/app/Activity;

    move-result-object v2

    const v3, -0xc08035

    invoke-direct {v0, v2, v3}, Lcom/x4d/magisk/Toggle;-><init>(Landroid/content/Context;I)V

    .line 629
    invoke-virtual {v0, p2, v6}, Lcom/x4d/magisk/Toggle;->setChecked(ZZ)V

    .line 630
    new-instance v2, Lcom/x4d/magisk/A11yCard$Picker$4;

    invoke-direct {v2, p0, p1}, Lcom/x4d/magisk/A11yCard$Picker$4;-><init>(Lcom/x4d/magisk/A11yCard$Picker;Lcom/x4d/magisk/A11yCard$Item;)V

    invoke-virtual {v0, v2}, Lcom/x4d/magisk/Toggle;->setListener(Lcom/x4d/magisk/Toggle$Listener;)V

    .line 640
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 641
    new-instance v2, Lcom/x4d/magisk/A11yCard$Picker$5;

    invoke-direct {v2, p0, v0}, Lcom/x4d/magisk/A11yCard$Picker$5;-><init>(Lcom/x4d/magisk/A11yCard$Picker;Lcom/x4d/magisk/Toggle;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    return-object v1

    .line 620
    :cond_1
    iget-boolean v0, p1, Lcom/x4d/magisk/A11yCard$Item;->extra:Z

    if-eqz v0, :cond_2

    const-string v0, "  \u2022  added by you"

    goto :goto_0

    :cond_2
    const-string v0, "  \u2022  accessibility off"

    goto :goto_0

    .line 621
    :cond_3
    const v0, -0x66000001

    goto :goto_1
.end method
