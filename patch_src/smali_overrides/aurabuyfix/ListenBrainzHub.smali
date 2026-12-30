.class public final Laurabuyfix/ListenBrainzHub;
.super Ljava/lang/Object;
.source "ListenBrainzHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ListenBrainzHub$ValidateCallback;,
        Laurabuyfix/ListenBrainzHub$Session;
    }
.end annotation


# static fields
.field public static final DEFAULT_API:Ljava/lang/String; = "https://api.listenbrainz.org"

.field private static final KEY_ALIAS:Ljava/lang/String; = "aura.listenbrainz.token"

.field private static final K_API:Ljava/lang/String; = "api_root"

.field private static final K_ENABLED:Ljava/lang/String; = "enabled"

.field private static final K_TOKEN:Ljava/lang/String; = "token"

.field private static final K_USER:Ljava/lang/String; = "user_name"

.field private static final SP_NAME:Ljava/lang/String; = "aura.listenbrainz"

.field private static volatile active:Laurabuyfix/ListenBrainzHub$Session;

.field private static volatile lastTickElapsed:J

.field private static scheduler:Ljava/util/concurrent/ScheduledExecutorService;

.field private static volatile started:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 28
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->tick()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Laurabuyfix/ListenBrainzHub;->doValidate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Landroid/content/SharedPreferences;
    .locals 1

    .line 28
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static/range {p0 .. p8}, Laurabuyfix/ListenBrainzHub;->submit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V

    return-void
.end method

.method private static announceIfNeeded(Laurabuyfix/ListenBrainzHub$Session;)V
    .locals 9

    .line 252
    iget-boolean v0, p0, Laurabuyfix/ListenBrainzHub$Session;->announced:Z

    if-nez v0, :cond_2

    iget-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    .line 253
    :cond_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->token()Ljava/lang/String;

    move-result-object v3

    .line 254
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 255
    iput-boolean v0, p0, Laurabuyfix/ListenBrainzHub$Session;->announced:Z

    .line 256
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->apiRoot()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Laurabuyfix/ListenBrainzHub$Session;->title:Ljava/lang/String;

    iget-object v5, p0, Laurabuyfix/ListenBrainzHub$Session;->artist:Ljava/lang/String;

    iget-object v6, p0, Laurabuyfix/ListenBrainzHub$Session;->album:Ljava/lang/String;

    .line 257
    iget-wide v7, p0, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    .line 258
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    new-instance v0, Laurabuyfix/ListenBrainzHub$3;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Laurabuyfix/ListenBrainzHub$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static apiRoot()Ljava/lang/String;
    .locals 4

    .line 86
    const-string v0, "https://api.listenbrainz.org"

    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "api_root"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 87
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 88
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 89
    :goto_0
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    return-object v1

    :catchall_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method public static clearToken()V
    .locals 2

    .line 127
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "token"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "user_name"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static decrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 200
    const-string v0, ""

    if-eqz p0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 201
    :cond_0
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 202
    array-length v1, p0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    return-object v0

    .line 203
    :cond_1
    const-string v1, "AES/GCM/NoPadding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 204
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->secretKey()Ljavax/crypto/SecretKey;

    move-result-object v3

    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/4 v5, 0x0

    aget-object v5, p0, v5

    invoke-static {v5, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    const/16 v6, 0x80

    invoke-direct {v4, v6, v5}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v1, v2, v3, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 205
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x1

    aget-object p0, p0, v4

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {v3, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static doSubmitListen(Laurabuyfix/ListenBrainzHub$Session;)V
    .locals 11

    .line 284
    iget-boolean v0, p0, Laurabuyfix/ListenBrainzHub$Session;->reported:Z

    if-eqz v0, :cond_0

    return-void

    .line 285
    :cond_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->token()Ljava/lang/String;

    move-result-object v3

    .line 286
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 287
    iput-boolean v0, p0, Laurabuyfix/ListenBrainzHub$Session;->reported:Z

    .line 288
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->apiRoot()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Laurabuyfix/ListenBrainzHub$Session;->title:Ljava/lang/String;

    iget-object v5, p0, Laurabuyfix/ListenBrainzHub$Session;->artist:Ljava/lang/String;

    iget-object v6, p0, Laurabuyfix/ListenBrainzHub$Session;->album:Ljava/lang/String;

    .line 289
    iget-wide v7, p0, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    .line 290
    iget-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->startedAtWall:J

    const-wide/16 v9, 0x3e8

    div-long/2addr v0, v9

    const-wide/16 v9, 0x1

    invoke-static {v9, v10, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 291
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    new-instance v0, Laurabuyfix/ListenBrainzHub$4;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Laurabuyfix/ListenBrainzHub$4;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static doValidate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/1/validate-token"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2ee0

    .line 158
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 159
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Token "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Authorization"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string p1, "User-Agent"

    const-string v0, "AuraPlayer-ListenBrainz/1.0"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0x190

    if-lt p1, v0, :cond_0

    .line 163
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Laurabuyfix/HubEnv;->readStreamUtf8(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 164
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 p0, 0xc8

    if-lt p1, p0, :cond_2

    const/16 p0, 0x12c

    if-ge p1, p0, :cond_2

    .line 166
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 167
    const-string p1, "valid"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 168
    const-string p1, "user_name"

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 167
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u4ee4\u724c\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static enabled()Z
    .locals 3

    const/4 v0, 0x0

    .line 74
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method private static encrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x1

    .line 193
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->secretKey()Ljavax/crypto/SecretKey;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 194
    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static flushCurrent()V
    .locals 9

    .line 273
    sget-object v0, Laurabuyfix/ListenBrainzHub;->active:Laurabuyfix/ListenBrainzHub$Session;

    if-eqz v0, :cond_2

    .line 274
    iget-boolean v1, v0, Laurabuyfix/ListenBrainzHub$Session;->reported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 275
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 276
    iget-wide v3, v0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 277
    iget-wide v3, v0, Laurabuyfix/ListenBrainzHub$Session;->accumMs:J

    iget-wide v7, v0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    sub-long/2addr v1, v7

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    add-long/2addr v3, v1

    iput-wide v3, v0, Laurabuyfix/ListenBrainzHub$Session;->accumMs:J

    .line 278
    iput-wide v5, v0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    .line 280
    :cond_1
    invoke-static {v0}, Laurabuyfix/ListenBrainzHub;->playedSeconds(Laurabuyfix/ListenBrainzHub$Session;)I

    move-result v1

    iget-wide v2, v0, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Laurabuyfix/ListenBrainzHub;->isQualified(II)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Laurabuyfix/ListenBrainzHub;->doSubmitListen(Laurabuyfix/ListenBrainzHub$Session;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static hasToken()Z
    .locals 4

    const/4 v0, 0x0

    .line 106
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "token"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static isQualified(II)Z
    .locals 3

    const/4 v0, 0x0

    if-gtz p0, :cond_0

    return v0

    :cond_0
    const/16 v1, 0xf0

    const/4 v2, 0x1

    if-gtz p1, :cond_2

    if-lt p0, v1, :cond_1

    move v0, v2

    :cond_1
    return v0

    .line 248
    :cond_2
    div-int/lit8 p1, p1, 0x2

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lt p0, p1, :cond_3

    move v0, v2

    :cond_3
    return v0
.end method

.method private static maybeSubmit(Laurabuyfix/ListenBrainzHub$Session;)V
    .locals 4

    .line 266
    iget-boolean v0, p0, Laurabuyfix/ListenBrainzHub$Session;->reported:Z

    if-eqz v0, :cond_0

    return-void

    .line 267
    :cond_0
    iget-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 268
    invoke-static {p0}, Laurabuyfix/ListenBrainzHub;->playedSeconds(Laurabuyfix/ListenBrainzHub$Session;)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Laurabuyfix/ListenBrainzHub;->isQualified(II)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 269
    :cond_1
    invoke-static {p0}, Laurabuyfix/ListenBrainzHub;->doSubmitListen(Laurabuyfix/ListenBrainzHub$Session;)V

    return-void
.end method

.method private static playedSeconds(Laurabuyfix/ListenBrainzHub$Session;)I
    .locals 6

    .line 239
    iget-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    sub-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 240
    :cond_0
    iget-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->accumMs:J

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 241
    iget-wide v4, p0, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    div-long/2addr v4, v2

    long-to-int p0, v4

    if-lez p0, :cond_1

    .line 242
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_1
    return v0
.end method

.method public static saveToken(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    .line 116
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 117
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->clearToken()V

    return-void

    .line 119
    :cond_1
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "token"

    invoke-static {p0}, Laurabuyfix/ListenBrainzHub;->encrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4fdd\u5b58\u4ee4\u724c\u5931\u8d25: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private static secretKey()Ljavax/crypto/SecretKey;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 181
    const-string v3, "aura.listenbrainz.token"

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    .line 182
    instance-of v2, v1, Ljavax/crypto/SecretKey;

    if-eqz v2, :cond_0

    check-cast v1, Ljavax/crypto/SecretKey;

    return-object v1

    .line 183
    :cond_0
    const-string v1, "AES"

    invoke-static {v1, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    .line 184
    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v2, 0x3

    invoke-direct {v1, v3, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v2, "GCM"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 185
    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "NoPadding"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    .line 187
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v1

    .line 184
    invoke-virtual {v0, v1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 188
    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v0

    return-object v0
.end method

.method public static setApiRoot(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    .line 95
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 96
    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 97
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    const-string p0, "https://api.listenbrainz.org"

    .line 98
    :cond_2
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "api_root"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setEnabled(Z)V
    .locals 2

    .line 79
    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p0, :cond_0

    .line 80
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static sp()Landroid/content/SharedPreferences;
    .locals 3

    .line 69
    invoke-static {}, Laurabuyfix/HubEnv;->ensureInit()V

    .line 70
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "aura.listenbrainz"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized start()V
    .locals 10

    const-class v0, Laurabuyfix/ListenBrainzHub;

    monitor-enter v0

    .line 56
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->ensureInit()V

    .line 57
    sget-boolean v1, Laurabuyfix/ListenBrainzHub;->started:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 58
    :try_start_1
    sput-boolean v1, Laurabuyfix/ListenBrainzHub;->started:Z

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Laurabuyfix/ListenBrainzHub;->lastTickElapsed:J

    .line 60
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenBrainzHub;->scheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 61
    new-instance v4, Laurabuyfix/ListenBrainzHub$1;

    invoke-direct {v4}, Laurabuyfix/ListenBrainzHub$1;-><init>()V

    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x3

    const-wide/16 v7, 0xa

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 66
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static statusText()Ljava/lang/String;
    .locals 4

    .line 110
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->hasToken()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u672a\u8bbe\u7f6e\u4ee4\u724c \u00b7 \u70b9\u51fb\u914d\u7f6e ListenBrainz \u4e0a\u62a5"

    return-object v0

    .line 111
    :cond_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->userName()Ljava/lang/String;

    move-result-object v0

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v2, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u7528\u6237 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->apiRoot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static submit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 299
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p4, :cond_0

    .line 300
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p4, "Unknown artist"

    :goto_0
    const-string v1, "artist_name"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_1

    .line 301
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_1

    goto :goto_1

    :cond_1
    const-string p3, "Unknown track"

    :goto_1
    const-string p4, "track_name"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p5, :cond_2

    .line 302
    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_2

    const-string p3, "release_name"

    invoke-virtual {v0, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 303
    :cond_2
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 304
    const-string p4, "media_player"

    const-string p5, "Aura Player"

    invoke-virtual {p3, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string p4, "submission_client"

    invoke-virtual {p3, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide/16 p4, 0x0

    cmp-long p4, p6, p4

    if-lez p4, :cond_3

    .line 306
    const-string p4, "duration_ms"

    invoke-virtual {p3, p4, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 307
    :cond_3
    const-string p4, "additional_info"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "track_metadata"

    invoke-virtual {p3, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    if-eqz p8, :cond_4

    .line 309
    const-string p4, "listened_at"

    invoke-virtual {p8}, Ljava/lang/Long;->longValue()J

    move-result-wide p5

    invoke-virtual {p3, p4, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 310
    :cond_4
    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4}, Lorg/json/JSONObject;-><init>()V

    const-string p5, "listen_type"

    .line 311
    invoke-virtual {p4, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    new-instance p4, Lorg/json/JSONArray;

    invoke-direct {p4}, Lorg/json/JSONArray;-><init>()V

    .line 312
    invoke-virtual {p4, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p3

    const-string p4, "payload"

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 313
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "UTF-8"

    invoke-static {p3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 314
    new-instance p3, Ljava/net/URL;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/1/submit-listens"

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 315
    const-string p3, "POST"

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 316
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/16 p3, 0x2ee0

    .line 317
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 318
    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 319
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Token "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "Authorization"

    invoke-virtual {p0, p3, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    const-string p1, "Content-Type"

    const-string p3, "application/json; charset=utf-8"

    invoke-virtual {p0, p1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 322
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 323
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 324
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0xc8

    if-lt p1, p2, :cond_5

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_5

    .line 330
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/HubEnv;->readStreamUtf8(Ljava/io/InputStream;)Ljava/lang/String;

    .line 331
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    .line 326
    :cond_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-static {p2}, Laurabuyfix/HubEnv;->readStreamUtf8(Ljava/io/InputStream;)Ljava/lang/String;

    .line 327
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 328
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "LISTENBRAINZ_SUBMIT_FAILED:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static tick()V
    .locals 9

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 212
    sput-wide v0, Laurabuyfix/ListenBrainzHub;->lastTickElapsed:J

    .line 213
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v2

    .line 214
    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 215
    :cond_0
    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 216
    :goto_0
    sget-object v4, Laurabuyfix/ListenBrainzHub;->active:Laurabuyfix/ListenBrainzHub$Session;

    if-eqz v4, :cond_6

    .line 217
    iget-object v5, v4, Laurabuyfix/ListenBrainzHub$Session;->songKey:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_2

    .line 227
    :cond_2
    iget-wide v5, v4, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-gtz v3, :cond_3

    iget-wide v5, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    cmp-long v3, v5, v7

    if-lez v3, :cond_3

    iget-wide v5, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iput-wide v5, v4, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    .line 228
    :cond_3
    iget-boolean v2, v2, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    if-eqz v2, :cond_4

    .line 229
    iget-wide v2, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    cmp-long v2, v2, v7

    if-nez v2, :cond_5

    iput-wide v0, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    goto :goto_1

    .line 230
    :cond_4
    iget-wide v2, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    cmp-long v2, v2, v7

    if-eqz v2, :cond_5

    .line 231
    iget-wide v2, v4, Laurabuyfix/ListenBrainzHub$Session;->accumMs:J

    iget-wide v5, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    sub-long/2addr v0, v5

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-long/2addr v2, v0

    iput-wide v2, v4, Laurabuyfix/ListenBrainzHub$Session;->accumMs:J

    .line 232
    iput-wide v7, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    .line 234
    :cond_5
    :goto_1
    invoke-static {v4}, Laurabuyfix/ListenBrainzHub;->announceIfNeeded(Laurabuyfix/ListenBrainzHub$Session;)V

    .line 235
    invoke-static {v4}, Laurabuyfix/ListenBrainzHub;->maybeSubmit(Laurabuyfix/ListenBrainzHub$Session;)V

    return-void

    .line 218
    :cond_6
    :goto_2
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->flushCurrent()V

    .line 219
    new-instance v4, Laurabuyfix/ListenBrainzHub$Session;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Laurabuyfix/ListenBrainzHub$Session;-><init>(Laurabuyfix/ListenBrainzHub$1;)V

    .line 220
    iput-object v3, v4, Laurabuyfix/ListenBrainzHub$Session;->songKey:Ljava/lang/String;

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iput-object v3, v4, Laurabuyfix/ListenBrainzHub$Session;->title:Ljava/lang/String;

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iput-object v3, v4, Laurabuyfix/ListenBrainzHub$Session;->artist:Ljava/lang/String;

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iput-object v3, v4, Laurabuyfix/ListenBrainzHub$Session;->album:Ljava/lang/String;

    .line 221
    iget-wide v5, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iput-wide v5, v4, Laurabuyfix/ListenBrainzHub$Session;->durationMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v4, Laurabuyfix/ListenBrainzHub$Session;->startedAtWall:J

    .line 222
    iget-boolean v2, v2, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    if-eqz v2, :cond_7

    iput-wide v0, v4, Laurabuyfix/ListenBrainzHub$Session;->playingSinceElapsed:J

    .line 223
    :cond_7
    sput-object v4, Laurabuyfix/ListenBrainzHub;->active:Laurabuyfix/ListenBrainzHub$Session;

    .line 224
    invoke-static {v4}, Laurabuyfix/ListenBrainzHub;->announceIfNeeded(Laurabuyfix/ListenBrainzHub$Session;)V

    return-void
.end method

.method public static token()Ljava/lang/String;
    .locals 4

    .line 173
    const-string v0, ""

    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "token"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-static {v1}, Laurabuyfix/ListenBrainzHub;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method public static userName()Ljava/lang/String;
    .locals 3

    .line 102
    const-string v0, ""

    :try_start_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "user_name"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :catchall_0
    :goto_0
    return-object v0
.end method

.method public static validateTokenAsync(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/ListenBrainzHub$ValidateCallback;)V
    .locals 2

    .line 135
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Laurabuyfix/ListenBrainzHub$2;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/ListenBrainzHub$2;-><init>(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/ListenBrainzHub$ValidateCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
