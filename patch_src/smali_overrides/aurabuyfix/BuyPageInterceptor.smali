.class public Laurabuyfix/BuyPageInterceptor;
.super Ljava/lang/Object;
.source "BuyPageInterceptor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 5

    const-string v0, "utf-8"

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    const-string v2, "https://y.qq.com/n/ryqq/profile"

    .line 16
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "<!doctype html><html><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><style>html,body{margin:0;background:transparent}</style></head><body></body></html>"

    .line 23
    new-instance v2, Landroid/webkit/WebResourceResponse;

    const-string v3, "text/html"

    new-instance v4, Ljava/io/ByteArrayInputStream;

    .line 24
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-direct {v4, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3, v0, v4}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    :cond_1
    :goto_0
    return-object v1
.end method
