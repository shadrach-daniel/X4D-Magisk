.class final Lcom/x4d/magisk/MainActivity$RowHolder;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RowHolder"
.end annotation


# instance fields
.field icon:Landroid/widget/ImageView;

.field name:Landroid/widget/TextView;

.field pkg:Landroid/widget/TextView;

.field tg:Lcom/x4d/magisk/Toggle;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 1340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1341
    return-void
.end method

.method synthetic constructor <init>(Lcom/x4d/magisk/MainActivity$1;)V
    .locals 0

    .prologue
    .line 1334
    invoke-direct {p0}, Lcom/x4d/magisk/MainActivity$RowHolder;-><init>()V

    return-void
.end method
