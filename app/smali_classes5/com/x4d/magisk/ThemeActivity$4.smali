.class Lcom/x4d/magisk/ThemeActivity$4;
.super Ljava/lang/Object;
.source "ThemeActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/ThemeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/ThemeActivity;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/ThemeActivity;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/x4d/magisk/ThemeActivity$4;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3

    .prologue
    .line 69
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$4;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v0, p2}, Lcom/x4d/magisk/ThemeActivity;->access$302(Lcom/x4d/magisk/ThemeActivity;I)I

    .line 70
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$4;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v0}, Lcom/x4d/magisk/ThemeActivity;->access$400(Lcom/x4d/magisk/ThemeActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wallpaper opacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lcom/x4d/magisk/ThemeActivity$4;->this$0:Lcom/x4d/magisk/ThemeActivity;

    invoke-static {v0}, Lcom/x4d/magisk/ThemeActivity;->access$500(Lcom/x4d/magisk/ThemeActivity;)Landroid/widget/ImageView;

    move-result-object v0

    mul-int/lit16 v1, p2, 0xff

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 72
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 73
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 74
    return-void
.end method
