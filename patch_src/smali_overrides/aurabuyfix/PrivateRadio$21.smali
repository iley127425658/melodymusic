.class Laurabuyfix/PrivateRadio$21;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->computeSeedColorAsync(Ljava/lang/String;)V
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

    .line 1623
    iput-object p1, p0, Laurabuyfix/PrivateRadio$21;->val$urlStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x0

    .line 1628
    :try_start_1
    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Laurabuyfix/PrivateRadio$21;->val$urlStr:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1629
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_3f

    const/16 v2, 0x1388

    .line 1630
    :try_start_10
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1631
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    .line 1632
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1633
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1634
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 1635
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_40

    .line 1636
    :try_start_29
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2c

    :catchall_2c
    if-eqz v3, :cond_39

    .line 1638
    :try_start_2e
    # invokes: Laurabuyfix/PrivateRadio;->dominantColor(Landroid/graphics/Bitmap;)I
    invoke-static {v3}, Laurabuyfix/PrivateRadio;->access$3400(Landroid/graphics/Bitmap;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_36
    .catchall {:try_start_2e .. :try_end_36} :catchall_40

    .line 1639
    :try_start_36
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_39

    :catchall_39
    :cond_39
    if-eqz v1, :cond_43

    .line 1642
    :goto_3b
    :try_start_3b
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_43

    goto :goto_43

    :catchall_3f
    move-object v1, v0

    :catchall_40
    if-eqz v1, :cond_43

    goto :goto_3b

    :catchall_43
    :cond_43
    :goto_43
    if-eqz v0, :cond_73

    .line 1646
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 1647
    :try_start_4a
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/16 v3, 0x20

    if-lt v2, v3, :cond_5d

    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 1648
    :cond_5d
    # getter for: Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3500()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/PrivateRadio$21;->val$urlStr:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1649
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_4a .. :try_end_67} :catchall_70

    .line 1650
    new-instance v1, Laurabuyfix/PrivateRadio$21$1;

    invoke-direct {v1, p0, v0}, Laurabuyfix/PrivateRadio$21$1;-><init>(Laurabuyfix/PrivateRadio$21;Ljava/lang/Integer;)V

    # invokes: Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->access$1200(Ljava/lang/Runnable;)V

    goto :goto_73

    :catchall_70
    move-exception v0

    .line 1649
    :try_start_71
    monitor-exit v1
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_70

    throw v0

    :cond_73
    :goto_73
    return-void
.end method
