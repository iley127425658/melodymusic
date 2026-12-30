.class Laurabuyfix/PrivateRadio$20;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->prefetchArtColor(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$urlStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1580
    iput-object p1, p0, Laurabuyfix/PrivateRadio$20;->val$urlStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    .line 1584
    :try_start_1
    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Laurabuyfix/PrivateRadio$20;->val$urlStr:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1585
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_68

    const/16 v0, 0xfa0

    .line 1586
    :try_start_10
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1587
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 1588
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1589
    const-string v0, "User-Agent"

    const-string v2, "Mozilla/5.0"

    invoke-virtual {v1, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1590
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1591
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_67

    .line 1592
    :try_start_29
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2c

    :catchall_2c
    if-eqz v2, :cond_61

    .line 1594
    :try_start_2e
    # invokes: Laurabuyfix/PrivateRadio;->dominantColor(Landroid/graphics/Bitmap;)I
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->access$3400(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_36
    .catchall {:try_start_2e .. :try_end_36} :catchall_67

    .line 1595
    :try_start_36
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_39

    :catchall_39
    if-eqz v0, :cond_61

    .line 1597
    :try_start_3b
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v2

    monitor-enter v2
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_67

    .line 1598
    :try_start_40
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_53

    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 1599
    :cond_53
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Laurabuyfix/PrivateRadio$20;->val$urlStr:Ljava/lang/String;

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1600
    monitor-exit v2

    goto :goto_61

    :catchall_5e
    move-exception v0

    monitor-exit v2
    :try_end_60
    .catchall {:try_start_40 .. :try_end_60} :catchall_5e

    :try_start_60
    throw v0
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_67

    :cond_61
    :goto_61
    if-eqz v1, :cond_6d

    .line 1604
    :try_start_63
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6d

    :catchall_67
    move-object v0, v1

    :catchall_68
    if-eqz v0, :cond_6d

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6d
    .catchall {:try_start_63 .. :try_end_6d} :catchall_6d

    :catchall_6d
    :cond_6d
    :goto_6d
    return-void
.end method
