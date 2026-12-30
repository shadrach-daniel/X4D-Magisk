.class public final Lcom/x4d/magisk/ScriptUi$Remove;
.super Ljava/lang/Object;
.source "ScriptUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/x4d/magisk/ScriptUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Remove"
.end annotation


# instance fields
.field private final screen:Ljava/lang/Object;

.field private final script:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    iput-object p1, p0, Lcom/x4d/magisk/ScriptUi$Remove;->screen:Ljava/lang/Object;

    .line 144
    iput-object p2, p0, Lcom/x4d/magisk/ScriptUi$Remove;->script:Ljava/lang/Object;

    .line 145
    return-void
.end method

.method static synthetic access$200(Lcom/x4d/magisk/ScriptUi$Remove;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 138
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove;->screen:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .prologue
    .line 148
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove;->screen:Ljava/lang/Object;

    const-string v1, "act"

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptUi;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/Activity;

    .line 149
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove;->script:Ljava/lang/Object;

    const-string v1, "name"

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptUi;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 150
    iget-object v0, p0, Lcom/x4d/magisk/ScriptUi$Remove;->script:Ljava/lang/Object;

    const-string v1, "path"

    invoke-static {v0, v1}, Lcom/x4d/magisk/ScriptUi;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 151
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/x4d/magisk/ScriptUi$Remove;->script:Ljava/lang/Object;

    const-string v4, "running"

    invoke-static {v1, v4}, Lcom/x4d/magisk/ScriptUi;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 152
    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 153
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/x4d/magisk/ScriptUi$Remove$1;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/x4d/magisk/ScriptUi$Remove$1;-><init>(Lcom/x4d/magisk/ScriptUi$Remove;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Context;Landroid/app/Activity;)V

    invoke-direct {v7, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 181
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 182
    return-void
.end method
