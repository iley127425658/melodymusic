.class public final Laurabuyfix/CoverOverlay;
.super Ljava/lang/Object;
.source "CoverOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/CoverOverlay$BitmapCallback;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final realLru:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final sPendingLoads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Laurabuyfix/CoverOverlay$BitmapCallback;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile sPool:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Laurabuyfix/CoverOverlay$1;

    const/high16 v1, 0x1800000

    invoke-direct {v0, v1}, Laurabuyfix/CoverOverlay$1;-><init>(I)V

    sput-object v0, Laurabuyfix/CoverOverlay;->realLru:Landroid/util/LruCache;

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/CoverOverlay;->MAIN:Landroid/os/Handler;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/CoverOverlay;->sPendingLoads:Ljava/util/Map;

    const/4 v0, 0x0

    .line 34
    sput-object v0, Laurabuyfix/CoverOverlay;->sPool:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 0

    .line 22
    invoke-static {p0, p1}, Laurabuyfix/CoverOverlay;->loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .locals 1

    .line 22
    sget-object v0, Laurabuyfix/CoverOverlay;->realLru:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .locals 1

    .line 22
    sget-object v0, Laurabuyfix/CoverOverlay;->sPendingLoads:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 22
    sget-object v0, Laurabuyfix/CoverOverlay;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V
    .locals 4

    if-eqz p0, :cond_6

    .line 65
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 71
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "r|"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 72
    sget-object v1, Laurabuyfix/CoverOverlay;->realLru:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    if-eqz p2, :cond_1

    .line 74
    sget-object p0, Laurabuyfix/CoverOverlay;->MAIN:Landroid/os/Handler;

    new-instance p1, Laurabuyfix/CoverOverlay$3;

    invoke-direct {p1, p2, v1}, Laurabuyfix/CoverOverlay$3;-><init>(Laurabuyfix/CoverOverlay$BitmapCallback;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void

    .line 80
    :cond_2
    sget-object v1, Laurabuyfix/CoverOverlay;->sPendingLoads:Ljava/util/Map;

    monitor-enter v1

    .line 81
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_3

    .line 83
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 84
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    if-eqz p2, :cond_4

    .line 87
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_5

    return-void

    .line 90
    :cond_5
    invoke-static {}, Laurabuyfix/CoverOverlay;->pool()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object p2

    new-instance v1, Laurabuyfix/CoverOverlay$4;

    invoke-direct {v1, p0, p1, v0}, Laurabuyfix/CoverOverlay$4;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p0

    .line 88
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_6
    :goto_1
    if-eqz p2, :cond_7

    .line 66
    sget-object p0, Laurabuyfix/CoverOverlay;->MAIN:Landroid/os/Handler;

    new-instance p1, Laurabuyfix/CoverOverlay$2;

    invoke-direct {p1, p2}, Laurabuyfix/CoverOverlay$2;-><init>(Laurabuyfix/CoverOverlay$BitmapCallback;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_7
    return-void
.end method

.method private static loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    .line 118
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v1, 0x1388

    .line 119
    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1b58

    .line 120
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 121
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 122
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_1

    if-eqz p0, :cond_0

    .line 149
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 123
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 124
    :try_start_3
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/high16 v4, 0x10000

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v4, 0x4000

    .line 125
    new-array v4, v4, [B

    const/4 v5, 0x0

    move v6, v5

    .line 128
    :cond_2
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_5

    .line 129
    invoke-virtual {v3, v4, v5, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    add-int/2addr v6, v7

    const/high16 v7, 0x800000

    if-le v6, v7, :cond_2

    if-eqz v2, :cond_3

    .line 148
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    :cond_3
    if-eqz p0, :cond_4

    .line 149
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object v0

    .line 133
    :cond_5
    :try_start_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 134
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 135
    iput-boolean v1, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 136
    array-length v6, v3

    invoke-static {v3, v5, v6, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 137
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    if-gtz p1, :cond_6

    const/16 p1, 0x200

    goto :goto_0

    :cond_6
    mul-int/lit8 p1, p1, 0x2

    :goto_0
    const/16 v7, 0x400

    .line 138
    invoke-static {p1, v7}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v7, 0x100

    invoke-static {v7, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 139
    iget v7, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_1
    mul-int/lit8 v7, v1, 0x2

    .line 141
    div-int v8, v4, v7

    if-le v8, p1, :cond_7

    const/16 v8, 0x8

    if-ge v1, v8, :cond_7

    move v1, v7

    goto :goto_1

    .line 142
    :cond_7
    iput v1, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 143
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p1, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 144
    array-length p1, v3

    invoke-static {v3, v5, p1, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v2, :cond_8

    .line 148
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    :cond_8
    if-eqz p0, :cond_9

    .line 149
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    return-object p1

    :catchall_2
    move-object v2, v0

    goto :goto_2

    :catchall_3
    move-object p0, v0

    move-object v2, p0

    :catchall_4
    :goto_2
    if-eqz v2, :cond_a

    .line 148
    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_5
    :cond_a
    if-eqz p0, :cond_b

    .line 149
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b
    return-object v0
.end method

.method public static peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    const-string v0, "r|"

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    :try_start_0
    sget-object v2, Laurabuyfix/CoverOverlay;->realLru:Landroid/util/LruCache;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    :goto_0
    return-object v1
.end method

.method private static pool()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 9

    .line 39
    sget-object v0, Laurabuyfix/CoverOverlay;->sPool:Ljava/util/concurrent/ThreadPoolExecutor;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Laurabuyfix/CoverOverlay;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Laurabuyfix/CoverOverlay;->sPool:Ljava/util/concurrent/ThreadPoolExecutor;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v3, 0x2

    const/4 v4, 0x3

    const-wide/16 v5, 0x1e

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 43
    sput-object v1, Laurabuyfix/CoverOverlay;->sPool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 45
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 47
    :cond_1
    :goto_0
    sget-object v0, Laurabuyfix/CoverOverlay;->sPool:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public static putRealShared(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    const-string v0, "r|"

    if-eqz p0, :cond_1

    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Laurabuyfix/CoverOverlay;->realLru:Landroid/util/LruCache;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
