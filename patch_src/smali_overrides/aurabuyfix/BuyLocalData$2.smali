.class final Laurabuyfix/BuyLocalData$2;
.super Ljava/lang/Object;
.source "BuyLocalData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyLocalData;->refresh(Ljava/lang/String;Laurabuyfix/BuyLocalData$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/BuyLocalData$Callback;

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/BuyLocalData$Callback;Ljava/lang/String;)V
    .locals 0

    .line 214
    iput-object p1, p0, Laurabuyfix/BuyLocalData$2;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    iput-object p2, p0, Laurabuyfix/BuyLocalData$2;->val$kind:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 30

    move-object/from16 v1, p0

    const-string v0, "data"

    const-string v2, "subcode"

    const-string v3, "code"

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 219
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyLocalData;->readMergedCookie()Ljava/lang/String;

    move-result-object v8

    .line 220
    invoke-static {v8}, Laurabuyfix/BuyLocalData;->access$000(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const/4 v10, 0x5

    new-array v10, v10, [Ljava/lang/String;

    const-string v11, "qqmusic_uin"

    aput-object v11, v10, v6

    const-string v11, "uin"

    aput-object v11, v10, v5

    const-string v11, "p_uin"

    const/4 v12, 0x2

    aput-object v11, v10, v12

    const-string v11, "wxuin"

    const/4 v13, 0x3

    aput-object v11, v10, v13

    const-string v11, "musicid"

    const/4 v13, 0x4

    aput-object v11, v10, v13

    .line 221
    invoke-static {v9, v10}, Laurabuyfix/BuyLocalData;->access$100(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "^o"

    .line 222
    invoke-virtual {v10, v11, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "[^0-9]"

    invoke-virtual {v10, v11, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 223
    invoke-static {v9}, Laurabuyfix/BuyLocalData;->access$200(Ljava/util/Map;)Ljava/util/List;

    move-result-object v9

    .line 224
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :cond_1e

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_0

    goto/16 :goto_1a

    :cond_0
    const-string v11, "albums"

    .line 228
    iget-object v13, v1, Laurabuyfix/BuyLocalData$2;->val$kind:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    move v12, v5

    :cond_1
    if-eqz v11, :cond_2

    const-string v11, "albumlist"

    goto :goto_0

    :cond_2
    const-string v11, "songlist"

    .line 231
    :goto_0
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    move v14, v6

    move v15, v14

    move/from16 v16, v15

    :goto_1
    const-string v7, "total"

    const/16 v5, 0x1388

    if-ge v14, v5, :cond_1b

    :try_start_1
    const-string v17, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    move v5, v6

    move/from16 v19, v5

    move/from16 v20, v19

    move-object/from16 v18, v17

    const/16 v17, 0x0

    .line 244
    :goto_2
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_15

    add-int v6, v16, v5

    .line 245
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v21

    move-object/from16 v22, v4

    rem-int v4, v6, v21

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 246
    invoke-static {v4}, Laurabuyfix/BuyLocalData;->access$400(Ljava/lang/String;)I

    move-result v4

    move/from16 v21, v5

    int-to-long v4, v4

    const-wide v23, 0xffffffffL

    and-long v4, v4, v23

    .line 247
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v15

    const-string v15, "https://c.y.qq.com/shop/fcgi-bin/fcg_get_order?from=1&cmd=sales_album&type="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, "&uin="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-static {v10}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "&start="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, "&num=100&platform=yqq&ct=24&cv=4747474&inCharset=utf-8&outCharset=utf-8&notice=0&needNewCode=1&format=json&g_tk="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v15, "&g_tk_new_20200303="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "&_="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    .line 253
    :try_start_2
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    const/16 v4, 0x2ee0

    .line 254
    :try_start_3
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x3a98

    .line 255
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x0

    .line 256
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 v4, 0x1

    .line 257
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v4, "Cookie"

    .line 258
    invoke-virtual {v1, v4, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Referer"

    const-string v5, "https://y.qq.com/n/ryqq/profile"

    .line 259
    invoke-virtual {v1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Origin"

    const-string v5, "https://y.qq.com"

    .line 260
    invoke-virtual {v1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Accept"

    const-string v5, "application/json, text/plain, */*"

    .line 261
    invoke-virtual {v1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0 (Linux; Android 15) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0 Mobile Safari/537.36"

    .line 262
    invoke-virtual {v1, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x190

    const/16 v15, 0xc8

    if-lt v4, v15, :cond_3

    if-ge v4, v5, :cond_3

    .line 264
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5, v1}, Laurabuyfix/NetMeter;->wrapHttpStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v5

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    :goto_3
    if-eqz v5, :cond_4

    .line 265
    invoke-static {v5}, Laurabuyfix/BuyLocalData;->access$500(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v25
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_4

    :cond_4
    move-object/from16 v25, v22

    :goto_4
    if-eqz v5, :cond_5

    .line 266
    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    :cond_5
    if-lt v4, v15, :cond_10

    const/16 v5, 0x190

    if-lt v4, v5, :cond_6

    goto/16 :goto_f

    .line 271
    :cond_6
    :try_start_5
    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, "{"

    .line 272
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const/16 v5, 0x28

    .line 273
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/16 v15, 0x29

    .line 274
    invoke-virtual {v4, v15}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v15

    if-ltz v5, :cond_7

    if-le v15, v5, :cond_7

    add-int/lit8 v5, v5, 0x1

    .line 275
    invoke-virtual {v4, v5, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 277
    :cond_7
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const v4, -0xf423f

    .line 278
    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    invoke-virtual {v5, v3, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    const-string v4, "\u63a5\u53e3\u8fd4\u56de code="

    move-object/from16 v26, v8

    const-string v8, "code="

    move-object/from16 v27, v10

    const-string v10, "msg"

    move/from16 v28, v12

    const-string v12, "message"

    if-nez v15, :cond_d

    .line 279
    :try_start_6
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v29

    if-eqz v29, :cond_d

    .line 280
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 281
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_8

    const v15, -0xf423f

    invoke-virtual {v5, v3, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    goto :goto_5

    :cond_8
    const/4 v15, 0x0

    invoke-virtual {v5, v2, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v24

    move/from16 v15, v24

    :goto_5
    if-nez v15, :cond_b

    .line 283
    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_9

    :goto_6
    move-object/from16 v17, v4

    goto :goto_7

    .line 284
    :cond_9
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    goto :goto_6

    :goto_7
    const/4 v4, 0x0

    .line 285
    invoke-virtual {v5, v7, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v20
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 287
    :try_start_7
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    rem-int v16, v6, v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v1, :cond_a

    .line 301
    :try_start_8
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    :cond_a
    move-object/from16 v1, v17

    const/16 v19, 0x1

    goto/16 :goto_14

    :catchall_2
    const/16 v19, 0x1

    goto/16 :goto_10

    .line 290
    :cond_b
    :try_start_9
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 291
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_c

    :goto_8
    const/16 v4, 0x3e8

    goto :goto_9

    :cond_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_8

    :goto_9
    if-eq v15, v4, :cond_f

    :goto_a
    const/16 v4, -0x3e8

    goto :goto_d

    .line 294
    :cond_d
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 295
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_e

    :goto_b
    const/16 v4, 0x3e8

    goto :goto_c

    :cond_e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move-object v5, v4

    goto :goto_b

    :goto_c
    if-eq v15, v4, :cond_f

    goto :goto_a

    :cond_f
    :goto_d
    if-eqz v1, :cond_12

    .line 301
    :goto_e
    :try_start_a
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_11

    :cond_10
    :goto_f
    move-object/from16 v26, v8

    move-object/from16 v27, v10

    move/from16 v28, v12

    .line 268
    :try_start_b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "HTTP "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    if-eqz v1, :cond_11

    .line 301
    :try_start_c
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    :cond_11
    move-object/from16 v18, v4

    goto :goto_12

    :catchall_4
    move-object/from16 v26, v8

    move-object/from16 v27, v10

    move/from16 v28, v12

    goto :goto_10

    :catchall_5
    move-object/from16 v26, v8

    move-object/from16 v27, v10

    move/from16 v28, v12

    const/4 v1, 0x0

    :catchall_6
    :goto_10
    :try_start_d
    const-string v5, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    if-eqz v1, :cond_12

    goto :goto_e

    :catchall_7
    :cond_12
    :goto_11
    move-object/from16 v18, v5

    if-eqz v19, :cond_13

    goto :goto_13

    :cond_13
    :goto_12
    add-int/lit8 v5, v21, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v22

    move/from16 v15, v23

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move/from16 v12, v28

    goto/16 :goto_2

    :catchall_8
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_14

    :try_start_e
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 302
    :catchall_9
    :cond_14
    :try_start_f
    throw v2

    :cond_15
    move-object/from16 v22, v4

    move-object/from16 v26, v8

    move-object/from16 v27, v10

    move/from16 v28, v12

    move/from16 v23, v15

    :goto_13
    move-object/from16 v1, v17

    :goto_14
    if-nez v19, :cond_16

    move/from16 v15, v23

    const/4 v0, 0x0

    goto :goto_18

    :cond_16
    const/4 v4, 0x0

    .line 310
    :goto_15
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_17

    .line 311
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v13, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_17
    if-gtz v20, :cond_18

    .line 313
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v20

    :cond_18
    move/from16 v4, v20

    move/from16 v6, v23

    .line 314
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 315
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 316
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0x64

    if-lt v5, v6, :cond_1a

    if-ge v4, v15, :cond_1a

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/2addr v4, v14

    const/16 v5, 0x1388

    if-ge v4, v5, :cond_1a

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_19

    goto :goto_16

    .line 320
    :cond_19
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    add-int/2addr v14, v1

    const/4 v5, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v22

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move/from16 v12, v28

    const/4 v6, 0x0

    goto/16 :goto_1

    :cond_1a
    :goto_16
    const/4 v0, 0x1

    goto :goto_17

    :catchall_a
    const/4 v0, 0x0

    move-object/from16 v1, p0

    goto :goto_1c

    :cond_1b
    move v6, v15

    const/4 v0, 0x0

    :goto_17
    const/16 v18, 0x0

    :goto_18
    if-eqz v0, :cond_1d

    .line 324
    :try_start_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "items"

    .line 325
    invoke-virtual {v0, v1, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-lez v15, :cond_1c

    goto :goto_19

    .line 326
    :cond_1c
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    :goto_19
    invoke-virtual {v0, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ts"

    .line 327
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 328
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    move-object/from16 v1, p0

    .line 329
    :try_start_11
    iget-object v2, v1, Laurabuyfix/BuyLocalData$2;->val$kind:Ljava/lang/String;

    invoke-static {v2, v0}, Laurabuyfix/BuyLocalData;->access$600(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    goto :goto_1d

    :catchall_b
    move-object/from16 v1, p0

    goto :goto_1b

    :cond_1d
    move-object/from16 v1, p0

    const/4 v0, 0x0

    goto :goto_1d

    .line 225
    :cond_1e
    :goto_1a
    :try_start_12
    iget-object v0, v1, Laurabuyfix/BuyLocalData$2;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    const-string v2, "\u672a\u68c0\u6d4b\u5230 QQ \u97f3\u4e50\u767b\u5f55\u72b6\u6001\uff0c\u8bf7\u5148\u5728\u300c\u6211\u7684\u300d\u4e2d\u767b\u5f55\u540e\u518d\u5237\u65b0"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2}, Laurabuyfix/BuyLocalData;->access$300(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    return-void

    :catchall_c
    :goto_1b
    const/4 v0, 0x0

    :catchall_d
    :goto_1c
    const-string v18, "\u5237\u65b0\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    :goto_1d
    if-eqz v0, :cond_1f

    .line 335
    iget-object v1, v1, Laurabuyfix/BuyLocalData$2;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Laurabuyfix/BuyLocalData;->access$300(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V

    goto :goto_1f

    :cond_1f
    const/4 v3, 0x0

    .line 337
    iget-object v0, v1, Laurabuyfix/BuyLocalData$2;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    if-eqz v18, :cond_20

    goto :goto_1e

    :cond_20
    const-string v18, "\u5237\u65b0\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    :goto_1e
    move-object/from16 v1, v18

    const/4 v2, 0x0

    invoke-static {v0, v2, v3, v1}, Laurabuyfix/BuyLocalData;->access$300(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V

    :goto_1f
    return-void
.end method
