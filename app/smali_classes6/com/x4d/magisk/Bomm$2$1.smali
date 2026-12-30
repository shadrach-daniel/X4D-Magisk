.class Lcom/x4d/magisk/Bomm$2$1;
.super Ljava/lang/Object;
.source "Bomm.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/x4d/magisk/Bomm$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/x4d/magisk/Bomm$2;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$fout:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/x4d/magisk/Bomm$2;Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 102
    iput-object p1, p0, Lcom/x4d/magisk/Bomm$2$1;->this$0:Lcom/x4d/magisk/Bomm$2;

    iput-object p2, p0, Lcom/x4d/magisk/Bomm$2$1;->val$fout:Ljava/io/File;

    iput-object p3, p0, Lcom/x4d/magisk/Bomm$2$1;->val$ferr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 105
    iget-object v0, p0, Lcom/x4d/magisk/Bomm$2$1;->this$0:Lcom/x4d/magisk/Bomm$2;

    iget-object v0, v0, Lcom/x4d/magisk/Bomm$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/x4d/magisk/Bomm$2$1;->val$fout:Ljava/io/File;

    iget-object v2, p0, Lcom/x4d/magisk/Bomm$2$1;->val$ferr:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/x4d/magisk/Bomm;->access$100(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    .line 106
    return-void
.end method
