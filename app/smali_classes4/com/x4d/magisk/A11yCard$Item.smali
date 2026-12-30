.class final Lcom/x4d/magisk/A11yCard$Item;
.super Ljava/lang/Object;
.source "A11yCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/A11yCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field a11yOn:Z

.field extra:Z

.field icon:Landroid/graphics/drawable/Drawable;

.field label:Ljava/lang/String;

.field pkg:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/x4d/magisk/A11yCard$1;)V
    .locals 0

    .prologue
    .line 483
    invoke-direct {p0}, Lcom/x4d/magisk/A11yCard$Item;-><init>()V

    return-void
.end method
