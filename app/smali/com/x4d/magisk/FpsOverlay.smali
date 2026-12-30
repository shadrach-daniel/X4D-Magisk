.class public final Lcom/x4d/magisk/FpsOverlay;
.super Ljava/lang/Object;
.source "FpsOverlay.java"


# static fields
.field private static final BAD:I = -0x9486

.field private static final DIM:I = -0x4c000001

.field private static final GOOD:I = -0x911860

.field private static final MID:I = -0x37a9

.field private static final PERIOD:J = 0x3e8L


# instance fields
.field private final app:Landroid/content/Context;

.field private bg:Landroid/os/Handler;

.field private cacheAt:J

.field private cacheLayers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cachePkg:Ljava/lang/String;

.field private final lastSeen:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final loop:Ljava/lang/Runnable;

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private running:Z

.field private shownPos:I

.field private thread:Landroid/os/HandlerThread;

.field private final ui:Landroid/os/Handler;

.field private view:Landroid/widget/TextView;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->ui:Landroid/os/Handler;

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/x4d/magisk/FpsOverlay;->running:Z

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Lcom/x4d/magisk/FpsOverlay;->shownPos:I

    .line 41
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->cachePkg:Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->cacheLayers:Ljava/util/List;

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/x4d/magisk/FpsOverlay;->cacheAt:J

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->lastSeen:Ljava/util/HashMap;

    .line 45
    new-instance v0, Lcom/x4d/magisk/FpsOverlay$1;

    invoke-direct {v0, p0}, Lcom/x4d/magisk/FpsOverlay$1;-><init>(Lcom/x4d/magisk/FpsOverlay;)V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->loop:Ljava/lang/Runnable;

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/x4d/magisk/FpsOverlay;)Z
    .locals 1

    .prologue
    .line 26
    iget-boolean v0, p0, Lcom/x4d/magisk/FpsOverlay;->running:Z

    return v0
.end method

.method static synthetic access$100(Lcom/x4d/magisk/FpsOverlay;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Lcom/x4d/magisk/FpsOverlay;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Lcom/x4d/magisk/FpsOverlay;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$400(Lcom/x4d/magisk/FpsOverlay;)I
    .locals 1

    .prologue
    .line 26
    iget v0, p0, Lcom/x4d/magisk/FpsOverlay;->shownPos:I

    return v0
.end method

.method static synthetic access$402(Lcom/x4d/magisk/FpsOverlay;I)I
    .locals 0

    .prologue
    .line 26
    iput p1, p0, Lcom/x4d/magisk/FpsOverlay;->shownPos:I

    return p1
.end method

.method static synthetic access$500(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method static synthetic access$600(Lcom/x4d/magisk/FpsOverlay;)Landroid/view/WindowManager;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method private static add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/16 v3, 0x21

    .line 234
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 235
    invoke-virtual {p0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 236
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 237
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p0, v2, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 238
    if-eqz p3, :cond_0

    .line 239
    new-instance v2, Landroid/text/style/StyleSpan;

    invoke-direct {v2, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v2, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 241
    :cond_0
    if-lez p4, :cond_1

    .line 242
    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v2, p4, v4}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-virtual {p0, v2, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 244
    :cond_1
    return-void
.end method

.method private compose(IFLjava/lang/String;FLjava/lang/String;)Landroid/text/SpannableStringBuilder;
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x1

    const v5, -0x4c000001

    const/4 v4, 0x0

    .line 248
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 249
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 250
    const-string v0, "DISPLAY "

    invoke-static {v1, v0, v5, v4, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    .line 251
    cmpl-float v0, p2, v3

    if-lez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " Hz"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, -0x1

    invoke-static {v1, v0, v2, v6, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    .line 253
    :cond_0
    if-eq p1, v6, :cond_3

    .line 254
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 255
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 257
    :cond_1
    const-string v0, "APP "

    invoke-static {v1, v0, v5, v4, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    .line 258
    if-eqz p5, :cond_5

    .line 259
    invoke-static {v1, p5, v5, v4, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    .line 272
    :goto_1
    if-eqz p3, :cond_3

    if-nez p5, :cond_3

    .line 273
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x1e

    if-le v0, v2, :cond_2

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1d

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 276
    :cond_2
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 277
    const/16 v0, 0xa

    invoke-static {v1, p3, v5, v4, v0}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    .line 280
    :cond_3
    return-object v1

    .line 251
    :cond_4
    const-string v0, "\u2014"

    goto :goto_0

    .line 260
    :cond_5
    cmpg-float v0, p4, v3

    if-gez v0, :cond_6

    .line 261
    const-string v0, "\u2014"

    invoke-static {v1, v0, v5, v4, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    goto :goto_1

    .line 262
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p4, v0

    if-gez v0, :cond_7

    .line 263
    const-string v0, "idle"

    invoke-static {v1, v0, v5, v4, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    goto :goto_1

    .line 265
    :cond_7
    const/high16 v0, 0x425c0000    # 55.0f

    cmpl-float v0, p4, v0

    if-ltz v0, :cond_8

    .line 266
    const v0, -0x911860

    .line 270
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FPS"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0, v6, v4}, Lcom/x4d/magisk/FpsOverlay;->add(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZI)V

    goto :goto_1

    .line 268
    :cond_8
    const/high16 v0, 0x41f00000    # 30.0f

    cmpl-float v0, p4, v0

    if-ltz v0, :cond_9

    const/16 v0, -0x37a9

    goto :goto_2

    :cond_9
    const v0, -0x9486

    goto :goto_2
.end method

.method private displayHz()F
    .locals 2

    .prologue
    .line 187
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 189
    :goto_0
    return v0

    .line 188
    :catch_0
    move-exception v0

    .line 189
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_0
.end method

.method private findLayers(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v9, 0x4

    const/4 v2, 0x0

    .line 310
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 311
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 313
    :try_start_0
    const-string v0, "dumpsys SurfaceFlinger --list 2>/dev/null"

    invoke-direct {p0, v0}, Lcom/x4d/magisk/FpsOverlay;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "(^|[\\[\\s(])"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 315
    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 316
    array-length v6, v5

    move v0, v2

    :goto_0
    if-ge v0, v6, :cond_2

    aget-object v7, v5, v0

    .line 317
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 318
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_0

    const/16 v8, 0x27

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-gez v8, :cond_0

    const-string v8, "Background for"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    const-string v8, "Bounds for"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v1, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 319
    const-string v8, "SurfaceView"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 320
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 322
    :cond_1
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 326
    :catch_0
    move-exception v0

    .line 328
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 329
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 330
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v9, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1, v2, v9}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_2
    return-object v0

    :cond_3
    move-object v0, v1

    goto :goto_2
.end method

.method private gameFps(Ljava/lang/String;)F
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 284
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 285
    iget-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->cachePkg:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->cacheLayers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    iget-wide v4, p0, Lcom/x4d/magisk/FpsOverlay;->cacheAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1f40

    cmp-long v3, v4, v6

    if-lez v3, :cond_1

    .line 286
    :cond_0
    invoke-direct {p0, p1}, Lcom/x4d/magisk/FpsOverlay;->findLayers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->cacheLayers:Ljava/util/List;

    .line 287
    iput-object p1, p0, Lcom/x4d/magisk/FpsOverlay;->cachePkg:Ljava/lang/String;

    .line 288
    iput-wide v0, p0, Lcom/x4d/magisk/FpsOverlay;->cacheAt:J

    .line 290
    :cond_1
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->cacheLayers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 291
    const/high16 v1, -0x40800000    # -1.0f

    .line 306
    :cond_2
    :goto_0
    return v1

    .line 293
    :cond_3
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->cacheLayers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    .line 295
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 296
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/x4d/magisk/FpsOverlay;->layerFps(Ljava/lang/String;)F

    move-result v0

    .line 297
    cmpg-float v4, v0, v1

    if-gtz v4, :cond_4

    move v0, v1

    :cond_4
    move v1, v0

    .line 301
    goto :goto_1

    .line 302
    :cond_5
    cmpl-float v0, v1, v2

    if-nez v0, :cond_2

    .line 303
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/x4d/magisk/FpsOverlay;->cacheAt:J

    goto :goto_0
.end method

.method private layerFps(Ljava/lang/String;)F
    .locals 14

    .prologue
    const/4 v6, 0x3

    const/4 v0, 0x1

    const-wide/16 v8, 0x0

    const/4 v7, 0x0

    .line 336
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dumpsys SurfaceFlinger --latency \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' 2>/dev/null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/x4d/magisk/FpsOverlay;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 337
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 338
    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 339
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\s+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 340
    array-length v3, v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-lt v3, v6, :cond_0

    .line 342
    const/4 v3, 0x1

    :try_start_1
    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 343
    cmp-long v5, v2, v8

    if-lez v5, :cond_0

    const-wide v10, 0x7fffffffffffffffL

    cmp-long v5, v2, v10

    if-eqz v5, :cond_0

    .line 344
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 338
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 350
    :cond_1
    :try_start_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v6, :cond_2

    move v0, v7

    .line 391
    :goto_2
    return v0

    .line 353
    :cond_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-wide v2, v8

    .line 355
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 356
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 357
    cmp-long v6, v0, v2

    if-gtz v6, :cond_3

    move-wide v0, v2

    :cond_3
    move-wide v2, v0

    .line 361
    goto :goto_3

    .line 362
    :cond_4
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->lastSeen:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 363
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->lastSeen:Ljava/util/HashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v1, p1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_5

    move v0, v7

    .line 365
    goto :goto_2

    .line 367
    :cond_5
    const-wide/32 v0, 0x3b9aca00

    sub-long v10, v2, v0

    .line 368
    const/4 v6, 0x0

    .line 369
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-wide v4, v2

    .line 371
    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 372
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    move-result-wide v0

    .line 373
    cmp-long v13, v0, v10

    if-ltz v13, :cond_7

    .line 374
    add-int/lit8 v6, v6, 0x1

    .line 375
    cmp-long v13, v0, v4

    if-ltz v13, :cond_6

    move-wide v0, v4

    :cond_6
    :goto_5
    move-wide v4, v0

    .line 384
    goto :goto_4

    :cond_7
    move-wide v0, v4

    .line 380
    goto :goto_5

    .line 385
    :cond_8
    sub-long v0, v2, v4

    .line 386
    const/4 v2, 0x2

    if-lt v6, v2, :cond_9

    cmp-long v2, v0, v8

    if-gtz v2, :cond_a

    :cond_9
    move v0, v7

    .line 387
    goto :goto_2

    .line 389
    :cond_a
    add-int/lit8 v2, v6, -0x1

    int-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    mul-float/2addr v2, v3

    long-to-float v0, v0

    div-float v0, v2, v0

    goto :goto_2

    .line 390
    :catch_0
    move-exception v0

    move v0, v7

    .line 391
    goto :goto_2

    .line 346
    :catch_1
    move-exception v2

    goto/16 :goto_1
.end method

.method private run(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 182
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p1}, Lcom/x4d/magisk/LocalShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private show(Landroid/text/SpannableStringBuilder;I)V
    .locals 2

    .prologue
    .line 162
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/FpsOverlay$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/x4d/magisk/FpsOverlay$4;-><init>(Lcom/x4d/magisk/FpsOverlay;Landroid/text/SpannableStringBuilder;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    return-void
.end method


# virtual methods
.method public addView()V
    .locals 7

    .prologue
    .line 118
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->wm:Landroid/view/WindowManager;

    .line 121
    new-instance v6, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v0, -0x1

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    const/high16 v0, 0x41480000    # 12.5f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 125
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v6, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 126
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 127
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v0

    iget-object v2, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v6, v1, v0, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 128
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 129
    const v1, -0x47efedea

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 130
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 131
    const/4 v1, 0x1

    iget-object v2, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v2, 0x30ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 132
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 133
    const-string v0, "Stats\u2026"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x7f6

    const v4, 0x1000118

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 135
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v2, "ovlPos"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 136
    invoke-virtual {p0, v2}, Lcom/x4d/magisk/FpsOverlay;->gravityFor(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 137
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v1, v3}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 138
    iget-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const/4 v1, 0x2

    if-lt v2, v1, :cond_1

    const/high16 v1, 0x42200000    # 40.0f

    :goto_0
    invoke-static {v3, v1}, Lcom/x4d/magisk/UI;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 139
    const-string v1, "x4d-fps"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 140
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v6, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iput-object v6, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    .line 142
    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    .line 143
    iput v2, p0, Lcom/x4d/magisk/FpsOverlay;->shownPos:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    :cond_0
    :goto_1
    return-void

    .line 138
    :cond_1
    const/high16 v1, 0x41e00000    # 28.0f

    goto :goto_0

    .line 144
    :catch_0
    move-exception v0

    .line 145
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    goto :goto_1
.end method

.method public gravityFor(I)I
    .locals 1

    .prologue
    .line 104
    packed-switch p1, :pswitch_data_0

    .line 112
    const/16 v0, 0x33

    :goto_0
    return v0

    .line 106
    :pswitch_0
    const/16 v0, 0x35

    goto :goto_0

    .line 108
    :pswitch_1
    const/16 v0, 0x53

    goto :goto_0

    .line 110
    :pswitch_2
    const/16 v0, 0x55

    goto :goto_0

    .line 104
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public removeView()V
    .locals 2

    .prologue
    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->view:Landroid/widget/TextView;

    .line 159
    return-void

    .line 156
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public sample()V
    .locals 11

    .prologue
    const/4 v10, 0x2

    const/4 v0, 0x1

    const/4 v9, 0x0

    const/4 v6, 0x0

    .line 198
    .line 199
    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v1}, Lcom/x4d/magisk/StatsInfo;->mode(Landroid/content/Context;)I

    move-result v1

    .line 200
    iget-object v2, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v3, "ovlPos"

    invoke-static {v2, v3, v9}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    .line 201
    invoke-direct {p0}, Lcom/x4d/magisk/FpsOverlay;->displayHz()F

    move-result v2

    .line 202
    const/high16 v4, -0x40800000    # -1.0f

    .line 203
    if-eq v1, v0, :cond_7

    .line 204
    invoke-static {}, Lcom/x4d/magisk/ShizukuHelper;->state()I

    move-result v3

    if-eq v3, v10, :cond_1

    iget-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/x4d/magisk/LocalShell;->canRead(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 205
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/LocalShell;->dumpGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "blocked by ROM"

    :goto_0
    move-object v3, v6

    move-object v5, v0

    :goto_1
    move-object v0, p0

    .line 230
    invoke-direct/range {v0 .. v5}, Lcom/x4d/magisk/FpsOverlay;->compose(IFLjava/lang/String;FLjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/x4d/magisk/StatsInfo;->append(Landroid/content/Context;Landroid/text/SpannableStringBuilder;)V

    invoke-direct {p0, v0, v7}, Lcom/x4d/magisk/FpsOverlay;->show(Landroid/text/SpannableStringBuilder;I)V

    .line 231
    return-void

    .line 205
    :cond_0
    const-string v0, "run setup once"

    goto :goto_0

    .line 208
    :cond_1
    iget-object v3, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/x4d/magisk/Detect;->foreground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 209
    if-eqz v3, :cond_2

    iget-object v5, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "[A-Za-z0-9._]+"

    invoke-virtual {v3, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    :cond_2
    move-object v5, v6

    .line 210
    goto :goto_1

    .line 212
    :cond_3
    iget-object v5, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v8, "ovlTarget"

    invoke-static {v5, v8, v9}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 213
    if-ne v5, v0, :cond_5

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    const-string v8, "ovlPkgs"

    const-string v9, ""

    invoke-static {v5, v8, v9}, Lcom/x4d/magisk/Prefs;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 218
    :cond_4
    :goto_2
    if-eqz v0, :cond_6

    .line 219
    invoke-direct {p0, v3}, Lcom/x4d/magisk/FpsOverlay;->gameFps(Ljava/lang/String;)F

    move-result v0

    :goto_3
    move v4, v0

    move-object v5, v6

    .line 224
    goto/16 :goto_1

    .line 215
    :cond_5
    if-ne v5, v10, :cond_4

    .line 216
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/x4d/magisk/Prefs;->games(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_2

    :cond_6
    move v0, v4

    .line 222
    goto :goto_3

    :cond_7
    move-object v3, v6

    move-object v5, v6

    .line 228
    goto/16 :goto_1
.end method

.method public declared-synchronized start()V
    .locals 2

    .prologue
    .line 69
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/x4d/magisk/FpsOverlay;->running:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->app:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/x4d/magisk/FpsOverlay;->running:Z

    .line 71
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/FpsOverlay$2;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/FpsOverlay$2;-><init>(Lcom/x4d/magisk/FpsOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 77
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "x4d-fps"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    .line 78
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 79
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    .line 80
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/x4d/magisk/FpsOverlay;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    :cond_0
    monitor-exit p0

    return-void

    .line 69
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 2

    .prologue
    .line 85
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/x4d/magisk/FpsOverlay;->running:Z

    .line 86
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_1

    .line 90
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 91
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->thread:Landroid/os/HandlerThread;

    .line 93
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->bg:Landroid/os/Handler;

    .line 94
    iget-object v0, p0, Lcom/x4d/magisk/FpsOverlay;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/x4d/magisk/FpsOverlay$3;

    invoke-direct {v1, p0}, Lcom/x4d/magisk/FpsOverlay$3;-><init>(Lcom/x4d/magisk/FpsOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    monitor-exit p0

    return-void

    .line 85
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
