.class public final Laurabuyfix/CanvasSafe;
.super Ljava/lang/Object;
.source "CanvasSafe.java"


# static fields
.field private static final MAX_CACHE:I = 0x18

.field private static final SOFT_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 18
    new-instance v0, Laurabuyfix/CanvasSafe$1;

    const/16 v1, 0x10

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Laurabuyfix/CanvasSafe$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/CanvasSafe;->SOFT_CACHE:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method public static drawBitmapRect(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    .locals 1

    .line 50
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 52
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    goto :goto_0

    .line 53
    :catchall_0
    move-exception v0

    .line 55
    :try_start_1
    invoke-static {p1}, Laurabuyfix/CanvasSafe;->toSoftware(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 56
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 59
    goto :goto_0

    .line 57
    :catchall_1
    move-exception p0

    .line 61
    :goto_0
    return-void

    .line 50
    :cond_1
    :goto_1
    return-void
.end method

.method public static drawBitmapXY(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    .locals 1

    .line 64
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 66
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    goto :goto_0

    .line 67
    :catchall_0
    move-exception v0

    .line 69
    :try_start_1
    invoke-static {p1}, Laurabuyfix/CanvasSafe;->toSoftware(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 70
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 72
    goto :goto_0

    .line 71
    :catchall_1
    move-exception p0

    .line 74
    :goto_0
    return-void

    .line 64
    :cond_1
    :goto_1
    return-void
.end method

.method private static toSoftware(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 3

    .line 30
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 31
    :cond_0
    sget-object v0, Laurabuyfix/CanvasSafe;->SOFT_CACHE:Ljava/util/Map;

    monitor-enter v0

    .line 33
    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 34
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    return-object v1

    .line 36
    :cond_1
    goto :goto_0

    .line 35
    :catchall_0
    move-exception v1

    .line 38
    :goto_0
    :try_start_2
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 39
    if-eqz v1, :cond_2

    .line 40
    sget-object v2, Laurabuyfix/CanvasSafe;->SOFT_CACHE:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 41
    :try_start_3
    monitor-exit v0

    return-object v1

    .line 44
    :cond_2
    goto :goto_1

    .line 43
    :catchall_1
    move-exception v1

    .line 45
    :goto_1
    monitor-exit v0

    .line 46
    return-object p0

    .line 45
    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method
