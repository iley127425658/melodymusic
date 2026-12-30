.class public final Laurabuyfix/TagHub;
.super Ljava/lang/Object;
.source "TagHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/TagHub$LocalSong;,
        Laurabuyfix/TagHub$MatchInfo;
    }
.end annotation


# static fields
.field public static final FIELD_ORDER:[Ljava/lang/String;

.field private static volatile pendingGrantSender:Landroid/content/IntentSender;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 40
    const-string v7, "ALBUM_ARTIST"

    const-string v8, "RELEASE_DATE"

    const-string v0, "TITLE"

    const-string v1, "ARTIST"

    const-string v2, "ALBUM"

    const-string v3, "COMPOSER"

    const-string v4, "LYRICIST"

    const-string v5, "YEAR"

    const-string v6, "TRACK"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/TagHub;->FIELD_ORDER:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTags(Laurabuyfix/TagHub$LocalSong;Ljava/util/Map;[B)Ljava/lang/String;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/TagHub$LocalSong;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 335
    const-string v3, "mp3"

    const-string v4, "track"

    const-string v5, "year"

    const-string v6, "composer"

    const-string v7, "album"

    const-string v8, "artist"

    const-string v9, "title"

    .line 0
    const-string v10, " \u00b7 \u5df2\u5199\u5165\u97f3\u9891\u5185\u5d4c\u6807\u7b7e"

    const-string v11, "\u8865\u5168\uff1a"

    const-string v12, " \u00b7 "

    .line 335
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v13

    .line 336
    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    .line 337
    iget-object v15, v0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    invoke-static {v15}, Laurabuyfix/TagHub;->fileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v11

    .line 338
    iget-object v11, v0, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 340
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 342
    invoke-interface {v1, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v17
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v18, v13

    const-string v13, ""

    if-eqz v17, :cond_0

    :try_start_1
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v19, v10

    move-object/from16 v10, v17

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v11, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "\u6b4c\u540d "

    goto :goto_0

    :cond_0
    move-object/from16 v19, v10

    move-object v9, v13

    .line 343
    :goto_0
    invoke-interface {v1, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v11, v8, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\u6b4c\u624b "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 344
    :cond_1
    invoke-interface {v1, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v11, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\u4e13\u8f91 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 345
    :cond_2
    invoke-interface {v1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v11, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u4f5c\u66f2 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 346
    :cond_3
    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Laurabuyfix/TagHub;->first4Digits(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v11, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u5e74\u4efd "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 347
    :cond_4
    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_5

    :try_start_2
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "[^0-9]"

    invoke-virtual {v5, v6, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v11, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_5
    const/4 v4, 0x0

    .line 348
    :try_start_3
    iget-object v5, v0, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    invoke-virtual {v14, v5, v11, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 353
    :catchall_1
    :try_start_4
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_7

    const-string v5, "flac"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_1

    .line 361
    :cond_6
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5df2\u66f4\u65b0\u5a92\u4f53\u5e93\u6807\u7b7e"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_4

    .line 354
    :cond_7
    :goto_1
    iget-object v5, v0, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    invoke-static {v14, v5}, Laurabuyfix/TagHub;->readUriBytes(Landroid/content/ContentResolver;Landroid/net/Uri;)[B

    move-result-object v5

    if-eqz v5, :cond_b

    .line 355
    array-length v7, v5

    const/16 v8, 0x400

    if-le v7, v8, :cond_b

    .line 356
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-static {v5, v1, v2}, Laurabuyfix/AudioTagWriter;->tagMp3([BLjava/util/Map;[B)[B

    move-result-object v1

    goto :goto_2

    :cond_8
    invoke-static {v5, v1, v2}, Laurabuyfix/AudioTagWriter;->tagFlac([BLjava/util/Map;[B)[B

    move-result-object v1

    .line 357
    :goto_2
    iget-object v3, v0, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    invoke-static {v14, v3, v1}, Laurabuyfix/TagHub;->writeUriBytes(Landroid/content/ContentResolver;Landroid/net/Uri;[B)Z

    move-result v1

    if-eqz v1, :cond_a

    if-eqz v2, :cond_9

    .line 358
    const-string v13, "\u4e0e\u5c01\u9762"

    :cond_9
    move-object/from16 v3, v19

    invoke-virtual {v3, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_3

    .line 359
    :cond_a
    const-string v13, " \u00b7 \u6587\u4ef6\u5199\u6743\u9650\u53d7\u9650\uff08\u5df2\u5148\u66f4\u65b0\u5a92\u4f53\u5e93\uff09"

    :goto_3
    move v6, v1

    .line 364
    :cond_b
    :goto_4
    iget-object v0, v0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-static {v1, v0, v4, v4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 365
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    if-nez v6, :cond_c

    if-eqz v2, :cond_c

    const-string v0, "\u4ec5\u8865\u5168\u5c01\u9762"

    return-object v0

    .line 366
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_d
    const-string v1, "\u6807\u7b7e\u5df2\u540c\u6b65"

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object v0

    :catchall_2
    move-exception v0

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5199\u5165\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static batchRequestPermissionFromScan()Ljava/lang/String;
    .locals 8

    .line 419
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 420
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 421
    const-string v2, "external"

    invoke-static {v2}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 422
    const-string v2, "_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 424
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x64

    if-ge v2, v3, :cond_0

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v7, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 425
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 427
    :cond_1
    invoke-static {v0}, Laurabuyfix/TagHub;->requestBatchWritePermission(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 428
    const-string v0, "\u5df2\u5f39\u51fa\u7cfb\u7edf\u5199\u6743\u9650\u786e\u8ba4\u6846\uff0c\u6388\u6743\u540e\u70b9\u201c\u5f00\u59cb\u8865\u5168\u201d\u5373\u53ef"

    goto :goto_1

    :cond_2
    const-string v0, "\u5f53\u524d\u7cfb\u7edf\u65e0\u9700\u6216\u65e0\u6cd5\u6279\u91cf\u9884\u6388\u6743\uff08\u4f1a\u5728\u5199\u5165\u65f6\u9010\u9996\u8bf7\u6c42\uff09"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    return-object v0

    :catchall_0
    move-exception v0

    .line 429
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6743\u9650\u8bf7\u6c42\u5f02\u5e38\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static downloadCover(Ljava/lang/String;)[B
    .locals 8

    const-string v0, "https://"

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    .line 309
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    goto/16 :goto_3

    .line 311
    :cond_0
    :try_start_0
    const-string v2, "http://"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 314
    :cond_1
    :try_start_1
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v2, 0x1388

    .line 315
    :try_start_2
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x1f40

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 316
    const-string v2, "Referer"

    const-string v3, "y.qq.com"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "https://y.qq.com/"

    goto :goto_0

    :cond_2
    const-string p0, "https://music.163.com/"

    :goto_0
    invoke-virtual {v0, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    const-string p0, "User-Agent"

    const-string v2, "Mozilla/5.0"

    invoke-virtual {v0, p0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 v2, 0x190

    if-ge p0, v2, :cond_5

    .line 319
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 320
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x2000

    .line 321
    new-array v3, v3, [B

    const/4 v4, 0x0

    move v5, v4

    .line 323
    :goto_1
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3

    const/high16 v7, 0x600000

    if-ge v5, v7, :cond_3

    invoke-virtual {v2, v3, v4, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v5, v6

    goto :goto_1

    .line 324
    :cond_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 325
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_4

    .line 327
    :try_start_3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object p0

    :cond_5
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    :cond_7
    :goto_3
    return-object v1
.end method

.method private static enrichNeteaseDetailAndLyric(JLaurabuyfix/TagHub$MatchInfo;)V
    .locals 12

    .line 246
    const-string v0, "publishTime"

    const-string v1, "https://music.163.com/"

    .line 0
    const-string v2, "https://music.163.com/api/song/detail?ids="

    const-string v3, "https://music.163.com/api/song/lyric?id="

    const-string v4, "["

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xdac

    .line 246
    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 247
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "UTF-8"

    invoke-static {v4, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7, v1, v6}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 248
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 249
    const-string v2, "songs"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 250
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 251
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 252
    const-string v4, "album"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    const-wide/16 v8, 0x0

    .line 253
    invoke-virtual {v2, v0, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v4, v10, v8

    if-lez v4, :cond_0

    .line 254
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v8, Ljava/util/Date;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 255
    iput-object v0, p2, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    :catchall_0
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "&lv=1&kv=1&tv=-1"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v7, v1, v6}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 261
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 262
    const-string p0, "lrc"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 263
    const-string p1, ""

    if-eqz p0, :cond_1

    :try_start_2
    const-string v0, "lyric"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, p1

    .line 264
    :goto_0
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    :goto_1
    if-ge v5, v0, :cond_7

    aget-object v1, p0, v5

    .line 265
    const-string v2, "\\[\\d+:\\d+[.:]\\d+\\]"

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 266
    const-string v2, "\u4f5c\u8bcd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v3, "\uff1a"

    const/16 v4, 0x28

    if-nez v2, :cond_4

    :try_start_3
    const-string v2, "\u8bcd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 269
    :cond_2
    const-string v2, "\u4f5c\u66f2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "\u66f2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 270
    :cond_3
    const-string v2, "^(\u4f5c\u66f2|\u66f2)\\s*[:\uff1a]\\s*"

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 271
    iget-object v2, p2, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v4, :cond_5

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    iput-object v1, p2, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    goto :goto_3

    .line 267
    :cond_4
    :goto_2
    const-string v2, "^(\u4f5c\u8bcd|\u8bcd)\\s*[:\uff1a]\\s*"

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 268
    iget-object v2, p2, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v4, :cond_5

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    iput-object v1, p2, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    .line 273
    :cond_5
    :goto_3
    iget-object v1, p2, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    iget-object v1, p2, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-lez v1, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :catchall_1
    :cond_7
    :goto_4
    return-void
.end method

.method public static fileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 115
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x2e

    .line 116
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 117
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static fillOnlyBlank(Laurabuyfix/TagHub$LocalSong;Laurabuyfix/TagHub$MatchInfo;Z)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/TagHub$LocalSong;",
            "Laurabuyfix/TagHub$MatchInfo;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 294
    invoke-static {p1}, Laurabuyfix/TagHub;->nonBlankFields(Laurabuyfix/TagHub$MatchInfo;)Ljava/util/Map;

    move-result-object p1

    .line 295
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 296
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "TITLE"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "title"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    :cond_0
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/TagHub;->isBadArtist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ARTIST"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "artist"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    :cond_1
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->album:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "ALBUM"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "album"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_2
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->composer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "COMPOSER"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "composer"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :cond_3
    const-string v0, "LYRICIST"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "lyricist"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    :cond_4
    iget v0, p0, Laurabuyfix/TagHub$LocalSong;->year:I

    if-gtz v0, :cond_5

    const-string v0, "YEAR"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "year"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_5
    iget v0, p0, Laurabuyfix/TagHub$LocalSong;->track:I

    if-gtz v0, :cond_6

    const-string v0, "TRACK"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "track"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    :cond_6
    iget-object p0, p0, Laurabuyfix/TagHub$LocalSong;->albumArtist:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_7

    const-string p0, "ALBUM_ARTIST"

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v0, "album_artist"

    invoke-interface {p2, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    :cond_7
    const-string p0, "RELEASE_DATE"

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string p1, "release_date"

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    return-object p2
.end method

.method private static first4Digits(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 373
    const-string v0, "[^0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 374
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "2000"

    :goto_0
    return-object p0
.end method

.method public static hasFillable(Laurabuyfix/TagHub$LocalSong;Z)Z
    .locals 2

    .line 103
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 104
    :cond_0
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/TagHub;->isBadArtist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 105
    :cond_1
    iget-object v0, p0, Laurabuyfix/TagHub$LocalSong;->album:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    if-eqz p1, :cond_4

    .line 106
    iget-object p1, p0, Laurabuyfix/TagHub$LocalSong;->composer:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    iget p0, p0, Laurabuyfix/TagHub$LocalSong;->year:I

    if-gtz p0, :cond_4

    :cond_3
    return v1

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private static isBadArtist(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 111
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "<unknown>"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u672a\u77e5\u6b4c\u624b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static nonBlankFields(Laurabuyfix/TagHub$MatchInfo;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/TagHub$MatchInfo;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 279
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 280
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "TITLE"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    :cond_0
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "ARTIST"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_1
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->album:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    const-string v1, "ALBUM"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->album:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    :cond_2
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, "COMPOSER"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    :cond_3
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    const-string v1, "LYRICIST"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    :cond_4
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    const-string v1, "YEAR"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    :cond_5
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->track:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    const-string v1, "TRACK"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->track:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    :cond_6
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->albumArtist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    const-string v1, "ALBUM_ARTIST"

    iget-object v2, p0, Laurabuyfix/TagHub$MatchInfo;->albumArtist:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    :cond_7
    iget-object v1, p0, Laurabuyfix/TagHub$MatchInfo;->releaseDate:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_8

    const-string v1, "RELEASE_DATE"

    iget-object p0, p0, Laurabuyfix/TagHub$MatchInfo;->releaseDate:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    return-object v0
.end method

.method private static normalizeText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 123
    const-string p0, ""

    return-object p0

    .line 124
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 126
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 127
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readUriBytes(Landroid/content/ContentResolver;Landroid/net/Uri;)[B
    .locals 6

    const/4 v0, 0x0

    .line 379
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 381
    :cond_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const v1, 0x8000

    .line 382
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 384
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    const/high16 v5, 0x10000000

    if-ge v3, v5, :cond_1

    invoke-virtual {p1, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v3, v4

    goto :goto_0

    .line 385
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 386
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method public static requestBatchWritePermission(Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 407
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 408
    :cond_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1

    .line 409
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p0}, Landroid/provider/MediaStore;->createWriteRequest(Landroid/content/ContentResolver;Ljava/util/Collection;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v2

    .line 410
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v3, 0x7a12

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 412
    invoke-virtual/range {v1 .. v7}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_2
    :goto_0
    return v0
.end method

.method public static scanSongs(ZI)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI)",
            "Ljava/util/List<",
            "Laurabuyfix/TagHub$LocalSong;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 66
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 68
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 69
    const-string v1, "external"

    invoke-static {v1}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 70
    const-string v11, "track"

    const-string v12, "album_id"

    const-string v3, "_id"

    const-string v4, "title"

    const-string v5, "artist"

    const-string v6, "album"

    const-string v7, "_data"

    const-string v8, "duration"

    const-string v9, "composer"

    const-string v10, "year"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x0

    .line 78
    :try_start_0
    const-string v5, "is_music!=0"

    const-string v7, "title COLLATE NOCASE ASC"

    const/4 v6, 0x0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v8, :cond_2

    if-eqz v8, :cond_1

    .line 92
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0

    .line 80
    :cond_2
    :goto_0
    :try_start_1
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, p1, :cond_3

    .line 81
    new-instance v2, Laurabuyfix/TagHub$LocalSong;

    invoke-direct {v2}, Laurabuyfix/TagHub$LocalSong;-><init>()V

    const/4 v3, 0x0

    .line 82
    invoke-interface {v8, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Laurabuyfix/TagHub$LocalSong;->id:J

    .line 83
    iget-wide v3, v2, Laurabuyfix/TagHub$LocalSong;->id:J

    invoke-static {v1, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    const/4 v3, 0x1

    .line 84
    invoke-static {v8, v3}, Laurabuyfix/TagHub;->strCol(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-static {v8, v3}, Laurabuyfix/TagHub;->strCol(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-static {v8, v3}, Laurabuyfix/TagHub;->strCol(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->album:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-static {v8, v3}, Laurabuyfix/TagHub;->strCol(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    const/4 v3, 0x5

    .line 85
    invoke-interface {v8, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Laurabuyfix/TagHub$LocalSong;->durationMs:J

    const/4 v3, 0x6

    .line 86
    invoke-static {v8, v3}, Laurabuyfix/TagHub;->strCol(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->composer:Ljava/lang/String;

    const/4 v3, 0x7

    invoke-interface {v8, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    long-to-int v3, v3

    iput v3, v2, Laurabuyfix/TagHub$LocalSong;->year:I

    const/16 v3, 0x8

    invoke-interface {v8, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    long-to-int v3, v3

    iput v3, v2, Laurabuyfix/TagHub$LocalSong;->track:I

    .line 87
    iget-object v3, v2, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/TagHub$LocalSong;->albumArtist:Ljava/lang/String;

    .line 89
    invoke-static {v2, p0}, Laurabuyfix/TagHub;->hasFillable(Laurabuyfix/TagHub$LocalSong;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_3
    if-eqz v8, :cond_4

    goto :goto_1

    :catchall_0
    if-eqz v8, :cond_4

    .line 92
    :goto_1
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    :cond_4
    return-object v0
.end method

.method public static scoreMatch(Laurabuyfix/TagHub$LocalSong;Laurabuyfix/TagHub$MatchInfo;)I
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 133
    :cond_0
    iget-object v1, p0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, ""

    goto :goto_0

    :cond_2
    iget-object v2, p0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    :goto_0
    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/TagHub;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-static {v1}, Laurabuyfix/TagHub;->normalizeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 134
    iget-object v2, p1, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/TagHub;->normalizeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 135
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_5

    .line 136
    :cond_3
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v0, 0x32

    goto :goto_3

    .line 137
    :cond_4
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    return v0

    :cond_6
    :goto_2
    const/16 v0, 0x1e

    .line 140
    :goto_3
    iget-object v1, p0, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/TagHub;->normalizeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/TagHub;->normalizeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 141
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9

    .line 142
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    add-int/lit8 v0, v0, 0x23

    goto :goto_4

    .line 143
    :cond_7
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    :cond_8
    add-int/lit8 v0, v0, 0x19

    goto :goto_4

    :cond_9
    add-int/lit8 v0, v0, 0xa

    .line 146
    :cond_a
    :goto_4
    iget-wide v1, p0, Laurabuyfix/TagHub$LocalSong;->durationMs:J

    const-wide/16 v3, 0x3e8

    cmp-long v1, v1, v3

    if-lez v1, :cond_e

    iget-wide v1, p1, Laurabuyfix/TagHub$MatchInfo;->durationMs:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_e

    .line 147
    iget-wide v1, p0, Laurabuyfix/TagHub$LocalSong;->durationMs:J

    iget-wide p0, p1, Laurabuyfix/TagHub$MatchInfo;->durationMs:J

    sub-long/2addr v1, p0

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    const-wide/16 v1, 0x7d0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_b

    add-int/lit8 v0, v0, 0x14

    goto :goto_5

    :cond_b
    const-wide/16 v1, 0x1388

    cmp-long v1, p0, v1

    if-gtz v1, :cond_c

    add-int/lit8 v0, v0, 0xa

    goto :goto_5

    :cond_c
    const-wide/16 v1, 0x2ee0

    cmp-long p0, p0, v1

    if-gtz p0, :cond_d

    add-int/lit8 v0, v0, -0xf

    goto :goto_5

    :cond_d
    add-int/lit8 v0, v0, -0x28

    :cond_e
    :goto_5
    return v0
.end method

.method public static searchCandidates(Laurabuyfix/TagHub$LocalSong;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/TagHub$LocalSong;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/TagHub$MatchInfo;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 162
    const-string v1, "UTF-8"

    const-string v2, "name"

    .line 0
    const-string v3, "https://music.163.com/api/cloudsearch/pc?s="

    .line 162
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 163
    iget-object v5, v0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const-string v6, ""

    if-lez v5, :cond_0

    iget-object v5, v0, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    goto :goto_1

    :cond_0
    new-instance v5, Ljava/io/File;

    iget-object v7, v0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    if-nez v7, :cond_1

    move-object v7, v6

    goto :goto_0

    :cond_1
    iget-object v7, v0, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    :goto_0
    invoke-direct {v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/TagHub;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 164
    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const-string v8, " "

    if-lez v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Laurabuyfix/TagHub$LocalSong;->artist:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_2
    move-object v5, v6

    :goto_2
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x2f

    const/16 v10, 0x1194

    const/4 v11, 0x0

    .line 168
    :try_start_0
    invoke-static {v5, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 169
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&type=1&limit=8"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v13, "https://music.163.com/"

    invoke-static {v3, v10, v13, v11}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 170
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "result"

    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 171
    const-string v13, "songs"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_3

    :cond_3
    move-object v3, v11

    :goto_3
    if-eqz v3, :cond_e

    const/4 v13, 0x0

    .line 173
    :goto_4
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v15, 0x5

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-ge v13, v14, :cond_e

    .line 174
    invoke-virtual {v3, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v14, :cond_4

    goto/16 :goto_7

    .line 176
    :cond_4
    new-instance v15, Laurabuyfix/TagHub$MatchInfo;

    invoke-direct {v15}, Laurabuyfix/TagHub$MatchInfo;-><init>()V

    .line 177
    const-string v10, "\u7f51\u6613\u4e91"

    iput-object v10, v15, Laurabuyfix/TagHub$MatchInfo;->source:Ljava/lang/String;

    .line 178
    invoke-virtual {v14, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v15, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    .line 179
    const-string v10, "ar"

    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-eqz v10, :cond_7

    .line 181
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    .line 182
    :goto_5
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v7, v12, :cond_6

    if-lez v7, :cond_5

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v12, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 183
    :cond_6
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    .line 184
    iget-object v7, v15, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    iput-object v7, v15, Laurabuyfix/TagHub$MatchInfo;->albumArtist:Ljava/lang/String;

    .line 186
    :cond_7
    const-string v7, "al"

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_8

    .line 187
    invoke-virtual {v7, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v15, Laurabuyfix/TagHub$MatchInfo;->album:Ljava/lang/String;

    const-string v10, "picUrl"

    invoke-virtual {v7, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v15, Laurabuyfix/TagHub$MatchInfo;->coverUrl:Ljava/lang/String;

    .line 188
    :cond_8
    const-string v10, "dt"

    const-wide/16 v11, 0x0

    invoke-virtual {v14, v10, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    iput-wide v9, v15, Laurabuyfix/TagHub$MatchInfo;->durationMs:J

    if-eqz v7, :cond_9

    .line 189
    const-string v9, "publishTime"

    invoke-virtual {v7, v9, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    goto :goto_6

    :cond_9
    move-wide v9, v11

    :goto_6
    cmp-long v7, v9, v11

    if-lez v7, :cond_a

    .line 190
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v11, "yyyy"

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;

    .line 191
    :cond_a
    const-string v7, "no"

    const/4 v9, 0x0

    invoke-virtual {v14, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-lez v7, :cond_b

    .line 192
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Laurabuyfix/TagHub$MatchInfo;->track:Ljava/lang/String;

    .line 193
    :cond_b
    const-string v7, "id"

    const-wide/16 v9, 0x0

    invoke-virtual {v14, v7, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    cmp-long v7, v11, v9

    if-lez v7, :cond_c

    const/4 v7, 0x3

    if-ge v13, v7, :cond_c

    .line 194
    invoke-static {v11, v12, v15}, Laurabuyfix/TagHub;->enrichNeteaseDetailAndLyric(JLaurabuyfix/TagHub$MatchInfo;)V

    .line 195
    :cond_c
    invoke-static {v0, v15}, Laurabuyfix/TagHub;->scoreMatch(Laurabuyfix/TagHub$LocalSong;Laurabuyfix/TagHub$MatchInfo;)I

    move-result v7

    iput v7, v15, Laurabuyfix/TagHub$MatchInfo;->score:I

    .line 196
    iget v7, v15, Laurabuyfix/TagHub$MatchInfo;->score:I

    const/16 v9, 0x32

    if-lt v7, v9, :cond_d

    invoke-interface {v4, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_d
    :goto_7
    add-int/lit8 v13, v13, 0x1

    const/16 v9, 0x2f

    const/16 v10, 0x1194

    const/4 v11, 0x0

    goto/16 :goto_4

    .line 202
    :catchall_0
    :cond_e
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    const/4 v3, 0x0

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/TagHub$MatchInfo;

    iget v3, v7, Laurabuyfix/TagHub$MatchInfo;->score:I

    const/16 v7, 0x5f

    if-ge v3, v7, :cond_19

    .line 205
    :cond_f
    :try_start_1
    invoke-static {v5, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&w="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&p=1&n=6&cr=1"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "https://y.qq.com/"

    const/16 v5, 0x1194

    const/4 v7, 0x0

    invoke-static {v1, v5, v3, v7}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 207
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "data"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 208
    const-string v3, "song"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_8

    :cond_10
    move-object v1, v7

    :goto_8
    if-eqz v1, :cond_11

    .line 209
    const-string v3, "list"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    goto :goto_9

    :cond_11
    move-object v11, v7

    :goto_9
    if-eqz v11, :cond_19

    const/4 v9, 0x0

    .line 211
    :goto_a
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v3, 0x4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v9, v1, :cond_19

    .line 212
    invoke-virtual {v11, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_12

    const/16 v3, 0x32

    const/4 v7, 0x0

    const/16 v13, 0x2f

    goto/16 :goto_f

    .line 214
    :cond_12
    new-instance v5, Laurabuyfix/TagHub$MatchInfo;

    invoke-direct {v5}, Laurabuyfix/TagHub$MatchInfo;-><init>()V

    .line 215
    const-string v7, "QQ\u97f3\u4e50"

    iput-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->source:Ljava/lang/String;

    .line 216
    const-string v7, "songname"

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "&nbsp;"

    invoke-virtual {v7, v10, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    .line 217
    const-string v7, "singer"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_15

    .line 219
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    .line 220
    :goto_b
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_14

    if-lez v12, :cond_13

    const/16 v13, 0x2f

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_c

    :cond_13
    const/16 v13, 0x2f

    :goto_c
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v14, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, 0x1

    goto :goto_b

    :cond_14
    const/16 v13, 0x2f

    .line 221
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    iget-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    iput-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->albumArtist:Ljava/lang/String;

    goto :goto_d

    :cond_15
    const/16 v13, 0x2f

    .line 223
    :goto_d
    const-string v7, "album"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_16

    .line 225
    invoke-virtual {v7, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v5, Laurabuyfix/TagHub$MatchInfo;->album:Ljava/lang/String;

    .line 226
    const-string v10, "mid"

    invoke-virtual {v7, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 227
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_16

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://y.qq.com/music/photo_new/T002R500x500M000"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".jpg"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Laurabuyfix/TagHub$MatchInfo;->coverUrl:Ljava/lang/String;

    .line 229
    :cond_16
    const-string v7, "interval"

    const/4 v10, 0x0

    invoke-virtual {v1, v7, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    int-to-long v14, v7

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    iput-wide v14, v5, Laurabuyfix/TagHub$MatchInfo;->durationMs:J

    .line 230
    const-string v7, "publictime"

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 231
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v3, :cond_17

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;

    iput-object v1, v5, Laurabuyfix/TagHub$MatchInfo;->releaseDate:Ljava/lang/String;

    goto :goto_e

    :cond_17
    const/4 v7, 0x0

    .line 232
    :goto_e
    invoke-static {v0, v5}, Laurabuyfix/TagHub;->scoreMatch(Laurabuyfix/TagHub$LocalSong;Laurabuyfix/TagHub$MatchInfo;)I

    move-result v1

    iput v1, v5, Laurabuyfix/TagHub$MatchInfo;->score:I

    .line 233
    iget v1, v5, Laurabuyfix/TagHub$MatchInfo;->score:I

    const/16 v3, 0x32

    if-lt v1, v3, :cond_18

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_18
    :goto_f
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_a

    .line 238
    :catchall_1
    :cond_19
    new-instance v0, Laurabuyfix/TagHub$1;

    invoke-direct {v0}, Laurabuyfix/TagHub$1;-><init>()V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v4
.end method

.method private static strCol(Landroid/database/Cursor;I)Ljava/lang/String;
    .locals 0

    .line 97
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "<unknown>"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 157
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 158
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static writeUriBytes(Landroid/content/ContentResolver;Landroid/net/Uri;[B)Z
    .locals 2

    const/4 v0, 0x0

    .line 392
    :try_start_0
    const-string v1, "rwt"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    .line 394
    :cond_0
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 395
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 396
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    .line 400
    :catchall_0
    :try_start_1
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/TagHub;->requestBatchWritePermission(Ljava/util/List;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return v0
.end method
