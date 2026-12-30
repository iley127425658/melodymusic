.class public final Laurabuyfix/ThumbMemOpt;
.super Ljava/lang/Object;
.source "ThumbMemOpt.java"


# static fields
.field public static final CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 7
    new-instance v0, Laurabuyfix/ThumbMemOpt$1;

    invoke-static {}, Laurabuyfix/ThumbMemOpt;->computeMaxKb()I

    move-result v1

    invoke-direct {v0, v1}, Laurabuyfix/ThumbMemOpt$1;-><init>(I)V

    sput-object v0, Laurabuyfix/ThumbMemOpt;->CACHE:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .registers 1

    .line 44
    :try_start_0
    sget-object v0, Laurabuyfix/ThumbMemOpt;->CACHE:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    :catchall_5
    return-void
.end method

.method private static computeMaxKb()I
    .registers 5

    .line 19
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-wide/16 v2, 0x8

    .line 20
    div-long/2addr v0, v2

    const-wide/32 v2, 0x4000000

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x800000

    cmp-long v4, v0, v2

    if-gez v4, :cond_1a

    move-wide v0, v2

    :cond_1a
    const-wide/16 v2, 0x400

    .line 22
    div-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public static downsample(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 5

    if-eqz p0, :cond_34

    .line 36
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_34

    .line 37
    :cond_9
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-gt v2, p1, :cond_18

    return-object p0

    :cond_18
    int-to-float p1, p1

    int-to-float v2, v2

    div-float/2addr p1, v2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 40
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 41
    :try_start_30
    invoke-static {p0, v0, p1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_34

    :catchall_34
    :cond_34
    :goto_34
    return-object p0
.end method

.method public static getThumb(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 31
    sget-object v0, Laurabuyfix/ThumbMemOpt;->CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    if-eqz p0, :cond_11

    .line 32
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return-object p0
.end method

.method public static putThumb(Ljava/lang/String;Landroid/graphics/Bitmap;I)V
    .registers 4

    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 26
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_19

    .line 27
    :cond_b
    sget-object v0, Laurabuyfix/ThumbMemOpt;->CACHE:Landroid/util/LruCache;

    if-lez p2, :cond_10

    goto :goto_12

    :cond_10
    const/16 p2, 0x200

    :goto_12
    invoke-static {p1, p2}, Laurabuyfix/ThumbMemOpt;->downsample(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    :goto_19
    return-void
.end method
