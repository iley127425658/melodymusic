.class public final Lvb3;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"


# static fields
.field public static final j:Ljava/util/List;

.field public static final k:Ljava/util/List;

.field public static final l:Ljava/util/List;


# instance fields
.field public final a:Lbtm/m/auraplayer/AuraApplication;

.field public final b:Lpt;

.field public final c:Lcom/md3music/premium/KugouApiService;

.field public volatile d:I

.field public volatile e:Z

.field public volatile f:Ljava/lang/String;

.field public volatile g:J

.field public final h:Lov6;

.field public volatile i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    .line 1
    const-string v17, "oriSongName"

    .line 2
    .line 3
    const-string v18, "remark"

    .line 4
    .line 5
    const-string v1, "SongName"

    .line 6
    .line 7
    const-string v2, "songname"

    .line 8
    .line 9
    const-string v3, "song_name"

    .line 10
    .line 11
    const-string v4, "songName"

    .line 12
    .line 13
    const-string v5, "title"

    .line 14
    .line 15
    const-string v6, "ori_audio_name"

    .line 16
    .line 17
    const-string v7, "FileName"

    .line 18
    .line 19
    const-string v8, "filename"

    .line 20
    .line 21
    const-string v9, "audio_name"

    .line 22
    .line 23
    const-string v10, "audioName"

    .line 24
    .line 25
    const-string v11, "song_title"

    .line 26
    .line 27
    const-string v12, "songTitle"

    .line 28
    .line 29
    const-string v13, "songtitle"

    .line 30
    .line 31
    const-string v14, "audio_title"

    .line 32
    .line 33
    const-string v15, "title_name"

    .line 34
    .line 35
    const-string v16, "name"

    .line 36
    .line 37
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Lvb3;->j:Ljava/util/List;

    .line 46
    .line 47
    const-string v5, "song_info"

    .line 48
    .line 49
    const-string v6, "base"

    .line 50
    .line 51
    const-string v1, "album_info"

    .line 52
    .line 53
    const-string v2, "albuminfo"

    .line 54
    .line 55
    const-string v3, "audio"

    .line 56
    .line 57
    const-string v4, "audio_info"

    .line 58
    .line 59
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    sput-object v0, Lvb3;->k:Ljava/util/List;

    .line 68
    .line 69
    const-string v0, "song_info"

    .line 70
    .line 71
    const-string v1, "base"

    .line 72
    .line 73
    const-string v2, "audio"

    .line 74
    .line 75
    const-string v3, "audio_info"

    .line 76
    .line 77
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    sput-object v0, Lvb3;->l:Ljava/util/List;

    .line 86
    .line 87
    return-void
.end method

.method public constructor <init>(Lbtm/m/auraplayer/AuraApplication;Lpt;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lvb3;->a:Lbtm/m/auraplayer/AuraApplication;

    .line 5
    .line 6
    iput-object p2, p0, Lvb3;->b:Lpt;

    .line 7
    .line 8
    new-instance p1, Lcom/md3music/premium/KugouApiService;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lvb3;->c:Lcom/md3music/premium/KugouApiService;

    .line 14
    .line 15
    const-string p1, ""

    .line 16
    .line 17
    iput-object p1, p0, Lvb3;->f:Ljava/lang/String;

    .line 18
    .line 19
    new-instance p2, Lu03;

    .line 20
    .line 21
    const/16 v0, 0xa

    .line 22
    .line 23
    invoke-direct {p2, v0}, Lu03;-><init>(I)V

    .line 24
    .line 25
    .line 26
    new-instance v0, Lov6;

    .line 27
    .line 28
    invoke-direct {v0, p2}, Lov6;-><init>(Llc2;)V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lvb3;->h:Lov6;

    .line 32
    .line 33
    iput-object p1, p0, Lvb3;->i:Ljava/lang/String;

    .line 34
    .line 35
    return-void
.end method

.method public static varargs A(Lorg/json/JSONObject;[Ljava/lang/String;)J
    .locals 6

    .line 1
    array-length v0, p1

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    if-ge v1, v0, :cond_1

    .line 6
    .line 7
    aget-object v4, p1, v1

    .line 8
    .line 9
    invoke-virtual {p0, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 10
    .line 11
    .line 12
    move-result-wide v4

    .line 13
    cmp-long v2, v4, v2

    .line 14
    .line 15
    if-lez v2, :cond_0

    .line 16
    .line 17
    return-wide v4

    .line 18
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    return-wide v2
.end method

.method public static B(Lorg/json/JSONObject;Ljava/util/List;Z)Lorg/json/JSONObject;
    .locals 5

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_3

    .line 15
    .line 16
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    if-nez v1, :cond_1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_0

    .line 41
    .line 42
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    check-cast v3, Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-nez v4, :cond_2

    .line 53
    .line 54
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_3
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    if-eqz v1, :cond_6

    .line 74
    .line 75
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    check-cast v1, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    if-eqz p2, :cond_5

    .line 86
    .line 87
    if-eqz v2, :cond_4

    .line 88
    .line 89
    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    if-nez v3, :cond_4

    .line 96
    .line 97
    const-string v3, ""

    .line 98
    .line 99
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result v3

    .line 103
    if-eqz v3, :cond_5

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_5
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 107
    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_6
    return-object v0
.end method

.method public static synthetic D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;
    .locals 6

    .line 1
    and-int/lit8 v0, p5, 0x2

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p2, Lcy1;->i:Lcy1;

    .line 6
    .line 7
    :cond_0
    move-object v2, p2

    .line 8
    and-int/lit8 p2, p5, 0x4

    .line 9
    .line 10
    if-eqz p2, :cond_1

    .line 11
    .line 12
    const/4 p3, 0x0

    .line 13
    :cond_1
    move v3, p3

    .line 14
    const/4 v4, 0x0

    .line 15
    move-object v0, p0

    .line 16
    move-object v1, p1

    .line 17
    move-object v5, p4

    .line 18
    invoke-virtual/range {v0 .. v5}, Lvb3;->C(Ljava/lang/String;Ljava/util/Map;ZZLn81;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public static H(Lorg/json/JSONObject;)Z
    .locals 5

    .line 1
    const-string v0, "error_code"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-string v0, "errcode"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const-string v0, "status"

    .line 33
    .line 34
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const/4 v3, 0x1

    .line 39
    if-eqz v1, :cond_2

    .line 40
    .line 41
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    const/16 v4, 0xc8

    .line 46
    .line 47
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    filled-new-array {v1, v4}, [Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-static {v1}, Lml;->R0([Ljava/lang/Object;)Ljava/util/Set;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 60
    .line 61
    .line 62
    move-result p0

    .line 63
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    if-nez p0, :cond_2

    .line 72
    .line 73
    :goto_0
    return v2

    .line 74
    :cond_2
    return v3
.end method

.method public static N(Lorg/json/JSONObject;)Ls93;
    .locals 15

    .line 1
    const-string v0, "musiclib_id"

    .line 2
    .line 3
    const-string v1, "id"

    .line 4
    .line 5
    const-string v2, "albumid"

    .line 6
    .line 7
    const-string v3, "album_id"

    .line 8
    .line 9
    const-string v4, "AlbumID"

    .line 10
    .line 11
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {p0, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const/4 v2, 0x0

    .line 20
    if-nez v1, :cond_0

    .line 21
    .line 22
    return-object v2

    .line 23
    :cond_0
    const-string v0, "name"

    .line 24
    .line 25
    const-string v3, "title"

    .line 26
    .line 27
    const-string v4, "album_name"

    .line 28
    .line 29
    const-string v5, "AlbumName"

    .line 30
    .line 31
    const-string v6, "albumname"

    .line 32
    .line 33
    filled-new-array {v4, v5, v6, v0, v3}, [Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-static {p0, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    const-string v3, ""

    .line 42
    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    move-object v0, v3

    .line 46
    :cond_1
    invoke-static {v0}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v11, "ImgUrl"

    .line 51
    .line 52
    const-string v12, "cover"

    .line 53
    .line 54
    const-string v4, "sizable_cover"

    .line 55
    .line 56
    const-string v5, "album_sizable_cover"

    .line 57
    .line 58
    const-string v6, "album_cover"

    .line 59
    .line 60
    const-string v7, "imgurl"

    .line 61
    .line 62
    const-string v8, "cover_url"

    .line 63
    .line 64
    const-string v9, "img"

    .line 65
    .line 66
    const-string v10, "pic"

    .line 67
    .line 68
    filled-new-array/range {v4 .. v12}, [Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    invoke-static {p0, v4}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    const-string v9, "singer"

    .line 77
    .line 78
    const-string v10, "artist"

    .line 79
    .line 80
    const-string v5, "singername"

    .line 81
    .line 82
    const-string v6, "artist_name"

    .line 83
    .line 84
    const-string v7, "SingerName"

    .line 85
    .line 86
    const-string v8, "author_name"

    .line 87
    .line 88
    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    invoke-static {p0, v5}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v5

    .line 96
    if-nez v5, :cond_2

    .line 97
    .line 98
    move-object v5, v3

    .line 99
    :cond_2
    invoke-static {v5}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    invoke-static {v5}, Lvb3;->s0(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    invoke-static {v5}, Lwx0;->Z0(Ljava/util/List;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    check-cast v5, Ljava/lang/String;

    .line 112
    .line 113
    if-nez v5, :cond_3

    .line 114
    .line 115
    move-object v5, v3

    .line 116
    :cond_3
    const-string v6, "author_id"

    .line 117
    .line 118
    const-string v7, "mix_singer_id"

    .line 119
    .line 120
    const-string v8, "singerid"

    .line 121
    .line 122
    const-string v9, "artist_id"

    .line 123
    .line 124
    const-string v10, "AuthorID"

    .line 125
    .line 126
    filled-new-array {v8, v9, v10, v6, v7}, [Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    invoke-static {p0, v6}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v6

    .line 134
    if-nez v6, :cond_4

    .line 135
    .line 136
    move-object v6, v3

    .line 137
    :cond_4
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 138
    .line 139
    .line 140
    move-result v7

    .line 141
    if-eqz v7, :cond_5

    .line 142
    .line 143
    const-string v0, "\u4e13\u8f91"

    .line 144
    .line 145
    :cond_5
    move-object v7, v0

    .line 146
    const-string v0, "publish_time"

    .line 147
    .line 148
    const-string v8, "publishtime"

    .line 149
    .line 150
    const-string v9, "pub_time"

    .line 151
    .line 152
    filled-new-array {v0, v8, v9}, [Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v10

    .line 156
    invoke-static {p0, v10}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 157
    .line 158
    .line 159
    move-result-wide v10

    .line 160
    const-wide/16 v12, 0x0

    .line 161
    .line 162
    cmp-long v14, v10, v12

    .line 163
    .line 164
    if-lez v14, :cond_7

    .line 165
    .line 166
    const-wide v8, 0xe8d4a51000L

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    cmp-long v0, v10, v8

    .line 172
    .line 173
    if-lez v0, :cond_6

    .line 174
    .line 175
    goto :goto_2

    .line 176
    :cond_6
    const-wide/16 v8, 0x3e8

    .line 177
    .line 178
    mul-long/2addr v10, v8

    .line 179
    goto :goto_2

    .line 180
    :cond_7
    const-string v10, "publish_date"

    .line 181
    .line 182
    filled-new-array {v10, v0, v8, v9}, [Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-static {p0, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v0

    .line 190
    if-nez v0, :cond_8

    .line 191
    .line 192
    move-object v8, v3

    .line 193
    goto :goto_0

    .line 194
    :cond_8
    move-object v8, v0

    .line 195
    :goto_0
    invoke-static {v8}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-eqz v0, :cond_a

    .line 200
    .line 201
    :cond_9
    move-wide v10, v12

    .line 202
    goto :goto_2

    .line 203
    :cond_a
    const-string v0, "yyyy-MM"

    .line 204
    .line 205
    const-string v9, "yyyy"

    .line 206
    .line 207
    const-string v10, "yyyy-MM-dd"

    .line 208
    .line 209
    const-string v11, "yyyy/MM/dd"

    .line 210
    .line 211
    filled-new-array {v10, v11, v0, v9}, [Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 220
    .line 221
    .line 222
    move-result-object v9

    .line 223
    :cond_b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    if-eqz v0, :cond_9

    .line 228
    .line 229
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    check-cast v0, Ljava/lang/String;

    .line 234
    .line 235
    :try_start_0
    new-instance v10, Ljava/text/SimpleDateFormat;

    .line 236
    .line 237
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 238
    .line 239
    invoke-direct {v10, v0, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 240
    .line 241
    .line 242
    const-string v0, "UTC"

    .line 243
    .line 244
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    invoke-virtual {v10, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 249
    .line 250
    .line 251
    const/4 v0, 0x0

    .line 252
    invoke-virtual {v10, v0}, Ljava/text/DateFormat;->setLenient(Z)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v10, v8}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    .line 256
    .line 257
    .line 258
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    goto :goto_1

    .line 260
    :catchall_0
    move-exception v0

    .line 261
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    :goto_1
    instance-of v10, v0, Luy5;

    .line 266
    .line 267
    if-eqz v10, :cond_c

    .line 268
    .line 269
    move-object v0, v2

    .line 270
    :cond_c
    check-cast v0, Ljava/util/Date;

    .line 271
    .line 272
    if-eqz v0, :cond_b

    .line 273
    .line 274
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 275
    .line 276
    .line 277
    move-result-wide v10

    .line 278
    :goto_2
    const-string v0, "global_collection_id"

    .line 279
    .line 280
    const-string v2, "gid"

    .line 281
    .line 282
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    invoke-static {p0, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    if-nez v0, :cond_d

    .line 291
    .line 292
    move-object v0, v3

    .line 293
    :cond_d
    const-string v2, "description"

    .line 294
    .line 295
    const-string v8, "desc"

    .line 296
    .line 297
    const-string v9, "intro"

    .line 298
    .line 299
    filled-new-array {v9, v2, v8}, [Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v2

    .line 303
    invoke-static {p0, v2}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object p0

    .line 307
    if-nez p0, :cond_e

    .line 308
    .line 309
    goto :goto_3

    .line 310
    :cond_e
    move-object v3, p0

    .line 311
    :goto_3
    invoke-static {v3}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object p0

    .line 315
    new-instance v2, Ls93;

    .line 316
    .line 317
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    .line 320
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 321
    .line 322
    .line 323
    iput-object v1, v2, Ls93;->a:Ljava/lang/String;

    .line 324
    .line 325
    iput-object v7, v2, Ls93;->b:Ljava/lang/String;

    .line 326
    .line 327
    iput-object v4, v2, Ls93;->c:Ljava/lang/String;

    .line 328
    .line 329
    iput-object v5, v2, Ls93;->d:Ljava/lang/String;

    .line 330
    .line 331
    iput-object v6, v2, Ls93;->e:Ljava/lang/String;

    .line 332
    .line 333
    iput-wide v10, v2, Ls93;->f:J

    .line 334
    .line 335
    iput-object v0, v2, Ls93;->g:Ljava/lang/String;

    .line 336
    .line 337
    iput-object p0, v2, Ls93;->h:Ljava/lang/String;

    .line 338
    .line 339
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 340
    .line 341
    .line 342
    return-object v2
.end method

.method public static O(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 13

    .line 1
    const-string v0, "info_list"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string v0, "user_list"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    const-string v0, "userList"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    if-nez v0, :cond_0

    .line 24
    .line 25
    const-string v0, "lists"

    .line 26
    .line 27
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    const-string v0, "list"

    .line 34
    .line 35
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    if-nez v0, :cond_0

    .line 40
    .line 41
    sget-object p0, Lby1;->i:Lby1;

    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    const/4 v2, 0x0

    .line 54
    move v3, v2

    .line 55
    :goto_0
    if-ge v3, v1, :cond_5

    .line 56
    .line 57
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    if-nez v4, :cond_1

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_1
    const-string v5, "uid"

    .line 65
    .line 66
    const-string v6, "id"

    .line 67
    .line 68
    const-string v7, "userid"

    .line 69
    .line 70
    const-string v8, "user_id"

    .line 71
    .line 72
    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-static {v4, v5}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    const-string v6, ""

    .line 81
    .line 82
    if-nez v5, :cond_2

    .line 83
    .line 84
    move-object v5, v6

    .line 85
    :cond_2
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 86
    .line 87
    .line 88
    move-result v7

    .line 89
    if-nez v7, :cond_4

    .line 90
    .line 91
    new-instance v7, Lcc3;

    .line 92
    .line 93
    const-string v8, "username"

    .line 94
    .line 95
    const-string v9, "name"

    .line 96
    .line 97
    const-string v10, "nickname"

    .line 98
    .line 99
    const-string v11, "nick_name"

    .line 100
    .line 101
    filled-new-array {v10, v11, v8, v9}, [Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v8

    .line 105
    invoke-static {v4, v8}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v8

    .line 109
    if-nez v8, :cond_3

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_3
    move-object v6, v8

    .line 113
    :goto_1
    invoke-static {v6}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v6

    .line 117
    const-string v8, "user_pic"

    .line 118
    .line 119
    const-string v9, "imgurl"

    .line 120
    .line 121
    const-string v10, "pic"

    .line 122
    .line 123
    const-string v11, "avatar"

    .line 124
    .line 125
    const-string v12, "head_img"

    .line 126
    .line 127
    filled-new-array {v10, v11, v12, v8, v9}, [Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v8

    .line 131
    invoke-static {v4, v8}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v4

    .line 135
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 136
    .line 137
    .line 138
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 139
    .line 140
    .line 141
    iput-object v5, v7, Lcc3;->a:Ljava/lang/String;

    .line 142
    .line 143
    iput-object v6, v7, Lcc3;->b:Ljava/lang/String;

    .line 144
    .line 145
    iput-object v4, v7, Lcc3;->c:Ljava/lang/String;

    .line 146
    .line 147
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 154
    .line 155
    goto :goto_0

    .line 156
    :cond_5
    new-instance v0, Ljava/util/HashSet;

    .line 157
    .line 158
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 159
    .line 160
    .line 161
    new-instance v1, Ljava/util/ArrayList;

    .line 162
    .line 163
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 167
    .line 168
    .line 169
    move-result v3

    .line 170
    :cond_6
    :goto_3
    if-ge v2, v3, :cond_7

    .line 171
    .line 172
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v4

    .line 176
    add-int/lit8 v2, v2, 0x1

    .line 177
    .line 178
    move-object v5, v4

    .line 179
    check-cast v5, Lcc3;

    .line 180
    .line 181
    iget-object v5, v5, Lcc3;->a:Ljava/lang/String;

    .line 182
    .line 183
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v5

    .line 187
    if-eqz v5, :cond_6

    .line 188
    .line 189
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_7
    return-object v1
.end method

.method public static final R(Lvb3;Lfn3;Lorg/json/JSONArray;)V
    .locals 18

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto/16 :goto_6

    .line 6
    .line 7
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    :goto_0
    if-ge v2, v1, :cond_7

    .line 13
    .line 14
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    if-nez v3, :cond_2

    .line 19
    .line 20
    :cond_1
    :goto_1
    move-object/from16 v3, p1

    .line 21
    .line 22
    goto :goto_5

    .line 23
    :cond_2
    const-string v9, "author_name"

    .line 24
    .line 25
    const-string v10, "authorName"

    .line 26
    .line 27
    const-string v4, "name"

    .line 28
    .line 29
    const-string v5, "singerName"

    .line 30
    .line 31
    const-string v6, "singername"

    .line 32
    .line 33
    const-string v7, "SingerName"

    .line 34
    .line 35
    const-string v8, "singer_name"

    .line 36
    .line 37
    filled-new-array/range {v4 .. v10}, [Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    invoke-static {v3, v4}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    if-eqz v4, :cond_3

    .line 46
    .line 47
    invoke-static {v4}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    goto :goto_2

    .line 56
    :cond_3
    const/4 v4, 0x0

    .line 57
    :goto_2
    const-string v5, ""

    .line 58
    .line 59
    if-nez v4, :cond_4

    .line 60
    .line 61
    move-object v10, v5

    .line 62
    goto :goto_3

    .line 63
    :cond_4
    move-object v10, v4

    .line 64
    :goto_3
    invoke-static {v10}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-nez v4, :cond_1

    .line 69
    .line 70
    const-string v4, "\u672a\u77e5\u6b4c\u624b"

    .line 71
    .line 72
    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    if-eqz v4, :cond_5

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_5
    const-string v16, "singer_id"

    .line 80
    .line 81
    const-string v17, "author_id"

    .line 82
    .line 83
    const-string v11, "id"

    .line 84
    .line 85
    const-string v12, "singerid"

    .line 86
    .line 87
    const-string v13, "SingerID"

    .line 88
    .line 89
    const-string v14, "singerId"

    .line 90
    .line 91
    const-string v15, "SingerId"

    .line 92
    .line 93
    filled-new-array/range {v11 .. v17}, [Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-static {v3, v4}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    if-nez v3, :cond_6

    .line 102
    .line 103
    move-object v12, v5

    .line 104
    goto :goto_4

    .line 105
    :cond_6
    move-object v12, v3

    .line 106
    :goto_4
    new-instance v6, Lel6;

    .line 107
    .line 108
    invoke-static {v12}, Lyl2;->X(Ljava/lang/String;)J

    .line 109
    .line 110
    .line 111
    move-result-wide v8

    .line 112
    const/4 v11, 0x0

    .line 113
    const/4 v7, 0x4

    .line 114
    invoke-direct/range {v6 .. v12}, Lel6;-><init>(IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    move-object/from16 v3, p1

    .line 118
    .line 119
    invoke-virtual {v3, v6}, Lfn3;->add(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    :goto_5
    add-int/lit8 v2, v2, 0x1

    .line 123
    .line 124
    goto :goto_0

    .line 125
    :cond_7
    :goto_6
    return-void
.end method

.method public static synthetic e(Lvb3;Ljava/lang/String;ILo30;)Ljava/lang/Object;
    .locals 1

    .line 1
    const/16 v0, 0x32

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0, p3}, Lvb3;->d(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static varargs f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 7

    .line 1
    const-string v0, "data"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    instance-of v1, v0, Lorg/json/JSONArray;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_1

    .line 11
    .line 12
    move-object p0, v0

    .line 13
    check-cast p0, Lorg/json/JSONArray;

    .line 14
    .line 15
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-lez p0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move-object v0, v2

    .line 23
    :goto_0
    check-cast v0, Lorg/json/JSONArray;

    .line 24
    .line 25
    return-object v0

    .line 26
    :cond_1
    instance-of v1, v0, Lorg/json/JSONObject;

    .line 27
    .line 28
    if-eqz v1, :cond_2

    .line 29
    .line 30
    check-cast v0, Lorg/json/JSONObject;

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_2
    move-object v0, p0

    .line 34
    :goto_1
    array-length v1, p1

    .line 35
    const/4 v3, 0x0

    .line 36
    move v4, v3

    .line 37
    :goto_2
    if-ge v4, v1, :cond_5

    .line 38
    .line 39
    aget-object v5, p1, v4

    .line 40
    .line 41
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 42
    .line 43
    .line 44
    move-result-object v5

    .line 45
    if-eqz v5, :cond_4

    .line 46
    .line 47
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 48
    .line 49
    .line 50
    move-result v6

    .line 51
    if-lez v6, :cond_3

    .line 52
    .line 53
    goto :goto_3

    .line 54
    :cond_3
    move-object v5, v2

    .line 55
    :goto_3
    if-eqz v5, :cond_4

    .line 56
    .line 57
    return-object v5

    .line 58
    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_5
    if-eq v0, p0, :cond_8

    .line 62
    .line 63
    array-length v0, p1

    .line 64
    :goto_4
    if-ge v3, v0, :cond_8

    .line 65
    .line 66
    aget-object v1, p1, v3

    .line 67
    .line 68
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    if-eqz v1, :cond_7

    .line 73
    .line 74
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-lez v4, :cond_6

    .line 79
    .line 80
    goto :goto_5

    .line 81
    :cond_6
    move-object v1, v2

    .line 82
    :goto_5
    if-eqz v1, :cond_7

    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_7
    add-int/lit8 v3, v3, 0x1

    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_8
    return-object v2
.end method

.method public static synthetic k(Lvb3;Ljava/lang/String;ILo30;)Ljava/lang/Object;
    .locals 1

    .line 1
    const/16 v0, 0x32

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0, p3}, Lvb3;->j(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static final o(Ljava/util/ArrayList;[Ljava/lang/String;Lorg/json/JSONObject;I)V
    .locals 8

    .line 1
    const/4 v0, 0x4

    .line 2
    if-gt p3, v0, :cond_4

    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/16 v1, 0x18

    .line 9
    .line 10
    if-lt v0, v1, :cond_0

    .line 11
    .line 12
    goto :goto_3

    .line 13
    :cond_0
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    array-length v0, p1

    .line 17
    const/4 v1, 0x0

    .line 18
    move v2, v1

    .line 19
    :goto_0
    if-ge v2, v0, :cond_4

    .line 20
    .line 21
    aget-object v3, p1, v2

    .line 22
    .line 23
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    instance-of v4, v3, Lorg/json/JSONObject;

    .line 28
    .line 29
    if-eqz v4, :cond_1

    .line 30
    .line 31
    check-cast v3, Lorg/json/JSONObject;

    .line 32
    .line 33
    add-int/lit8 v4, p3, 0x1

    .line 34
    .line 35
    invoke-static {p0, p1, v3, v4}, Lvb3;->o(Ljava/util/ArrayList;[Ljava/lang/String;Lorg/json/JSONObject;I)V

    .line 36
    .line 37
    .line 38
    goto :goto_2

    .line 39
    :cond_1
    instance-of v4, v3, Lorg/json/JSONArray;

    .line 40
    .line 41
    if-eqz v4, :cond_3

    .line 42
    .line 43
    check-cast v3, Lorg/json/JSONArray;

    .line 44
    .line 45
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    const/4 v5, 0x3

    .line 50
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    move v5, v1

    .line 55
    :goto_1
    if-ge v5, v4, :cond_3

    .line 56
    .line 57
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    if-eqz v6, :cond_2

    .line 62
    .line 63
    add-int/lit8 v7, p3, 0x1

    .line 64
    .line 65
    invoke-static {p0, p1, v6, v7}, Lvb3;->o(Ljava/util/ArrayList;[Ljava/lang/String;Lorg/json/JSONObject;I)V

    .line 66
    .line 67
    .line 68
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_4
    :goto_3
    return-void
.end method

.method public static q(Ljava/lang/Object;Ljava/util/ArrayList;I)V
    .locals 9

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    if-le p2, v0, :cond_0

    .line 4
    .line 5
    goto :goto_3

    .line 6
    :cond_0
    instance-of v1, p0, Lorg/json/JSONObject;

    .line 7
    .line 8
    if-eqz v1, :cond_3

    .line 9
    .line 10
    move-object v1, p0

    .line 11
    check-cast v1, Lorg/json/JSONObject;

    .line 12
    .line 13
    const-string v7, "hash_128"

    .line 14
    .line 15
    const-string v8, "hash_flac"

    .line 16
    .line 17
    const-string v2, "hash"

    .line 18
    .line 19
    const-string v3, "FileHash"

    .line 20
    .line 21
    const-string v4, "Hash128"

    .line 22
    .line 23
    const-string v5, "SQFileHash"

    .line 24
    .line 25
    const-string v6, "HQFileHash"

    .line 26
    .line 27
    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-static {v1, v2}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    if-lt v2, v0, :cond_2

    .line 49
    .line 50
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_2
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_4

    .line 66
    .line 67
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    check-cast v0, Ljava/lang/String;

    .line 72
    .line 73
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    add-int/lit8 v2, p2, 0x1

    .line 78
    .line 79
    invoke-static {v0, p1, v2}, Lvb3;->q(Ljava/lang/Object;Ljava/util/ArrayList;I)V

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_3
    instance-of v0, p0, Lorg/json/JSONArray;

    .line 84
    .line 85
    if-eqz v0, :cond_4

    .line 86
    .line 87
    check-cast p0, Lorg/json/JSONArray;

    .line 88
    .line 89
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    const/4 v1, 0x0

    .line 94
    :goto_2
    if-ge v1, v0, :cond_4

    .line 95
    .line 96
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    add-int/lit8 v3, p2, 0x1

    .line 101
    .line 102
    invoke-static {v2, p1, v3}, Lvb3;->q(Ljava/lang/Object;Ljava/util/ArrayList;I)V

    .line 103
    .line 104
    .line 105
    add-int/lit8 v1, v1, 0x1

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_4
    :goto_3
    return-void
.end method

.method public static s0(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 6

    .line 1
    const-string v0, "[\u3001\uff0c,]"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-static {v1}, Lyr6;->V0(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    const/16 v3, 0xa

    .line 26
    .line 27
    if-nez v2, :cond_0

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Lxx0;->S(Ljava/lang/Object;)Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 41
    .line 42
    .line 43
    move v4, v1

    .line 44
    :cond_1
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    invoke-interface {p0, v4, v5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    if-nez v5, :cond_1

    .line 68
    .line 69
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    invoke-interface {p0, v4, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-object p0, v2

    .line 85
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    .line 86
    .line 87
    invoke-static {p0, v3}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 92
    .line 93
    .line 94
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    if-eqz v2, :cond_2

    .line 103
    .line 104
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    check-cast v2, Ljava/lang/String;

    .line 109
    .line 110
    invoke-static {v2}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    .line 123
    .line 124
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    :cond_3
    :goto_2
    if-ge v1, v2, :cond_4

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v3

    .line 137
    add-int/lit8 v1, v1, 0x1

    .line 138
    .line 139
    move-object v4, v3

    .line 140
    check-cast v4, Ljava/lang/String;

    .line 141
    .line 142
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 143
    .line 144
    .line 145
    move-result v4

    .line 146
    if-nez v4, :cond_3

    .line 147
    .line 148
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    goto :goto_2

    .line 152
    :cond_4
    return-object p0
.end method

.method public static t0(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    const-string v0, "<[^>]*>"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    const-string v1, ""

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const-string v0, "&nbsp;"

    .line 24
    .line 25
    const-string v1, " "

    .line 26
    .line 27
    invoke-static {p0, v0, v1}, Lfs6;->u0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string v0, "&amp;"

    .line 32
    .line 33
    const-string v1, "&"

    .line 34
    .line 35
    invoke-static {p0, v0, v1}, Lfs6;->u0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method

.method public static u0(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object v0, Lby1;->i:Lby1;

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-static {v2, v1}, Lul2;->X0(II)La43;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    new-instance v3, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    :goto_0
    move-object v4, v1

    .line 27
    check-cast v4, Lz33;

    .line 28
    .line 29
    iget-boolean v5, v4, Lz33;->k:Z

    .line 30
    .line 31
    if-eqz v5, :cond_e

    .line 32
    .line 33
    invoke-virtual {v4}, Lz33;->nextInt()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    const/4 v5, 0x0

    .line 42
    if-eqz v4, :cond_c

    .line 43
    .line 44
    const-string v6, "gid"

    .line 45
    .line 46
    const-string v7, "global_collection_id_str"

    .line 47
    .line 48
    const-string v8, "global_collection_id"

    .line 49
    .line 50
    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    invoke-static {v4, v6}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    const-string v7, ""

    .line 59
    .line 60
    if-nez v6, :cond_1

    .line 61
    .line 62
    move-object v6, v7

    .line 63
    :cond_1
    const-string v8, "list_create_listid"

    .line 64
    .line 65
    const-string v9, "specialid"

    .line 66
    .line 67
    const-string v10, "listid"

    .line 68
    .line 69
    filled-new-array {v10, v8, v9}, [Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v8

    .line 73
    invoke-static {v4, v8}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    if-nez v8, :cond_2

    .line 78
    .line 79
    move-object v8, v7

    .line 80
    :cond_2
    invoke-static {v6}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 81
    .line 82
    .line 83
    move-result v9

    .line 84
    if-eqz v9, :cond_3

    .line 85
    .line 86
    invoke-static {v8}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 87
    .line 88
    .line 89
    move-result v9

    .line 90
    if-eqz v9, :cond_3

    .line 91
    .line 92
    goto/16 :goto_3

    .line 93
    .line 94
    :cond_3
    const-string v9, "dissname"

    .line 95
    .line 96
    const-string v10, "title"

    .line 97
    .line 98
    const-string v11, "specialname"

    .line 99
    .line 100
    const-string v12, "name"

    .line 101
    .line 102
    filled-new-array {v11, v12, v9, v10}, [Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v9

    .line 106
    invoke-static {v4, v9}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v9

    .line 110
    if-nez v9, :cond_4

    .line 111
    .line 112
    move-object v9, v7

    .line 113
    :cond_4
    invoke-static {v9}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v9

    .line 117
    invoke-static {v9}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 118
    .line 119
    .line 120
    move-result v10

    .line 121
    if-eqz v10, :cond_5

    .line 122
    .line 123
    const-string v9, "\u6b4c\u5355"

    .line 124
    .line 125
    :cond_5
    const-string v10, "trans_param"

    .line 126
    .line 127
    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 128
    .line 129
    .line 130
    move-result-object v10

    .line 131
    const-string v15, "cover_url"

    .line 132
    .line 133
    const-string v16, "cover"

    .line 134
    .line 135
    const-string v11, "sizable_cover"

    .line 136
    .line 137
    const-string v12, "imgurl"

    .line 138
    .line 139
    const-string v13, "img"

    .line 140
    .line 141
    const-string v14, "pic"

    .line 142
    .line 143
    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v11

    .line 147
    invoke-static {v4, v11}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v11

    .line 151
    invoke-static {v11}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 152
    .line 153
    .line 154
    move-result v12

    .line 155
    if-eqz v12, :cond_8

    .line 156
    .line 157
    if-eqz v10, :cond_6

    .line 158
    .line 159
    const-string v5, "union_cover"

    .line 160
    .line 161
    filled-new-array {v5}, [Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v5

    .line 165
    invoke-static {v10, v5}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    :cond_6
    if-nez v5, :cond_7

    .line 170
    .line 171
    move-object v11, v7

    .line 172
    goto :goto_1

    .line 173
    :cond_7
    move-object v11, v5

    .line 174
    :cond_8
    :goto_1
    const-string v5, "count"

    .line 175
    .line 176
    const-string v10, "total"

    .line 177
    .line 178
    const-string v12, "songcount"

    .line 179
    .line 180
    const-string v13, "song_count"

    .line 181
    .line 182
    filled-new-array {v12, v13, v5, v10}, [Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v5

    .line 186
    invoke-static {v4, v5}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 187
    .line 188
    .line 189
    move-result-wide v12

    .line 190
    long-to-int v5, v12

    .line 191
    new-instance v10, Lgc3;

    .line 192
    .line 193
    const-string v12, "type"

    .line 194
    .line 195
    invoke-virtual {v4, v12, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 196
    .line 197
    .line 198
    move-result v12

    .line 199
    const-string v13, "source"

    .line 200
    .line 201
    invoke-virtual {v4, v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 202
    .line 203
    .line 204
    move-result v13

    .line 205
    const-string v14, "description"

    .line 206
    .line 207
    const-string v15, "desc"

    .line 208
    .line 209
    const-string v2, "intro"

    .line 210
    .line 211
    filled-new-array {v2, v14, v15}, [Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v2

    .line 215
    invoke-static {v4, v2}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v2

    .line 219
    if-nez v2, :cond_9

    .line 220
    .line 221
    move-object v2, v7

    .line 222
    :cond_9
    invoke-static {v2}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v2

    .line 226
    const-string v14, "userid"

    .line 227
    .line 228
    const-string v15, "create_userid"

    .line 229
    .line 230
    const-string v0, "list_create_userid"

    .line 231
    .line 232
    filled-new-array {v0, v14, v15}, [Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    invoke-static {v4, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    if-nez v0, :cond_a

    .line 241
    .line 242
    move-object v0, v7

    .line 243
    :cond_a
    const-string v14, "albumid"

    .line 244
    .line 245
    const-string v15, "musiclib_id"

    .line 246
    .line 247
    move-object/from16 v17, v1

    .line 248
    .line 249
    const-string v1, "album_id"

    .line 250
    .line 251
    filled-new-array {v1, v14, v15}, [Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    invoke-static {v4, v1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    if-nez v1, :cond_b

    .line 260
    .line 261
    goto :goto_2

    .line 262
    :cond_b
    move-object v7, v1

    .line 263
    :goto_2
    const-string v1, "is_def"

    .line 264
    .line 265
    const/4 v14, 0x0

    .line 266
    invoke-virtual {v4, v1, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 267
    .line 268
    .line 269
    move-result v1

    .line 270
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 271
    .line 272
    .line 273
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 274
    .line 275
    .line 276
    iput-object v6, v10, Lgc3;->a:Ljava/lang/String;

    .line 277
    .line 278
    iput-object v8, v10, Lgc3;->b:Ljava/lang/String;

    .line 279
    .line 280
    iput-object v9, v10, Lgc3;->c:Ljava/lang/String;

    .line 281
    .line 282
    iput-object v11, v10, Lgc3;->d:Ljava/lang/String;

    .line 283
    .line 284
    iput v5, v10, Lgc3;->e:I

    .line 285
    .line 286
    iput v12, v10, Lgc3;->f:I

    .line 287
    .line 288
    iput v13, v10, Lgc3;->g:I

    .line 289
    .line 290
    iput-object v2, v10, Lgc3;->h:Ljava/lang/String;

    .line 291
    .line 292
    iput-object v0, v10, Lgc3;->i:Ljava/lang/String;

    .line 293
    .line 294
    iput-object v7, v10, Lgc3;->j:Ljava/lang/String;

    .line 295
    .line 296
    iput v1, v10, Lgc3;->k:I

    .line 297
    .line 298
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 299
    .line 300
    .line 301
    move-object v5, v10

    .line 302
    goto :goto_4

    .line 303
    :cond_c
    :goto_3
    move-object/from16 v17, v1

    .line 304
    .line 305
    move v14, v2

    .line 306
    :goto_4
    if-eqz v5, :cond_d

    .line 307
    .line 308
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    :cond_d
    move-object/from16 v0, p0

    .line 312
    .line 313
    move v2, v14

    .line 314
    move-object/from16 v1, v17

    .line 315
    .line 316
    goto/16 :goto_0

    .line 317
    .line 318
    :cond_e
    move v14, v2

    .line 319
    new-instance v0, Ljava/util/HashSet;

    .line 320
    .line 321
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 322
    .line 323
    .line 324
    new-instance v1, Ljava/util/ArrayList;

    .line 325
    .line 326
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 327
    .line 328
    .line 329
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    :cond_f
    :goto_5
    if-ge v14, v2, :cond_11

    .line 334
    .line 335
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v4

    .line 339
    add-int/lit8 v14, v14, 0x1

    .line 340
    .line 341
    move-object v5, v4

    .line 342
    check-cast v5, Lgc3;

    .line 343
    .line 344
    iget-object v6, v5, Lgc3;->a:Ljava/lang/String;

    .line 345
    .line 346
    invoke-static {v6}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 347
    .line 348
    .line 349
    move-result v7

    .line 350
    if-eqz v7, :cond_10

    .line 351
    .line 352
    iget-object v6, v5, Lgc3;->b:Ljava/lang/String;

    .line 353
    .line 354
    :cond_10
    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 355
    .line 356
    .line 357
    move-result v5

    .line 358
    if-eqz v5, :cond_f

    .line 359
    .line 360
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 361
    .line 362
    .line 363
    goto :goto_5

    .line 364
    :cond_11
    return-object v1
.end method

.method public static v(II)Lvw0;
    .locals 3

    .line 1
    new-instance v0, Lvw0;

    .line 2
    .line 3
    add-int/lit8 p0, p0, -0x1

    .line 4
    .line 5
    mul-int/2addr p0, p1

    .line 6
    const/4 p1, 0x0

    .line 7
    const/4 v1, 0x0

    .line 8
    sget-object v2, Lby1;->i:Lby1;

    .line 9
    .line 10
    invoke-direct {v0, v2, p0, p1, v1}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 11
    .line 12
    .line 13
    return-object v0
.end method

.method public static varargs w0(Lorg/json/JSONObject;[Ljava/lang/String;)I
    .locals 4

    .line 1
    const-string v0, "data"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    instance-of v1, v0, Lorg/json/JSONObject;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    move-object p0, v0

    .line 12
    check-cast p0, Lorg/json/JSONObject;

    .line 13
    .line 14
    :cond_0
    array-length v0, p1

    .line 15
    const/4 v1, 0x0

    .line 16
    move v2, v1

    .line 17
    :goto_0
    if-ge v2, v0, :cond_2

    .line 18
    .line 19
    aget-object v3, p1, v2

    .line 20
    .line 21
    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-lez v3, :cond_1

    .line 26
    .line 27
    return v3

    .line 28
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_2
    return v1
.end method

.method public static varargs y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 1
    array-length v0, p1

    .line 2
    const/4 v1, 0x0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    const/4 v3, 0x0

    .line 5
    if-ge v2, v0, :cond_7

    .line 6
    .line 7
    aget-object v4, p1, v2

    .line 8
    .line 9
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    if-nez v4, :cond_0

    .line 14
    .line 15
    goto :goto_3

    .line 16
    :cond_0
    instance-of v5, v4, Lorg/json/JSONArray;

    .line 17
    .line 18
    const-string v6, "null"

    .line 19
    .line 20
    if-eqz v5, :cond_4

    .line 21
    .line 22
    check-cast v4, Lorg/json/JSONArray;

    .line 23
    .line 24
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    invoke-static {v1, v5}, Lul2;->X0(II)La43;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    invoke-virtual {v5}, Ly33;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    :cond_1
    move-object v7, v5

    .line 37
    check-cast v7, Lz33;

    .line 38
    .line 39
    iget-boolean v8, v7, Lz33;->k:Z

    .line 40
    .line 41
    if-eqz v8, :cond_3

    .line 42
    .line 43
    invoke-virtual {v7}, Lz33;->nextInt()I

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    if-eqz v7, :cond_2

    .line 52
    .line 53
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    if-eqz v7, :cond_2

    .line 58
    .line 59
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 60
    .line 61
    .line 62
    move-result v8

    .line 63
    if-nez v8, :cond_2

    .line 64
    .line 65
    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v8

    .line 69
    if-nez v8, :cond_2

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_2
    move-object v7, v3

    .line 73
    :goto_1
    if-eqz v7, :cond_1

    .line 74
    .line 75
    move-object v3, v7

    .line 76
    :cond_3
    if-nez v3, :cond_5

    .line 77
    .line 78
    const-string v3, ""

    .line 79
    .line 80
    goto :goto_2

    .line 81
    :cond_4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    :cond_5
    :goto_2
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-nez v4, :cond_6

    .line 90
    .line 91
    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    if-nez v4, :cond_6

    .line 96
    .line 97
    return-object v3

    .line 98
    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_7
    return-object v3
.end method

.method public static z(Lorg/json/JSONObject;Ljava/util/List;)Lm45;
    .locals 7

    .line 1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    if-eqz v0, :cond_7

    .line 11
    .line 12
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    if-nez v2, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    instance-of v3, v2, Lorg/json/JSONArray;

    .line 26
    .line 27
    const-string v4, "null"

    .line 28
    .line 29
    if-eqz v3, :cond_5

    .line 30
    .line 31
    check-cast v2, Lorg/json/JSONArray;

    .line 32
    .line 33
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    const/4 v5, 0x0

    .line 38
    invoke-static {v5, v3}, Lul2;->X0(II)La43;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-virtual {v3}, Ly33;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    :cond_2
    move-object v5, v3

    .line 47
    check-cast v5, Lz33;

    .line 48
    .line 49
    iget-boolean v6, v5, Lz33;->k:Z

    .line 50
    .line 51
    if-eqz v6, :cond_4

    .line 52
    .line 53
    invoke-virtual {v5}, Lz33;->nextInt()I

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    if-eqz v5, :cond_3

    .line 62
    .line 63
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    if-eqz v5, :cond_3

    .line 68
    .line 69
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    if-nez v6, :cond_3

    .line 74
    .line 75
    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    if-nez v6, :cond_3

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_3
    move-object v5, v1

    .line 83
    :goto_1
    if-eqz v5, :cond_2

    .line 84
    .line 85
    move-object v1, v5

    .line 86
    :cond_4
    if-nez v1, :cond_6

    .line 87
    .line 88
    const-string v1, ""

    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_5
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    :cond_6
    :goto_2
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    if-nez v2, :cond_0

    .line 100
    .line 101
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v2

    .line 105
    if-nez v2, :cond_0

    .line 106
    .line 107
    new-instance p0, Lm45;

    .line 108
    .line 109
    invoke-direct {p0, v0, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    return-object p0

    .line 113
    :cond_7
    return-object v1
.end method


# virtual methods
.method public final A0(Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p1, Lub3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lub3;

    .line 7
    .line 8
    iget v1, v0, Lub3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lub3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lub3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lub3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lub3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lub3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 53
    .line 54
    .line 55
    move-result-wide v3

    .line 56
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    const-string v1, "timestamp"

    .line 61
    .line 62
    invoke-static {v1, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    iput v2, v5, Lub3;->n:I

    .line 70
    .line 71
    const-string v2, "/login/wx/create"

    .line 72
    .line 73
    const/4 v4, 0x0

    .line 74
    const/16 v6, 0xc

    .line 75
    .line 76
    move-object v1, p0

    .line 77
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    if-ne p1, v0, :cond_3

    .line 82
    .line 83
    return-object v0

    .line 84
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 85
    .line 86
    if-nez p1, :cond_4

    .line 87
    .line 88
    goto/16 :goto_4

    .line 89
    .line 90
    :cond_4
    const-string p0, "data"

    .line 91
    .line 92
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    if-nez p0, :cond_5

    .line 97
    .line 98
    goto :goto_3

    .line 99
    :cond_5
    move-object p1, p0

    .line 100
    :goto_3
    const-string p0, "qrcode_img"

    .line 101
    .line 102
    const-string v0, "image"

    .line 103
    .line 104
    const-string v1, "base64"

    .line 105
    .line 106
    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-static {p1, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    if-nez p0, :cond_6

    .line 115
    .line 116
    const-string p0, ""

    .line 117
    .line 118
    :cond_6
    const-string v0, "qrcodeurl"

    .line 119
    .line 120
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    const-string v3, "qrcode"

    .line 125
    .line 126
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    if-eqz v3, :cond_8

    .line 131
    .line 132
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 133
    .line 134
    .line 135
    move-result v4

    .line 136
    if-eqz v4, :cond_7

    .line 137
    .line 138
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    move-object v2, v0

    .line 143
    :cond_7
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 144
    .line 145
    .line 146
    move-result v0

    .line 147
    if-eqz v0, :cond_8

    .line 148
    .line 149
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    :cond_8
    const-string v0, "uuid"

    .line 157
    .line 158
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 166
    .line 167
    .line 168
    move-result v1

    .line 169
    if-nez v1, :cond_a

    .line 170
    .line 171
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 172
    .line 173
    .line 174
    move-result v1

    .line 175
    if-eqz v1, :cond_9

    .line 176
    .line 177
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 178
    .line 179
    .line 180
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 181
    .line 182
    .line 183
    move-result v1

    .line 184
    if-eqz v1, :cond_9

    .line 185
    .line 186
    goto :goto_4

    .line 187
    :cond_9
    new-instance v1, Lorg/json/JSONObject;

    .line 188
    .line 189
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    .line 194
    .line 195
    new-instance p1, Lmc3;

    .line 196
    .line 197
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 198
    .line 199
    .line 200
    const-string v0, "wx"

    .line 201
    .line 202
    invoke-direct {p1, v0, p0, v2, v1}, Lmc3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 203
    .line 204
    .line 205
    return-object p1

    .line 206
    :cond_a
    :goto_4
    return-object v7
.end method

.method public final C(Ljava/lang/String;Ljava/util/Map;ZZLn81;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p5, Lka3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Lka3;

    .line 7
    .line 8
    iget v1, v0, Lka3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lka3;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lka3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p5}, Lka3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p5, v0, Lka3;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Lka3;->n:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    if-eqz v2, :cond_2

    .line 33
    .line 34
    if-ne v2, v3, :cond_1

    .line 35
    .line 36
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 41
    .line 42
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    const/4 p0, 0x0

    .line 46
    return-object p0

    .line 47
    :cond_2
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    iput v3, v0, Lka3;->n:I

    .line 51
    .line 52
    sget-object p5, Lzo1;->a:Lvj1;

    .line 53
    .line 54
    sget-object p5, Lvi1;->k:Lvi1;

    .line 55
    .line 56
    new-instance v2, Lla3;

    .line 57
    .line 58
    const/4 v8, 0x0

    .line 59
    move-object v3, p0

    .line 60
    move-object v4, p1

    .line 61
    move-object v5, p2

    .line 62
    move v6, p3

    .line 63
    move v7, p4

    .line 64
    invoke-direct/range {v2 .. v8}, Lla3;-><init>(Lvb3;Ljava/lang/String;Ljava/util/Map;ZZLm81;)V

    .line 65
    .line 66
    .line 67
    invoke-static {p5, v2, v0}, Lle0;->u0(Lo91;Lbd2;Lm81;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p5

    .line 71
    if-ne p5, v1, :cond_3

    .line 72
    .line 73
    return-object v1

    .line 74
    :cond_3
    :goto_1
    check-cast p5, Lm45;

    .line 75
    .line 76
    iget-object p0, p5, Lm45;->j:Ljava/lang/Object;

    .line 77
    .line 78
    return-object p0
.end method

.method public final E(ZLn81;)Ljava/io/Serializable;
    .locals 9

    .line 1
    instance-of v0, p2, Lma3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lma3;

    .line 7
    .line 8
    iget v1, v0, Lma3;->o:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lma3;->o:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lma3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lma3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lma3;->m:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lma3;->o:I

    .line 32
    .line 33
    const/4 v7, 0x3

    .line 34
    const/4 v8, 0x2

    .line 35
    const/4 v2, 0x1

    .line 36
    if-eqz v1, :cond_4

    .line 37
    .line 38
    if-eq v1, v2, :cond_3

    .line 39
    .line 40
    if-eq v1, v8, :cond_2

    .line 41
    .line 42
    if-ne v1, v7, :cond_1

    .line 43
    .line 44
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    move-object v1, p0

    .line 48
    goto :goto_5

    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    const/4 p0, 0x0

    .line 55
    return-object p0

    .line 56
    :cond_2
    iget-boolean p1, v5, Lma3;->l:Z

    .line 57
    .line 58
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    move-object v1, p0

    .line 62
    move v4, p1

    .line 63
    goto :goto_3

    .line 64
    :cond_3
    iget-boolean p1, v5, Lma3;->l:Z

    .line 65
    .line 66
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    move-object v1, p0

    .line 70
    move v4, p1

    .line 71
    goto :goto_2

    .line 72
    :cond_4
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    iput-boolean p1, v5, Lma3;->l:Z

    .line 76
    .line 77
    iput v2, v5, Lma3;->o:I

    .line 78
    .line 79
    const-string v2, "/guess/recommend"

    .line 80
    .line 81
    const/4 v3, 0x0

    .line 82
    const/16 v6, 0xa

    .line 83
    .line 84
    move-object v1, p0

    .line 85
    move v4, p1

    .line 86
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    if-ne p2, v0, :cond_5

    .line 91
    .line 92
    goto :goto_4

    .line 93
    :cond_5
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 94
    .line 95
    if-nez p2, :cond_8

    .line 96
    .line 97
    const-string p0, "platform"

    .line 98
    .line 99
    const-string p1, "android"

    .line 100
    .line 101
    invoke-static {p0, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    iput-boolean v4, v5, Lma3;->l:Z

    .line 109
    .line 110
    iput v8, v5, Lma3;->o:I

    .line 111
    .line 112
    const-string v2, "/recommend/songs"

    .line 113
    .line 114
    const/16 v6, 0x8

    .line 115
    .line 116
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object p2

    .line 120
    if-ne p2, v0, :cond_6

    .line 121
    .line 122
    goto :goto_4

    .line 123
    :cond_6
    :goto_3
    check-cast p2, Lorg/json/JSONObject;

    .line 124
    .line 125
    if-nez p2, :cond_8

    .line 126
    .line 127
    iput-boolean v4, v5, Lma3;->l:Z

    .line 128
    .line 129
    iput v7, v5, Lma3;->o:I

    .line 130
    .line 131
    const-string v2, "/everyday/recommend"

    .line 132
    .line 133
    const/4 v3, 0x0

    .line 134
    const/16 v6, 0xa

    .line 135
    .line 136
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object p2

    .line 140
    if-ne p2, v0, :cond_7

    .line 141
    .line 142
    :goto_4
    return-object v0

    .line 143
    :cond_7
    :goto_5
    check-cast p2, Lorg/json/JSONObject;

    .line 144
    .line 145
    if-nez p2, :cond_8

    .line 146
    .line 147
    sget-object p0, Lby1;->i:Lby1;

    .line 148
    .line 149
    return-object p0

    .line 150
    :cond_8
    const-string p0, "list"

    .line 151
    .line 152
    const-string p1, "info"

    .line 153
    .line 154
    const-string v0, "song_list"

    .line 155
    .line 156
    const-string v2, "songs"

    .line 157
    .line 158
    filled-new-array {v0, v2, p0, p1}, [Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    invoke-static {p2, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    invoke-virtual {v1, p0}, Lvb3;->v0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    check-cast p0, Ljava/io/Serializable;

    .line 171
    .line 172
    return-object p0
.end method

.method public final F(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p2, Lna3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lna3;

    .line 7
    .line 8
    iget v1, v0, Lna3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lna3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lna3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lna3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lna3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lna3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    const/4 v8, 0x0

    .line 36
    if-eqz v1, :cond_2

    .line 37
    .line 38
    if-ne v1, v2, :cond_1

    .line 39
    .line 40
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto/16 :goto_4

    .line 44
    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v8

    .line 51
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iput v2, v5, Lna3;->n:I

    .line 55
    .line 56
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    if-eqz p2, :cond_3

    .line 61
    .line 62
    move-object p2, v8

    .line 63
    goto :goto_3

    .line 64
    :cond_3
    const-string p2, "https?://[^\\s]+"

    .line 65
    .line 66
    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    invoke-static {p2, v7, p1}, Llj2;->l(Ljava/util/regex/Matcher;ILjava/lang/CharSequence;)Lz34;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    if-eqz p2, :cond_4

    .line 85
    .line 86
    invoke-virtual {p2}, Lz34;->c()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    const/4 v1, 0x7

    .line 91
    new-array v1, v1, [C

    .line 92
    .line 93
    fill-array-data v1, :array_0

    .line 94
    .line 95
    .line 96
    invoke-static {p2, v1}, Lyr6;->o1(Ljava/lang/String;[C)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    if-eqz p2, :cond_4

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_4
    invoke-static {p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p2

    .line 111
    :goto_2
    new-instance p1, Lm45;

    .line 112
    .line 113
    const-string v1, "operation"

    .line 114
    .line 115
    const-string v2, "add_task"

    .line 116
    .line 117
    invoke-direct {p1, v1, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    new-instance v1, Lm45;

    .line 121
    .line 122
    const-string v2, "task_type"

    .line 123
    .line 124
    const-string v3, "0"

    .line 125
    .line 126
    invoke-direct {v1, v2, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    new-instance v2, Lm45;

    .line 130
    .line 131
    const-string v3, "source"

    .line 132
    .line 133
    const-string v4, "3"

    .line 134
    .line 135
    invoke-direct {v2, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    new-instance v3, Lm45;

    .line 139
    .line 140
    const-string v4, "url"

    .line 141
    .line 142
    invoke-direct {v3, v4, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 146
    .line 147
    .line 148
    move-result-wide v9

    .line 149
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p2

    .line 153
    new-instance v4, Lm45;

    .line 154
    .line 155
    const-string v6, "timestamp"

    .line 156
    .line 157
    invoke-direct {v4, v6, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 158
    .line 159
    .line 160
    filled-new-array {p1, v1, v2, v3, v4}, [Lm45;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    const/4 v4, 0x0

    .line 169
    const/16 v6, 0xc

    .line 170
    .line 171
    const-string v2, "/import/playlist"

    .line 172
    .line 173
    move-object v1, p0

    .line 174
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object p0

    .line 178
    move-object p2, p0

    .line 179
    :goto_3
    if-ne p2, v0, :cond_5

    .line 180
    .line 181
    return-object v0

    .line 182
    :cond_5
    :goto_4
    check-cast p2, Lorg/json/JSONObject;

    .line 183
    .line 184
    if-nez p2, :cond_6

    .line 185
    .line 186
    return-object v8

    .line 187
    :cond_6
    const-string p0, "data"

    .line 188
    .line 189
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    instance-of p1, p0, Lorg/json/JSONObject;

    .line 194
    .line 195
    const-string v0, "id"

    .line 196
    .line 197
    const-string v1, "taskid"

    .line 198
    .line 199
    const-string v2, "task_id"

    .line 200
    .line 201
    if-eqz p1, :cond_7

    .line 202
    .line 203
    check-cast p0, Lorg/json/JSONObject;

    .line 204
    .line 205
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object p1

    .line 209
    invoke-static {p0, p1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v8

    .line 213
    goto :goto_6

    .line 214
    :cond_7
    instance-of p1, p0, Lorg/json/JSONArray;

    .line 215
    .line 216
    if-eqz p1, :cond_a

    .line 217
    .line 218
    check-cast p0, Lorg/json/JSONArray;

    .line 219
    .line 220
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 221
    .line 222
    .line 223
    move-result p1

    .line 224
    invoke-static {v7, p1}, Lul2;->X0(II)La43;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    :cond_8
    move-object v3, p1

    .line 233
    check-cast v3, Lz33;

    .line 234
    .line 235
    iget-boolean v4, v3, Lz33;->k:Z

    .line 236
    .line 237
    if-eqz v4, :cond_a

    .line 238
    .line 239
    invoke-virtual {v3}, Lz33;->nextInt()I

    .line 240
    .line 241
    .line 242
    move-result v3

    .line 243
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    if-eqz v3, :cond_9

    .line 248
    .line 249
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    invoke-static {v3, v4}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v3

    .line 257
    goto :goto_5

    .line 258
    :cond_9
    move-object v3, v8

    .line 259
    :goto_5
    if-eqz v3, :cond_8

    .line 260
    .line 261
    move-object v8, v3

    .line 262
    :cond_a
    :goto_6
    if-nez v8, :cond_b

    .line 263
    .line 264
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object p0

    .line 268
    invoke-static {p2, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v8

    .line 272
    :cond_b
    if-nez v8, :cond_c

    .line 273
    .line 274
    const-string p0, ""

    .line 275
    .line 276
    return-object p0

    .line 277
    :cond_c
    return-object v8

    .line 278
    nop

    .line 279
    :array_0
    .array-data 2
        0x29s
        0x5ds
        0x7ds
        -0xf4s
        0x3002s
        0x2cs
        0x2es
    .end array-data
.end method

.method public final G(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Loa3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Loa3;

    .line 7
    .line 8
    iget v1, v0, Loa3;->o:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Loa3;->o:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Loa3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Loa3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Loa3;->m:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Loa3;->o:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    const/4 v7, 0x0

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    iget-object p1, v5, Loa3;->l:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v7

    .line 51
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 55
    .line 56
    .line 57
    move-result p2

    .line 58
    if-eqz p2, :cond_3

    .line 59
    .line 60
    goto/16 :goto_6

    .line 61
    .line 62
    :cond_3
    new-instance p2, Lm45;

    .line 63
    .line 64
    const-string v1, "operation"

    .line 65
    .line 66
    const-string v3, "query_task_status"

    .line 67
    .line 68
    invoke-direct {p2, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    new-instance v1, Lm45;

    .line 72
    .line 73
    const-string v3, "ids"

    .line 74
    .line 75
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 79
    .line 80
    .line 81
    move-result-wide v3

    .line 82
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    new-instance v4, Lm45;

    .line 87
    .line 88
    const-string v6, "timestamp"

    .line 89
    .line 90
    invoke-direct {v4, v6, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    filled-new-array {p2, v1, v4}, [Lm45;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    invoke-static {p2}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    iput-object p1, v5, Loa3;->l:Ljava/lang/String;

    .line 102
    .line 103
    iput v2, v5, Loa3;->o:I

    .line 104
    .line 105
    const-string v2, "/import/playlist"

    .line 106
    .line 107
    const/4 v4, 0x0

    .line 108
    const/16 v6, 0xc

    .line 109
    .line 110
    move-object v1, p0

    .line 111
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object p2

    .line 115
    if-ne p2, v0, :cond_4

    .line 116
    .line 117
    return-object v0

    .line 118
    :cond_4
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 119
    .line 120
    if-nez p2, :cond_5

    .line 121
    .line 122
    goto/16 :goto_6

    .line 123
    .line 124
    :cond_5
    const-string p0, "data"

    .line 125
    .line 126
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    instance-of v0, p0, Lorg/json/JSONArray;

    .line 131
    .line 132
    const-string v1, "task_id"

    .line 133
    .line 134
    const-string v2, "id"

    .line 135
    .line 136
    if-eqz v0, :cond_b

    .line 137
    .line 138
    check-cast p0, Lorg/json/JSONArray;

    .line 139
    .line 140
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 141
    .line 142
    .line 143
    move-result p2

    .line 144
    const/4 v0, 0x0

    .line 145
    invoke-static {v0, p2}, Lul2;->X0(II)La43;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    new-instance v3, Ljava/util/ArrayList;

    .line 150
    .line 151
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 152
    .line 153
    .line 154
    invoke-virtual {p2}, Ly33;->iterator()Ljava/util/Iterator;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    :cond_6
    :goto_3
    move-object v4, p2

    .line 159
    check-cast v4, Lz33;

    .line 160
    .line 161
    iget-boolean v5, v4, Lz33;->k:Z

    .line 162
    .line 163
    if-eqz v5, :cond_7

    .line 164
    .line 165
    invoke-virtual {v4}, Lz33;->nextInt()I

    .line 166
    .line 167
    .line 168
    move-result v4

    .line 169
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 170
    .line 171
    .line 172
    move-result-object v4

    .line 173
    if-eqz v4, :cond_6

    .line 174
    .line 175
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    goto :goto_3

    .line 179
    :cond_7
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 180
    .line 181
    .line 182
    move-result p2

    .line 183
    move v4, v0

    .line 184
    :cond_8
    if-ge v4, p2, :cond_a

    .line 185
    .line 186
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object v5

    .line 190
    add-int/lit8 v4, v4, 0x1

    .line 191
    .line 192
    move-object v6, v5

    .line 193
    check-cast v6, Lorg/json/JSONObject;

    .line 194
    .line 195
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v8

    .line 199
    invoke-static {v8}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 200
    .line 201
    .line 202
    move-result v9

    .line 203
    if-eqz v9, :cond_9

    .line 204
    .line 205
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v8

    .line 209
    :cond_9
    invoke-static {v8, p1}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    if-eqz v6, :cond_8

    .line 214
    .line 215
    goto :goto_4

    .line 216
    :cond_a
    move-object v5, v7

    .line 217
    :goto_4
    move-object p2, v5

    .line 218
    check-cast p2, Lorg/json/JSONObject;

    .line 219
    .line 220
    if-nez p2, :cond_c

    .line 221
    .line 222
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 223
    .line 224
    .line 225
    move-result-object p2

    .line 226
    goto :goto_5

    .line 227
    :cond_b
    instance-of v0, p0, Lorg/json/JSONObject;

    .line 228
    .line 229
    if-eqz v0, :cond_c

    .line 230
    .line 231
    move-object p2, p0

    .line 232
    check-cast p2, Lorg/json/JSONObject;

    .line 233
    .line 234
    :cond_c
    :goto_5
    if-nez p2, :cond_d

    .line 235
    .line 236
    :goto_6
    return-object v7

    .line 237
    :cond_d
    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 245
    .line 246
    .line 247
    move-result p0

    .line 248
    if-eqz p0, :cond_e

    .line 249
    .line 250
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object p0

    .line 254
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 255
    .line 256
    .line 257
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 258
    .line 259
    .line 260
    move-result p0

    .line 261
    if-eqz p0, :cond_e

    .line 262
    .line 263
    invoke-virtual {p2, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 264
    .line 265
    .line 266
    :cond_e
    return-object p2
.end method

.method public final I(Ln81;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Lpa3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lpa3;

    .line 7
    .line 8
    iget v1, v0, Lpa3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lpa3;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lpa3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lpa3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lpa3;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Lpa3;->n:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    const/4 v4, 0x0

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    if-ne v2, v3, :cond_1

    .line 36
    .line 37
    :try_start_0
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :catchall_0
    move-exception p0

    .line 42
    goto :goto_4

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v4

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    :try_start_1
    iput v3, v0, Lpa3;->n:I

    .line 53
    .line 54
    const/16 p1, 0x3c

    .line 55
    .line 56
    const/4 v2, 0x0

    .line 57
    invoke-virtual {p0, v3, p1, v2, v0}, Lvb3;->x0(IIZLn81;)Ljava/io/Serializable;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    if-ne p1, v1, :cond_3

    .line 62
    .line 63
    return-object v1

    .line 64
    :cond_3
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 65
    .line 66
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_5

    .line 75
    .line 76
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    move-object v1, v0

    .line 81
    check-cast v1, Lgc3;

    .line 82
    .line 83
    iget v1, v1, Lgc3;->k:I

    .line 84
    .line 85
    const/4 v2, 0x2

    .line 86
    if-ne v1, v2, :cond_4

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_5
    move-object v0, v4

    .line 90
    :goto_2
    check-cast v0, Lgc3;

    .line 91
    .line 92
    if-nez v0, :cond_8

    .line 93
    .line 94
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    if-eqz p1, :cond_7

    .line 103
    .line 104
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    move-object v0, p1

    .line 109
    check-cast v0, Lgc3;

    .line 110
    .line 111
    invoke-virtual {v0}, Lgc3;->b()Z

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-eqz v0, :cond_6

    .line 116
    .line 117
    goto :goto_3

    .line 118
    :cond_7
    move-object p1, v4

    .line 119
    :goto_3
    move-object v0, p1

    .line 120
    check-cast v0, Lgc3;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    .line 122
    goto :goto_5

    .line 123
    :goto_4
    invoke-static {p0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    :cond_8
    :goto_5
    instance-of p0, v0, Luy5;

    .line 128
    .line 129
    if-eqz p0, :cond_9

    .line 130
    .line 131
    goto :goto_6

    .line 132
    :cond_9
    move-object v4, v0

    .line 133
    :goto_6
    return-object v4
.end method

.method public final J(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 15

    .line 1
    move-object/from16 v1, p4

    .line 2
    .line 3
    instance-of v2, v1, Lqa3;

    .line 4
    .line 5
    if-eqz v2, :cond_0

    .line 6
    .line 7
    move-object v2, v1

    .line 8
    check-cast v2, Lqa3;

    .line 9
    .line 10
    iget v3, v2, Lqa3;->n:I

    .line 11
    .line 12
    const/high16 v4, -0x80000000

    .line 13
    .line 14
    and-int v5, v3, v4

    .line 15
    .line 16
    if-eqz v5, :cond_0

    .line 17
    .line 18
    sub-int/2addr v3, v4

    .line 19
    iput v3, v2, Lqa3;->n:I

    .line 20
    .line 21
    :goto_0
    move-object v5, v2

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    new-instance v2, Lqa3;

    .line 24
    .line 25
    invoke-direct {v2, p0, v1}, Lqa3;-><init>(Lvb3;Ln81;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :goto_1
    iget-object v1, v5, Lqa3;->l:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v6, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v2, v5, Lqa3;->n:I

    .line 34
    .line 35
    const-string v7, "userid"

    .line 36
    .line 37
    const/4 v8, 0x1

    .line 38
    if-eqz v2, :cond_2

    .line 39
    .line 40
    if-ne v2, v8, :cond_1

    .line 41
    .line 42
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 v0, 0x0

    .line 52
    return-object v0

    .line 53
    :cond_2
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-static/range {p1 .. p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-static/range {p2 .. p2}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 73
    .line 74
    .line 75
    move-result v3

    .line 76
    const/16 v4, 0xb

    .line 77
    .line 78
    if-eq v3, v4, :cond_3

    .line 79
    .line 80
    new-instance v9, Lec3;

    .line 81
    .line 82
    sget-object v10, Lfc3;->k:Lfc3;

    .line 83
    .line 84
    const/4 v13, 0x0

    .line 85
    const/16 v14, 0xc

    .line 86
    .line 87
    const-string v11, "\u8bf7\u8f93\u516511\u4f4d\u624b\u673a\u53f7"

    .line 88
    .line 89
    const/4 v12, 0x0

    .line 90
    invoke-direct/range {v9 .. v14}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 91
    .line 92
    .line 93
    return-object v9

    .line 94
    :cond_3
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_4

    .line 99
    .line 100
    new-instance v9, Lec3;

    .line 101
    .line 102
    sget-object v10, Lfc3;->k:Lfc3;

    .line 103
    .line 104
    const/4 v13, 0x0

    .line 105
    const/16 v14, 0xc

    .line 106
    .line 107
    const-string v11, "\u8bf7\u8f93\u5165\u9a8c\u8bc1\u7801"

    .line 108
    .line 109
    const/4 v12, 0x0

    .line 110
    invoke-direct/range {v9 .. v14}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 111
    .line 112
    .line 113
    return-object v9

    .line 114
    :cond_4
    new-instance v3, Lm45;

    .line 115
    .line 116
    const-string v4, "mobile"

    .line 117
    .line 118
    invoke-direct {v3, v4, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    new-instance v1, Lm45;

    .line 122
    .line 123
    const-string v4, "code"

    .line 124
    .line 125
    invoke-direct {v1, v4, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    filled-new-array {v3, v1}, [Lm45;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    invoke-static {v1}, Lq34;->h0([Lm45;)Ljava/util/LinkedHashMap;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    invoke-static/range {p3 .. p3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    if-nez v1, :cond_5

    .line 141
    .line 142
    move-object/from16 v1, p3

    .line 143
    .line 144
    invoke-interface {v2, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    :cond_5
    iput v8, v5, Lqa3;->n:I

    .line 148
    .line 149
    const-string v1, "/login/cellphone"

    .line 150
    .line 151
    const/4 v3, 0x1

    .line 152
    const/4 v4, 0x1

    .line 153
    move-object v0, p0

    .line 154
    invoke-virtual/range {v0 .. v5}, Lvb3;->C(Ljava/lang/String;Ljava/util/Map;ZZLn81;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    if-ne v1, v6, :cond_6

    .line 159
    .line 160
    return-object v6

    .line 161
    :cond_6
    :goto_2
    check-cast v1, Lorg/json/JSONObject;

    .line 162
    .line 163
    if-nez v1, :cond_7

    .line 164
    .line 165
    new-instance v9, Lec3;

    .line 166
    .line 167
    sget-object v10, Lfc3;->k:Lfc3;

    .line 168
    .line 169
    const/4 v13, 0x0

    .line 170
    const/16 v14, 0xc

    .line 171
    .line 172
    const-string v11, "\u7f51\u7edc\u9519\u8bef\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 173
    .line 174
    const/4 v12, 0x0

    .line 175
    invoke-direct/range {v9 .. v14}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 176
    .line 177
    .line 178
    return-object v9

    .line 179
    :cond_7
    const-string v2, "data"

    .line 180
    .line 181
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    if-nez v2, :cond_8

    .line 186
    .line 187
    move-object v2, v1

    .line 188
    :cond_8
    const-string v3, "token"

    .line 189
    .line 190
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v4

    .line 194
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 195
    .line 196
    .line 197
    move-result v5

    .line 198
    if-eqz v5, :cond_9

    .line 199
    .line 200
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v4

    .line 204
    :cond_9
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v3

    .line 208
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 209
    .line 210
    .line 211
    move-result v5

    .line 212
    if-eqz v5, :cond_a

    .line 213
    .line 214
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v3

    .line 218
    :cond_a
    const/4 v5, 0x0

    .line 219
    const-string v6, "status"

    .line 220
    .line 221
    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 222
    .line 223
    .line 224
    move-result v5

    .line 225
    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 226
    .line 227
    .line 228
    move-result v5

    .line 229
    if-ne v5, v8, :cond_b

    .line 230
    .line 231
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 232
    .line 233
    .line 234
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 235
    .line 236
    .line 237
    move-result v4

    .line 238
    if-nez v4, :cond_b

    .line 239
    .line 240
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 241
    .line 242
    .line 243
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 244
    .line 245
    .line 246
    move-result v3

    .line 247
    if-nez v3, :cond_b

    .line 248
    .line 249
    new-instance v4, Lec3;

    .line 250
    .line 251
    sget-object v5, Lfc3;->i:Lfc3;

    .line 252
    .line 253
    invoke-virtual {p0, v1}, Lvb3;->P(Lorg/json/JSONObject;)Ldc3;

    .line 254
    .line 255
    .line 256
    move-result-object v7

    .line 257
    const/4 v8, 0x0

    .line 258
    const/16 v9, 0x8

    .line 259
    .line 260
    const-string v6, "\u767b\u5f55\u6210\u529f"

    .line 261
    .line 262
    invoke-direct/range {v4 .. v9}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 263
    .line 264
    .line 265
    return-object v4

    .line 266
    :cond_b
    invoke-static {v2}, Lvb3;->O(Lorg/json/JSONObject;)Ljava/util/List;

    .line 267
    .line 268
    .line 269
    move-result-object v0

    .line 270
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 271
    .line 272
    .line 273
    move-result v3

    .line 274
    if-eqz v3, :cond_c

    .line 275
    .line 276
    invoke-static {v1}, Lvb3;->O(Lorg/json/JSONObject;)Ljava/util/List;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    :cond_c
    move-object v7, v0

    .line 281
    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    .line 282
    .line 283
    .line 284
    move-result v0

    .line 285
    if-nez v0, :cond_d

    .line 286
    .line 287
    new-instance v3, Lec3;

    .line 288
    .line 289
    sget-object v4, Lfc3;->j:Lfc3;

    .line 290
    .line 291
    const/4 v6, 0x0

    .line 292
    const/4 v8, 0x4

    .line 293
    const-string v5, "\u8be5\u624b\u673a\u53f7\u7ed1\u5b9a\u4e86\u591a\u4e2a\u8d26\u53f7\uff0c\u8bf7\u9009\u62e9\u8981\u767b\u5f55\u7684\u8d26\u53f7"

    .line 294
    .line 295
    invoke-direct/range {v3 .. v8}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 296
    .line 297
    .line 298
    return-object v3

    .line 299
    :cond_d
    const-string v0, "error_msg"

    .line 300
    .line 301
    const-string v3, "message"

    .line 302
    .line 303
    const-string v4, "msg"

    .line 304
    .line 305
    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object v5

    .line 309
    invoke-static {v1, v5}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    const-string v5, ""

    .line 314
    .line 315
    if-nez v1, :cond_e

    .line 316
    .line 317
    move-object v1, v5

    .line 318
    :cond_e
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 319
    .line 320
    .line 321
    move-result v6

    .line 322
    if-eqz v6, :cond_10

    .line 323
    .line 324
    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-static {v2, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v0

    .line 332
    if-nez v0, :cond_f

    .line 333
    .line 334
    goto :goto_3

    .line 335
    :cond_f
    move-object v5, v0

    .line 336
    :goto_3
    move-object v1, v5

    .line 337
    :cond_10
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 338
    .line 339
    .line 340
    move-result v0

    .line 341
    if-eqz v0, :cond_11

    .line 342
    .line 343
    const-string v1, "\u767b\u5f55\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u9a8c\u8bc1\u7801\u540e\u91cd\u8bd5"

    .line 344
    .line 345
    :cond_11
    move-object v4, v1

    .line 346
    new-instance v2, Lec3;

    .line 347
    .line 348
    sget-object v3, Lfc3;->k:Lfc3;

    .line 349
    .line 350
    const/4 v6, 0x0

    .line 351
    const/16 v7, 0xc

    .line 352
    .line 353
    const/4 v5, 0x0

    .line 354
    invoke-direct/range {v2 .. v7}, Lec3;-><init>(Lfc3;Ljava/lang/String;Ldc3;Ljava/util/List;I)V

    .line 355
    .line 356
    .line 357
    return-object v2
.end method

.method public final K(Lnk6;Ln81;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p2, Lra3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lra3;

    .line 7
    .line 8
    iget v1, v0, Lra3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lra3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lra3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lra3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lra3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v7, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v0, v5, Lra3;->n:I

    .line 32
    .line 33
    const/4 v1, 0x2

    .line 34
    const/4 v2, 0x1

    .line 35
    const-string v3, ""

    .line 36
    .line 37
    const/4 v8, 0x0

    .line 38
    if-eqz v0, :cond_3

    .line 39
    .line 40
    if-eq v0, v2, :cond_2

    .line 41
    .line 42
    if-ne v0, v1, :cond_1

    .line 43
    .line 44
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto/16 :goto_6

    .line 48
    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v8

    .line 55
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto :goto_3

    .line 59
    :cond_3
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    :try_start_0
    iget-object p2, p1, Lnk6;->h:Ljava/lang/String;

    .line 63
    .line 64
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    const-string v0, "lyricRef"

    .line 69
    .line 70
    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    goto :goto_2

    .line 75
    :catchall_0
    move-exception v0

    .line 76
    move-object p2, v0

    .line 77
    invoke-static {p2}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    :goto_2
    instance-of v0, p2, Luy5;

    .line 82
    .line 83
    if-eqz v0, :cond_4

    .line 84
    .line 85
    move-object p2, v8

    .line 86
    :cond_4
    check-cast p2, Ljava/lang/String;

    .line 87
    .line 88
    if-nez p2, :cond_5

    .line 89
    .line 90
    move-object p2, v3

    .line 91
    :cond_5
    invoke-static {p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-eqz v0, :cond_7

    .line 96
    .line 97
    iget-object p2, p1, Lnk6;->b:Ljava/lang/String;

    .line 98
    .line 99
    iget-object p1, p1, Lnk6;->c:Ljava/lang/String;

    .line 100
    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string p2, " "

    .line 110
    .line 111
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-static {p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    iput v2, v5, Lra3;->n:I

    .line 130
    .line 131
    invoke-virtual {p0, p1, v5}, Lvb3;->i0(Ljava/lang/String;Ln81;)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    if-ne p2, v7, :cond_6

    .line 136
    .line 137
    goto/16 :goto_5

    .line 138
    .line 139
    :cond_6
    :goto_3
    check-cast p2, Ljava/lang/String;

    .line 140
    .line 141
    if-nez p2, :cond_7

    .line 142
    .line 143
    move-object p2, v3

    .line 144
    :cond_7
    invoke-static {p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 145
    .line 146
    .line 147
    move-result p1

    .line 148
    if-eqz p1, :cond_8

    .line 149
    .line 150
    goto :goto_7

    .line 151
    :cond_8
    const-string p1, ","

    .line 152
    .line 153
    filled-new-array {p1}, [Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object p1

    .line 157
    const/4 v0, 0x6

    .line 158
    invoke-static {p2, p1, v0}, Lyr6;->Y0(Ljava/lang/CharSequence;[Ljava/lang/String;I)Ljava/util/List;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    const/4 p2, 0x0

    .line 163
    invoke-static {p2, p1}, Lwx0;->a1(ILjava/util/List;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object p2

    .line 167
    check-cast p2, Ljava/lang/String;

    .line 168
    .line 169
    if-nez p2, :cond_9

    .line 170
    .line 171
    move-object p2, v3

    .line 172
    :cond_9
    invoke-static {v2, p1}, Lwx0;->a1(ILjava/util/List;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    check-cast p1, Ljava/lang/String;

    .line 177
    .line 178
    if-nez p1, :cond_a

    .line 179
    .line 180
    goto :goto_4

    .line 181
    :cond_a
    move-object v3, p1

    .line 182
    :goto_4
    invoke-static {p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 183
    .line 184
    .line 185
    move-result p1

    .line 186
    if-eqz p1, :cond_b

    .line 187
    .line 188
    goto :goto_7

    .line 189
    :cond_b
    new-instance p1, Lm45;

    .line 190
    .line 191
    const-string v0, "id"

    .line 192
    .line 193
    invoke-direct {p1, v0, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 194
    .line 195
    .line 196
    new-instance p2, Lm45;

    .line 197
    .line 198
    const-string v0, "accesskey"

    .line 199
    .line 200
    invoke-direct {p2, v0, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 201
    .line 202
    .line 203
    new-instance v0, Lm45;

    .line 204
    .line 205
    const-string v2, "decode"

    .line 206
    .line 207
    const-string v3, "1"

    .line 208
    .line 209
    invoke-direct {v0, v2, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    new-instance v2, Lm45;

    .line 213
    .line 214
    const-string v3, "fmt"

    .line 215
    .line 216
    const-string v4, "lrc"

    .line 217
    .line 218
    invoke-direct {v2, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 219
    .line 220
    .line 221
    new-instance v3, Lm45;

    .line 222
    .line 223
    const-string v4, "client"

    .line 224
    .line 225
    const-string v6, "android"

    .line 226
    .line 227
    invoke-direct {v3, v4, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 228
    .line 229
    .line 230
    filled-new-array {p1, p2, v0, v2, v3}, [Lm45;

    .line 231
    .line 232
    .line 233
    move-result-object p1

    .line 234
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 235
    .line 236
    .line 237
    move-result-object v3

    .line 238
    iput v1, v5, Lra3;->n:I

    .line 239
    .line 240
    const-string v2, "/lyric"

    .line 241
    .line 242
    const/4 v4, 0x0

    .line 243
    const/16 v6, 0xc

    .line 244
    .line 245
    move-object v1, p0

    .line 246
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object p2

    .line 250
    if-ne p2, v7, :cond_c

    .line 251
    .line 252
    :goto_5
    return-object v7

    .line 253
    :cond_c
    :goto_6
    check-cast p2, Lorg/json/JSONObject;

    .line 254
    .line 255
    if-nez p2, :cond_d

    .line 256
    .line 257
    :goto_7
    return-object v8

    .line 258
    :cond_d
    const-string p0, "decodeContent"

    .line 259
    .line 260
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object p0

    .line 264
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 265
    .line 266
    .line 267
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 268
    .line 269
    .line 270
    move-result p1

    .line 271
    if-nez p1, :cond_e

    .line 272
    .line 273
    move-object v8, p0

    .line 274
    :cond_e
    return-object v8
.end method

.method public final L(IIZLn81;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p4, Lsa3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lsa3;

    .line 7
    .line 8
    iget v1, v0, Lsa3;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lsa3;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lsa3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lsa3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lsa3;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lsa3;->p:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    iget p2, v5, Lsa3;->m:I

    .line 39
    .line 40
    iget p1, v5, Lsa3;->l:I

    .line 41
    .line 42
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    move-object v1, p0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    return-object p0

    .line 54
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    new-instance p4, Lm45;

    .line 58
    .line 59
    const-string v1, "type"

    .line 60
    .line 61
    const-string v3, "21608"

    .line 62
    .line 63
    invoke-direct {p4, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    new-instance v3, Lm45;

    .line 71
    .line 72
    const-string v4, "page"

    .line 73
    .line 74
    invoke-direct {v3, v4, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    new-instance v4, Lm45;

    .line 82
    .line 83
    const-string v6, "pagesize"

    .line 84
    .line 85
    invoke-direct {v4, v6, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    filled-new-array {p4, v3, v4}, [Lm45;

    .line 89
    .line 90
    .line 91
    move-result-object p4

    .line 92
    invoke-static {p4}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    iput p1, v5, Lsa3;->l:I

    .line 97
    .line 98
    iput p2, v5, Lsa3;->m:I

    .line 99
    .line 100
    iput v2, v5, Lsa3;->p:I

    .line 101
    .line 102
    const-string v2, "/top/song"

    .line 103
    .line 104
    const/16 v6, 0x8

    .line 105
    .line 106
    move-object v1, p0

    .line 107
    move v4, p3

    .line 108
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object p4

    .line 112
    if-ne p4, v0, :cond_3

    .line 113
    .line 114
    return-object v0

    .line 115
    :cond_3
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 116
    .line 117
    if-nez p4, :cond_4

    .line 118
    .line 119
    invoke-static {p1, p2}, Lvb3;->v(II)Lvw0;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    return-object p0

    .line 124
    :cond_4
    invoke-virtual {v1, p4, p1, p2}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    return-object p0
.end method

.method public final M(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p4, Lta3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lta3;

    .line 7
    .line 8
    iget v1, v0, Lta3;->r:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lta3;->r:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lta3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lta3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lta3;->p:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lta3;->r:I

    .line 32
    .line 33
    const/4 v7, 0x3

    .line 34
    const/4 v8, 0x2

    .line 35
    const/4 v2, 0x1

    .line 36
    const/4 v9, 0x0

    .line 37
    if-eqz v1, :cond_4

    .line 38
    .line 39
    if-eq v1, v2, :cond_3

    .line 40
    .line 41
    if-eq v1, v8, :cond_2

    .line 42
    .line 43
    if-ne v1, v7, :cond_1

    .line 44
    .line 45
    iget-object p0, v5, Lta3;->l:Lvw0;

    .line 46
    .line 47
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_5

    .line 51
    .line 52
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object v9

    .line 58
    :cond_2
    iget p0, v5, Lta3;->o:I

    .line 59
    .line 60
    iget p1, v5, Lta3;->n:I

    .line 61
    .line 62
    iget-object p2, v5, Lta3;->m:Lvb3;

    .line 63
    .line 64
    iget-object p3, v5, Lta3;->l:Lvw0;

    .line 65
    .line 66
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    move v10, p1

    .line 70
    move p1, p0

    .line 71
    move-object p0, p2

    .line 72
    move p2, v10

    .line 73
    goto/16 :goto_3

    .line 74
    .line 75
    :cond_3
    iget p3, v5, Lta3;->o:I

    .line 76
    .line 77
    iget p2, v5, Lta3;->n:I

    .line 78
    .line 79
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    move-object v1, p0

    .line 83
    goto :goto_2

    .line 84
    :cond_4
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 88
    .line 89
    .line 90
    move-result p4

    .line 91
    if-eqz p4, :cond_5

    .line 92
    .line 93
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0

    .line 98
    :cond_5
    new-instance p4, Lm45;

    .line 99
    .line 100
    const-string v1, "listid"

    .line 101
    .line 102
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    new-instance v1, Lm45;

    .line 110
    .line 111
    const-string v3, "page"

    .line 112
    .line 113
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    new-instance v3, Lm45;

    .line 121
    .line 122
    const-string v4, "pagesize"

    .line 123
    .line 124
    invoke-direct {v3, v4, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    filled-new-array {p4, v1, v3}, [Lm45;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 132
    .line 133
    .line 134
    move-result-object v3

    .line 135
    iput p2, v5, Lta3;->n:I

    .line 136
    .line 137
    iput p3, v5, Lta3;->o:I

    .line 138
    .line 139
    iput v2, v5, Lta3;->r:I

    .line 140
    .line 141
    const-string v2, "/playlist/track/all/new"

    .line 142
    .line 143
    const/4 v4, 0x0

    .line 144
    const/16 v6, 0xc

    .line 145
    .line 146
    move-object v1, p0

    .line 147
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p4

    .line 151
    if-ne p4, v0, :cond_6

    .line 152
    .line 153
    goto :goto_4

    .line 154
    :cond_6
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 155
    .line 156
    if-nez p4, :cond_7

    .line 157
    .line 158
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    return-object p0

    .line 163
    :cond_7
    invoke-virtual {v1, p4, p2, p3}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    iget-object p1, p0, Lvw0;->a:Ljava/util/List;

    .line 168
    .line 169
    iput-object p0, v5, Lta3;->l:Lvw0;

    .line 170
    .line 171
    iput-object v1, v5, Lta3;->m:Lvb3;

    .line 172
    .line 173
    iput p2, v5, Lta3;->n:I

    .line 174
    .line 175
    iput p3, v5, Lta3;->o:I

    .line 176
    .line 177
    iput v8, v5, Lta3;->r:I

    .line 178
    .line 179
    invoke-virtual {v1, p1, v5}, Lvb3;->w(Ljava/util/List;Ln81;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object p4

    .line 183
    if-ne p4, v0, :cond_8

    .line 184
    .line 185
    goto :goto_4

    .line 186
    :cond_8
    move p1, p3

    .line 187
    move-object p3, p0

    .line 188
    move-object p0, v1

    .line 189
    :goto_3
    check-cast p4, Ljava/util/List;

    .line 190
    .line 191
    iput-object p3, v5, Lta3;->l:Lvw0;

    .line 192
    .line 193
    iput-object v9, v5, Lta3;->m:Lvb3;

    .line 194
    .line 195
    iput p2, v5, Lta3;->n:I

    .line 196
    .line 197
    iput p1, v5, Lta3;->o:I

    .line 198
    .line 199
    iput v7, v5, Lta3;->r:I

    .line 200
    .line 201
    invoke-virtual {p0, p4, v5}, Lvb3;->x(Ljava/util/List;Ln81;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object p4

    .line 205
    if-ne p4, v0, :cond_9

    .line 206
    .line 207
    :goto_4
    return-object v0

    .line 208
    :cond_9
    move-object p0, p3

    .line 209
    :goto_5
    check-cast p4, Ljava/util/List;

    .line 210
    .line 211
    invoke-static {p0, p4}, Lvw0;->a(Lvw0;Ljava/util/List;)Lvw0;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    return-object p0
.end method

.method public final P(Lorg/json/JSONObject;)Ldc3;
    .locals 13

    .line 1
    const-string v0, "data"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    move-object v0, p1

    .line 10
    :cond_0
    const-string v1, "token"

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    if-eqz v3, :cond_1

    .line 21
    .line 22
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    :cond_1
    const-string v1, "userid"

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-eqz v4, :cond_2

    .line 37
    .line 38
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-nez v1, :cond_a

    .line 50
    .line 51
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    if-eqz v1, :cond_3

    .line 59
    .line 60
    goto/16 :goto_3

    .line 61
    .line 62
    :cond_3
    const-string p1, "dfid"

    .line 63
    .line 64
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    const/4 v4, 0x0

    .line 76
    if-nez v1, :cond_4

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_4
    move-object p1, v4

    .line 80
    :goto_0
    if-eqz p1, :cond_5

    .line 81
    .line 82
    iput-object p1, p0, Lvb3;->f:Ljava/lang/String;

    .line 83
    .line 84
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    const-string v1, "token="

    .line 87
    .line 88
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string v1, "; userid="

    .line 95
    .line 96
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    iget-object p0, p0, Lvb3;->f:Ljava/lang/String;

    .line 103
    .line 104
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    if-nez v1, :cond_6

    .line 109
    .line 110
    move-object v4, p0

    .line 111
    :cond_6
    if-eqz v4, :cond_7

    .line 112
    .line 113
    const-string p0, "; dfid="

    .line 114
    .line 115
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    :cond_7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v12

    .line 125
    invoke-static {v3}, Lfs6;->A0(Ljava/lang/String;)Ljava/lang/Long;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    if-eqz p0, :cond_8

    .line 130
    .line 131
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 132
    .line 133
    .line 134
    move-result-wide p0

    .line 135
    :goto_1
    move-wide v8, p0

    .line 136
    goto :goto_2

    .line 137
    :cond_8
    const-wide/16 p0, 0x0

    .line 138
    .line 139
    goto :goto_1

    .line 140
    :goto_2
    const-string p0, "nickname"

    .line 141
    .line 142
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    if-eqz p1, :cond_9

    .line 151
    .line 152
    const-string p0, "\u9177\u72d7\u7528\u6237"

    .line 153
    .line 154
    :cond_9
    move-object v10, p0

    .line 155
    const-string p0, "avatar"

    .line 156
    .line 157
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v11

    .line 161
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 162
    .line 163
    .line 164
    new-instance v5, Ldc3;

    .line 165
    .line 166
    const/4 v6, 0x1

    .line 167
    const-string v7, "\u767b\u5f55\u6210\u529f"

    .line 168
    .line 169
    invoke-direct/range {v5 .. v12}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    return-object v5

    .line 173
    :cond_a
    :goto_3
    const/4 p0, 0x0

    .line 174
    const-string v1, "status"

    .line 175
    .line 176
    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 177
    .line 178
    .line 179
    move-result p0

    .line 180
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    const-string v0, "message"

    .line 185
    .line 186
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object p1

    .line 190
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    if-eqz v0, :cond_e

    .line 195
    .line 196
    const/4 p1, 0x1

    .line 197
    const-string v0, "\u7b49\u5f85\u626b\u7801"

    .line 198
    .line 199
    if-eq p0, p1, :cond_b

    .line 200
    .line 201
    const/4 p1, 0x2

    .line 202
    if-eq p0, p1, :cond_d

    .line 203
    .line 204
    const/4 p1, 0x5

    .line 205
    if-eq p0, p1, :cond_c

    .line 206
    .line 207
    :cond_b
    move-object p1, v0

    .line 208
    goto :goto_5

    .line 209
    :cond_c
    const-string p0, "\u5df2\u8fc7\u671f"

    .line 210
    .line 211
    :goto_4
    move-object p1, p0

    .line 212
    goto :goto_5

    .line 213
    :cond_d
    const-string p0, "\u5df2\u626b\u7801\uff0c\u8bf7\u5728\u624b\u673a\u4e0a\u786e\u8ba4"

    .line 214
    .line 215
    goto :goto_4

    .line 216
    :cond_e
    :goto_5
    move-object v2, p1

    .line 217
    new-instance v0, Ldc3;

    .line 218
    .line 219
    const-string v5, ""

    .line 220
    .line 221
    const-wide/16 v3, 0x0

    .line 222
    .line 223
    const/4 v1, 0x0

    .line 224
    move-object v6, v5

    .line 225
    move-object v7, v5

    .line 226
    invoke-direct/range {v0 .. v7}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    return-object v0
.end method

.method public final Q(Lorg/json/JSONObject;)Lkc3;
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    sget-object v2, Lvb3;->k:Ljava/util/List;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-static {v1, v2, v3}, Lvb3;->B(Lorg/json/JSONObject;Ljava/util/List;Z)Lorg/json/JSONObject;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    const-string v9, "hash_128"

    .line 13
    .line 14
    const-string v10, "hash_flac"

    .line 15
    .line 16
    const-string v4, "hash"

    .line 17
    .line 18
    const-string v5, "FileHash"

    .line 19
    .line 20
    const-string v6, "Hash128"

    .line 21
    .line 22
    const-string v7, "SQFileHash"

    .line 23
    .line 24
    const-string v8, "HQFileHash"

    .line 25
    .line 26
    filled-new-array/range {v4 .. v10}, [Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-static {v2, v4}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    const/4 v4, 0x0

    .line 35
    if-nez v6, :cond_0

    .line 36
    .line 37
    return-object v4

    .line 38
    :cond_0
    invoke-static {}, Lxx0;->u()Lfn3;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    const-string v7, "Singers"

    .line 43
    .line 44
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 45
    .line 46
    .line 47
    move-result-object v7

    .line 48
    invoke-static {v0, v5, v7}, Lvb3;->R(Lvb3;Lfn3;Lorg/json/JSONArray;)V

    .line 49
    .line 50
    .line 51
    const-string v7, "singerinfo"

    .line 52
    .line 53
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    invoke-static {v0, v5, v7}, Lvb3;->R(Lvb3;Lfn3;Lorg/json/JSONArray;)V

    .line 58
    .line 59
    .line 60
    invoke-static {v5}, Lxx0;->q(Ljava/util/List;)Lfn3;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    new-instance v5, Ljava/util/HashSet;

    .line 65
    .line 66
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 67
    .line 68
    .line 69
    new-instance v7, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v3}, Lfn3;->listIterator(I)Ljava/util/ListIterator;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    :cond_1
    :goto_0
    move-object v8, v0

    .line 79
    check-cast v8, Ldn2;

    .line 80
    .line 81
    invoke-virtual {v8}, Ldn2;->hasNext()Z

    .line 82
    .line 83
    .line 84
    move-result v9

    .line 85
    if-eqz v9, :cond_2

    .line 86
    .line 87
    invoke-virtual {v8}, Ldn2;->next()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v8

    .line 91
    move-object v9, v8

    .line 92
    check-cast v9, Lel6;

    .line 93
    .line 94
    iget-object v10, v9, Lel6;->b:Ljava/lang/String;

    .line 95
    .line 96
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 97
    .line 98
    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v10

    .line 102
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    iget-object v9, v9, Lel6;->d:Ljava/lang/String;

    .line 106
    .line 107
    new-instance v11, Lm45;

    .line 108
    .line 109
    invoke-direct {v11, v10, v9}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v9

    .line 116
    if-eqz v9, :cond_1

    .line 117
    .line 118
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_2
    new-instance v10, Ljava/util/ArrayList;

    .line 123
    .line 124
    const/16 v0, 0xa

    .line 125
    .line 126
    invoke-static {v7, v0}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 127
    .line 128
    .line 129
    move-result v0

    .line 130
    invoke-direct {v10, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    move v5, v3

    .line 138
    :goto_1
    if-ge v5, v0, :cond_3

    .line 139
    .line 140
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v8

    .line 144
    add-int/lit8 v5, v5, 0x1

    .line 145
    .line 146
    check-cast v8, Lel6;

    .line 147
    .line 148
    iget-object v8, v8, Lel6;->b:Ljava/lang/String;

    .line 149
    .line 150
    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    goto :goto_1

    .line 154
    :cond_3
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 155
    .line 156
    .line 157
    move-result v0

    .line 158
    move v5, v3

    .line 159
    :cond_4
    if-ge v5, v0, :cond_5

    .line 160
    .line 161
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v8

    .line 165
    add-int/lit8 v5, v5, 0x1

    .line 166
    .line 167
    move-object v9, v8

    .line 168
    check-cast v9, Lel6;

    .line 169
    .line 170
    iget-object v9, v9, Lel6;->d:Ljava/lang/String;

    .line 171
    .line 172
    invoke-static {v9}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 173
    .line 174
    .line 175
    move-result v9

    .line 176
    if-nez v9, :cond_4

    .line 177
    .line 178
    goto :goto_2

    .line 179
    :cond_5
    move-object v8, v4

    .line 180
    :goto_2
    check-cast v8, Lel6;

    .line 181
    .line 182
    if-eqz v8, :cond_6

    .line 183
    .line 184
    iget-object v0, v8, Lel6;->d:Ljava/lang/String;

    .line 185
    .line 186
    goto :goto_3

    .line 187
    :cond_6
    move-object v0, v4

    .line 188
    :goto_3
    const-string v5, ""

    .line 189
    .line 190
    if-nez v0, :cond_7

    .line 191
    .line 192
    move-object v0, v5

    .line 193
    :cond_7
    sget-object v8, Lvb3;->l:Ljava/util/List;

    .line 194
    .line 195
    const/4 v9, 0x1

    .line 196
    invoke-static {v1, v8, v9}, Lvb3;->B(Lorg/json/JSONObject;Ljava/util/List;Z)Lorg/json/JSONObject;

    .line 197
    .line 198
    .line 199
    move-result-object v8

    .line 200
    sget-object v11, Lvb3;->j:Ljava/util/List;

    .line 201
    .line 202
    invoke-static {v8, v11}, Lvb3;->z(Lorg/json/JSONObject;Ljava/util/List;)Lm45;

    .line 203
    .line 204
    .line 205
    move-result-object v8

    .line 206
    if-eqz v8, :cond_8

    .line 207
    .line 208
    iget-object v8, v8, Lm45;->j:Ljava/lang/Object;

    .line 209
    .line 210
    check-cast v8, Ljava/lang/String;

    .line 211
    .line 212
    goto :goto_4

    .line 213
    :cond_8
    move-object v8, v4

    .line 214
    :goto_4
    if-nez v8, :cond_a

    .line 215
    .line 216
    invoke-static {v2, v11}, Lvb3;->z(Lorg/json/JSONObject;Ljava/util/List;)Lm45;

    .line 217
    .line 218
    .line 219
    move-result-object v11

    .line 220
    if-eqz v11, :cond_9

    .line 221
    .line 222
    iget-object v11, v11, Lm45;->j:Ljava/lang/Object;

    .line 223
    .line 224
    check-cast v11, Ljava/lang/String;

    .line 225
    .line 226
    goto :goto_5

    .line 227
    :cond_9
    move-object v11, v4

    .line 228
    :goto_5
    if-nez v11, :cond_b

    .line 229
    .line 230
    move-object v11, v5

    .line 231
    goto :goto_6

    .line 232
    :cond_a
    move-object v11, v8

    .line 233
    :cond_b
    :goto_6
    const-string v12, " - "

    .line 234
    .line 235
    invoke-static {v11, v12, v3}, Lyr6;->B0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 236
    .line 237
    .line 238
    move-result v13

    .line 239
    if-eqz v13, :cond_c

    .line 240
    .line 241
    move-object v13, v11

    .line 242
    goto :goto_7

    .line 243
    :cond_c
    move-object v13, v4

    .line 244
    :goto_7
    if-eqz v13, :cond_d

    .line 245
    .line 246
    invoke-static {v13, v12}, Lyr6;->f1(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v13

    .line 250
    invoke-static {v13}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 251
    .line 252
    .line 253
    move-result-object v13

    .line 254
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v13

    .line 258
    goto :goto_8

    .line 259
    :cond_d
    move-object v13, v4

    .line 260
    :goto_8
    if-nez v13, :cond_e

    .line 261
    .line 262
    move-object v13, v5

    .line 263
    :cond_e
    const/4 v14, 0x0

    .line 264
    const/16 v15, 0x3e

    .line 265
    .line 266
    move-object/from16 v16, v11

    .line 267
    .line 268
    const-string v11, "\u3001"

    .line 269
    .line 270
    move-object/from16 v17, v12

    .line 271
    .line 272
    const/4 v12, 0x0

    .line 273
    move-object/from16 v18, v13

    .line 274
    .line 275
    const/4 v13, 0x0

    .line 276
    move-object/from16 v9, v16

    .line 277
    .line 278
    move-object/from16 v3, v17

    .line 279
    .line 280
    move-object/from16 v4, v18

    .line 281
    .line 282
    invoke-static/range {v10 .. v15}, Lwx0;->e1(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;Lnc2;I)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v10

    .line 286
    invoke-static {v10}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 287
    .line 288
    .line 289
    move-result v11

    .line 290
    if-eqz v11, :cond_f

    .line 291
    .line 292
    const-string v25, "author"

    .line 293
    .line 294
    const-string v26, "artist_name"

    .line 295
    .line 296
    const-string v20, "SingerName"

    .line 297
    .line 298
    const-string v21, "singername"

    .line 299
    .line 300
    const-string v22, "author_name"

    .line 301
    .line 302
    const-string v23, "authorName"

    .line 303
    .line 304
    const-string v24, "singer_name"

    .line 305
    .line 306
    filled-new-array/range {v20 .. v26}, [Ljava/lang/String;

    .line 307
    .line 308
    .line 309
    move-result-object v10

    .line 310
    invoke-static {v2, v10}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v10

    .line 314
    if-nez v10, :cond_f

    .line 315
    .line 316
    move-object v10, v5

    .line 317
    :cond_f
    move-object v13, v10

    .line 318
    invoke-static {v13}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 319
    .line 320
    .line 321
    move-result v10

    .line 322
    if-eqz v10, :cond_10

    .line 323
    .line 324
    move-object v13, v4

    .line 325
    :cond_10
    invoke-static {v13}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 326
    .line 327
    .line 328
    move-result v10

    .line 329
    if-eqz v10, :cond_11

    .line 330
    .line 331
    const-string v13, "\u672a\u77e5\u6b4c\u624b"

    .line 332
    .line 333
    :cond_11
    invoke-virtual {v13, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v10

    .line 337
    invoke-static {v9, v10}, Lyr6;->T0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v10

    .line 341
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    invoke-static {v10, v4}, Lyr6;->T0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v4

    .line 349
    invoke-static {v4}, Lyl2;->w(Ljava/lang/String;)Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v4

    .line 353
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 354
    .line 355
    .line 356
    move-result v10

    .line 357
    if-eqz v10, :cond_12

    .line 358
    .line 359
    invoke-static {v9, v3, v9}, Lyr6;->a1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    invoke-static {v3}, Lyl2;->w(Ljava/lang/String;)Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v4

    .line 367
    :cond_12
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 368
    .line 369
    .line 370
    move-result v3

    .line 371
    if-eqz v3, :cond_13

    .line 372
    .line 373
    invoke-static {v9}, Lyl2;->w(Ljava/lang/String;)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v4

    .line 377
    :cond_13
    const-string v3, "AlbumName"

    .line 378
    .line 379
    const-string v10, "album_name"

    .line 380
    .line 381
    const-string v11, "albumname"

    .line 382
    .line 383
    filled-new-array {v3, v10, v11}, [Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v12

    .line 387
    invoke-static {v2, v12}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 388
    .line 389
    .line 390
    move-result-object v12

    .line 391
    if-nez v12, :cond_14

    .line 392
    .line 393
    move-object v12, v5

    .line 394
    :cond_14
    invoke-static {v12}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 395
    .line 396
    .line 397
    move-result v14

    .line 398
    const-string v15, "title"

    .line 399
    .line 400
    move-object/from16 v17, v0

    .line 401
    .line 402
    const-string v0, "name"

    .line 403
    .line 404
    if-eqz v14, :cond_16

    .line 405
    .line 406
    const-string v12, "album_info"

    .line 407
    .line 408
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 409
    .line 410
    .line 411
    move-result-object v12

    .line 412
    if-nez v12, :cond_15

    .line 413
    .line 414
    new-instance v12, Lorg/json/JSONObject;

    .line 415
    .line 416
    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 417
    .line 418
    .line 419
    :cond_15
    filled-new-array {v10, v11, v3, v0, v15}, [Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v14

    .line 423
    invoke-static {v12, v14}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object v12

    .line 427
    if-nez v12, :cond_16

    .line 428
    .line 429
    move-object v12, v5

    .line 430
    :cond_16
    invoke-static {v12}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 431
    .line 432
    .line 433
    move-result v14

    .line 434
    if-eqz v14, :cond_19

    .line 435
    .line 436
    const-string v12, "albuminfo"

    .line 437
    .line 438
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 439
    .line 440
    .line 441
    move-result-object v1

    .line 442
    if-nez v1, :cond_17

    .line 443
    .line 444
    new-instance v1, Lorg/json/JSONObject;

    .line 445
    .line 446
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 447
    .line 448
    .line 449
    :cond_17
    filled-new-array {v10, v11, v3, v0, v15}, [Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    invoke-static {v1, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object v0

    .line 457
    if-nez v0, :cond_18

    .line 458
    .line 459
    move-object v12, v5

    .line 460
    goto :goto_9

    .line 461
    :cond_18
    move-object v12, v0

    .line 462
    :cond_19
    :goto_9
    invoke-static {v9}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 463
    .line 464
    .line 465
    move-result v0

    .line 466
    if-nez v0, :cond_1b

    .line 467
    .line 468
    if-eqz v8, :cond_1a

    .line 469
    .line 470
    invoke-static {v12}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 471
    .line 472
    .line 473
    move-result v0

    .line 474
    if-nez v0, :cond_1b

    .line 475
    .line 476
    invoke-static {v4}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 477
    .line 478
    .line 479
    move-result-object v0

    .line 480
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 481
    .line 482
    .line 483
    move-result-object v0

    .line 484
    invoke-static {v12}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 485
    .line 486
    .line 487
    move-result-object v1

    .line 488
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 489
    .line 490
    .line 491
    move-result-object v1

    .line 492
    invoke-static {v0, v1}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 493
    .line 494
    .line 495
    move-result v0

    .line 496
    if-eqz v0, :cond_1b

    .line 497
    .line 498
    :cond_1a
    const/16 v20, 0x1

    .line 499
    .line 500
    goto :goto_a

    .line 501
    :cond_1b
    const/16 v20, 0x0

    .line 502
    .line 503
    :goto_a
    const-string v33, "duration_128"

    .line 504
    .line 505
    const-string v34, "duration_high"

    .line 506
    .line 507
    const-string v21, "Duration"

    .line 508
    .line 509
    const-string v22, "duration"

    .line 510
    .line 511
    const-string v23, "time_length"

    .line 512
    .line 513
    const-string v24, "timelength"

    .line 514
    .line 515
    const-string v25, "HQDuration"

    .line 516
    .line 517
    const-string v26, "SuperDuration"

    .line 518
    .line 519
    const-string v27, "timelen"

    .line 520
    .line 521
    const-string v28, "timelength_128"

    .line 522
    .line 523
    const-string v29, "timelength_320"

    .line 524
    .line 525
    const-string v30, "timelength_flac"

    .line 526
    .line 527
    const-string v31, "duration_flac"

    .line 528
    .line 529
    const-string v32, "duration_320"

    .line 530
    .line 531
    filled-new-array/range {v21 .. v34}, [Ljava/lang/String;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    invoke-static {v2, v0}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 536
    .line 537
    .line 538
    move-result-wide v0

    .line 539
    const-wide/16 v8, 0x0

    .line 540
    .line 541
    cmp-long v3, v0, v8

    .line 542
    .line 543
    if-gtz v3, :cond_1c

    .line 544
    .line 545
    move-wide v0, v8

    .line 546
    goto :goto_b

    .line 547
    :cond_1c
    const-wide/16 v8, 0x2710

    .line 548
    .line 549
    cmp-long v3, v0, v8

    .line 550
    .line 551
    if-lez v3, :cond_1d

    .line 552
    .line 553
    goto :goto_b

    .line 554
    :cond_1d
    const-wide/16 v8, 0x3e8

    .line 555
    .line 556
    mul-long/2addr v0, v8

    .line 557
    :goto_b
    const-string v3, "albumid"

    .line 558
    .line 559
    const-string v8, "ori_album_id"

    .line 560
    .line 561
    const-string v9, "AlbumID"

    .line 562
    .line 563
    const-string v10, "album_id"

    .line 564
    .line 565
    filled-new-array {v9, v10, v3, v8}, [Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v3

    .line 569
    invoke-static {v2, v3}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 570
    .line 571
    .line 572
    move-result-object v3

    .line 573
    if-nez v3, :cond_1e

    .line 574
    .line 575
    move-object v10, v5

    .line 576
    goto :goto_c

    .line 577
    :cond_1e
    move-object v10, v3

    .line 578
    :goto_c
    const-string v25, "artist_id"

    .line 579
    .line 580
    const-string v26, "author_id"

    .line 581
    .line 582
    const-string v21, "SingerID"

    .line 583
    .line 584
    const-string v22, "singerid"

    .line 585
    .line 586
    const-string v23, "SingerId"

    .line 587
    .line 588
    const-string v24, "AuthorID"

    .line 589
    .line 590
    filled-new-array/range {v21 .. v26}, [Ljava/lang/String;

    .line 591
    .line 592
    .line 593
    move-result-object v3

    .line 594
    invoke-static {v2, v3}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 595
    .line 596
    .line 597
    move-result-object v3

    .line 598
    if-nez v3, :cond_1f

    .line 599
    .line 600
    move-object v3, v5

    .line 601
    :cond_1f
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 602
    .line 603
    .line 604
    move-result v8

    .line 605
    if-eqz v8, :cond_20

    .line 606
    .line 607
    move-object/from16 v11, v17

    .line 608
    .line 609
    goto :goto_d

    .line 610
    :cond_20
    move-object v11, v3

    .line 611
    :goto_d
    const-string v33, "ImgUrl"

    .line 612
    .line 613
    const-string v34, "image"

    .line 614
    .line 615
    const-string v21, "Image"

    .line 616
    .line 617
    const-string v22, "sizable_cover"

    .line 618
    .line 619
    const-string v23, "album_sizable_cover"

    .line 620
    .line 621
    const-string v24, "album_image"

    .line 622
    .line 623
    const-string v25, "albumImage"

    .line 624
    .line 625
    const-string v26, "album_img"

    .line 626
    .line 627
    const-string v27, "albumimg"

    .line 628
    .line 629
    const-string v28, "img"

    .line 630
    .line 631
    const-string v29, "pic"

    .line 632
    .line 633
    const-string v30, "cover"

    .line 634
    .line 635
    const-string v31, "cover_url"

    .line 636
    .line 637
    const-string v32, "imgurl"

    .line 638
    .line 639
    filled-new-array/range {v21 .. v34}, [Ljava/lang/String;

    .line 640
    .line 641
    .line 642
    move-result-object v3

    .line 643
    invoke-static {v2, v3}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 644
    .line 645
    .line 646
    move-result-object v3

    .line 647
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 648
    .line 649
    .line 650
    move-result v8

    .line 651
    if-eqz v8, :cond_22

    .line 652
    .line 653
    const-string v3, "trans_param"

    .line 654
    .line 655
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 656
    .line 657
    .line 658
    move-result-object v3

    .line 659
    if-eqz v3, :cond_21

    .line 660
    .line 661
    const-string v8, "union_cover"

    .line 662
    .line 663
    filled-new-array {v8}, [Ljava/lang/String;

    .line 664
    .line 665
    .line 666
    move-result-object v8

    .line 667
    invoke-static {v3, v8}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 668
    .line 669
    .line 670
    move-result-object v3

    .line 671
    goto :goto_e

    .line 672
    :cond_21
    const/4 v3, 0x0

    .line 673
    :goto_e
    if-nez v3, :cond_22

    .line 674
    .line 675
    move-object v3, v5

    .line 676
    :cond_22
    move-object v14, v3

    .line 677
    const-string v3, "mixsongid"

    .line 678
    .line 679
    const-string v8, "add_mixsongid"

    .line 680
    .line 681
    const-string v9, "album_audio_id"

    .line 682
    .line 683
    const-string v15, "AlbumAudioID"

    .line 684
    .line 685
    move-wide/from16 v17, v0

    .line 686
    .line 687
    const-string v0, "MixSongID"

    .line 688
    .line 689
    filled-new-array {v9, v15, v0, v3, v8}, [Ljava/lang/String;

    .line 690
    .line 691
    .line 692
    move-result-object v0

    .line 693
    invoke-static {v2, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 694
    .line 695
    .line 696
    move-result-object v0

    .line 697
    if-nez v0, :cond_23

    .line 698
    .line 699
    move-object v15, v5

    .line 700
    goto :goto_f

    .line 701
    :cond_23
    move-object v15, v0

    .line 702
    :goto_f
    const-string v0, "Lyrics"

    .line 703
    .line 704
    const-string v1, "Lyric"

    .line 705
    .line 706
    const-string v3, "lyrics"

    .line 707
    .line 708
    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    .line 709
    .line 710
    .line 711
    move-result-object v0

    .line 712
    invoke-static {v2, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 713
    .line 714
    .line 715
    move-result-object v0

    .line 716
    if-nez v0, :cond_24

    .line 717
    .line 718
    goto :goto_10

    .line 719
    :cond_24
    move-object v5, v0

    .line 720
    :goto_10
    const-string v0, "privilege"

    .line 721
    .line 722
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 723
    .line 724
    .line 725
    move-result-object v1

    .line 726
    instance-of v3, v1, Lorg/json/JSONObject;

    .line 727
    .line 728
    const-string v8, "pay_type"

    .line 729
    .line 730
    if-eqz v3, :cond_27

    .line 731
    .line 732
    check-cast v1, Lorg/json/JSONObject;

    .line 733
    .line 734
    const/4 v3, 0x0

    .line 735
    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 736
    .line 737
    .line 738
    move-result v0

    .line 739
    if-nez v0, :cond_26

    .line 740
    .line 741
    invoke-virtual {v1, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 742
    .line 743
    .line 744
    move-result v0

    .line 745
    if-eqz v0, :cond_25

    .line 746
    .line 747
    goto :goto_11

    .line 748
    :cond_25
    move/from16 v16, v3

    .line 749
    .line 750
    goto :goto_12

    .line 751
    :cond_26
    :goto_11
    const/16 v16, 0x1

    .line 752
    .line 753
    goto :goto_12

    .line 754
    :cond_27
    const/4 v3, 0x0

    .line 755
    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 756
    .line 757
    .line 758
    move-result v0

    .line 759
    if-nez v0, :cond_26

    .line 760
    .line 761
    invoke-virtual {v2, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 762
    .line 763
    .line 764
    move-result v0

    .line 765
    if-eqz v0, :cond_25

    .line 766
    .line 767
    goto :goto_11

    .line 768
    :goto_12
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 769
    .line 770
    .line 771
    move-result v0

    .line 772
    if-eqz v0, :cond_28

    .line 773
    .line 774
    const-string v4, "\u672a\u77e5\u6b4c\u66f2"

    .line 775
    .line 776
    :cond_28
    const-string v0, "file_id"

    .line 777
    .line 778
    const-string v1, "FileId"

    .line 779
    .line 780
    const-string v3, "fileid"

    .line 781
    .line 782
    const-string v8, "FileID"

    .line 783
    .line 784
    filled-new-array {v3, v8, v0, v1}, [Ljava/lang/String;

    .line 785
    .line 786
    .line 787
    move-result-object v0

    .line 788
    invoke-static {v2, v0}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 789
    .line 790
    .line 791
    move-result-wide v0

    .line 792
    move-object v9, v12

    .line 793
    move-object v8, v13

    .line 794
    move-wide/from16 v12, v17

    .line 795
    .line 796
    move-object/from16 v17, v5

    .line 797
    .line 798
    new-instance v5, Lkc3;

    .line 799
    .line 800
    move-wide/from16 v18, v0

    .line 801
    .line 802
    move-object/from16 v21, v7

    .line 803
    .line 804
    move-object v7, v4

    .line 805
    invoke-direct/range {v5 .. v21}, Lkc3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;JZLjava/util/List;)V

    .line 806
    .line 807
    .line 808
    return-object v5
.end method

.method public final S(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p4, Lua3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lua3;

    .line 7
    .line 8
    iget v1, v0, Lua3;->r:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lua3;->r:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lua3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lua3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lua3;->p:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lua3;->r:I

    .line 32
    .line 33
    const/4 v7, 0x3

    .line 34
    const/4 v8, 0x2

    .line 35
    const/4 v2, 0x1

    .line 36
    const/4 v9, 0x0

    .line 37
    if-eqz v1, :cond_4

    .line 38
    .line 39
    if-eq v1, v2, :cond_3

    .line 40
    .line 41
    if-eq v1, v8, :cond_2

    .line 42
    .line 43
    if-ne v1, v7, :cond_1

    .line 44
    .line 45
    iget-object p0, v5, Lua3;->l:Lvw0;

    .line 46
    .line 47
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_5

    .line 51
    .line 52
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object v9

    .line 58
    :cond_2
    iget p0, v5, Lua3;->o:I

    .line 59
    .line 60
    iget p1, v5, Lua3;->n:I

    .line 61
    .line 62
    iget-object p2, v5, Lua3;->m:Lvb3;

    .line 63
    .line 64
    iget-object p3, v5, Lua3;->l:Lvw0;

    .line 65
    .line 66
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    move v10, p1

    .line 70
    move p1, p0

    .line 71
    move-object p0, p2

    .line 72
    move p2, v10

    .line 73
    goto/16 :goto_3

    .line 74
    .line 75
    :cond_3
    iget p3, v5, Lua3;->o:I

    .line 76
    .line 77
    iget p2, v5, Lua3;->n:I

    .line 78
    .line 79
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    move-object v1, p0

    .line 83
    goto :goto_2

    .line 84
    :cond_4
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 88
    .line 89
    .line 90
    move-result p4

    .line 91
    if-eqz p4, :cond_5

    .line 92
    .line 93
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0

    .line 98
    :cond_5
    new-instance p4, Lm45;

    .line 99
    .line 100
    const-string v1, "global_collection_id"

    .line 101
    .line 102
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    new-instance v1, Lm45;

    .line 110
    .line 111
    const-string v3, "page"

    .line 112
    .line 113
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    new-instance v3, Lm45;

    .line 121
    .line 122
    const-string v4, "pagesize"

    .line 123
    .line 124
    invoke-direct {v3, v4, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    filled-new-array {p4, v1, v3}, [Lm45;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 132
    .line 133
    .line 134
    move-result-object v3

    .line 135
    iput p2, v5, Lua3;->n:I

    .line 136
    .line 137
    iput p3, v5, Lua3;->o:I

    .line 138
    .line 139
    iput v2, v5, Lua3;->r:I

    .line 140
    .line 141
    const-string v2, "/playlist/track/all"

    .line 142
    .line 143
    const/4 v4, 0x0

    .line 144
    const/16 v6, 0xc

    .line 145
    .line 146
    move-object v1, p0

    .line 147
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p4

    .line 151
    if-ne p4, v0, :cond_6

    .line 152
    .line 153
    goto :goto_4

    .line 154
    :cond_6
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 155
    .line 156
    if-nez p4, :cond_7

    .line 157
    .line 158
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    return-object p0

    .line 163
    :cond_7
    invoke-virtual {v1, p4, p2, p3}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    iget-object p1, p0, Lvw0;->a:Ljava/util/List;

    .line 168
    .line 169
    iput-object p0, v5, Lua3;->l:Lvw0;

    .line 170
    .line 171
    iput-object v1, v5, Lua3;->m:Lvb3;

    .line 172
    .line 173
    iput p2, v5, Lua3;->n:I

    .line 174
    .line 175
    iput p3, v5, Lua3;->o:I

    .line 176
    .line 177
    iput v8, v5, Lua3;->r:I

    .line 178
    .line 179
    invoke-virtual {v1, p1, v5}, Lvb3;->w(Ljava/util/List;Ln81;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object p4

    .line 183
    if-ne p4, v0, :cond_8

    .line 184
    .line 185
    goto :goto_4

    .line 186
    :cond_8
    move p1, p3

    .line 187
    move-object p3, p0

    .line 188
    move-object p0, v1

    .line 189
    :goto_3
    check-cast p4, Ljava/util/List;

    .line 190
    .line 191
    iput-object p3, v5, Lua3;->l:Lvw0;

    .line 192
    .line 193
    iput-object v9, v5, Lua3;->m:Lvb3;

    .line 194
    .line 195
    iput p2, v5, Lua3;->n:I

    .line 196
    .line 197
    iput p1, v5, Lua3;->o:I

    .line 198
    .line 199
    iput v7, v5, Lua3;->r:I

    .line 200
    .line 201
    invoke-virtual {p0, p4, v5}, Lvb3;->x(Ljava/util/List;Ln81;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object p4

    .line 205
    if-ne p4, v0, :cond_9

    .line 206
    .line 207
    :goto_4
    return-object v0

    .line 208
    :cond_9
    move-object p0, p3

    .line 209
    :goto_5
    check-cast p4, Ljava/util/List;

    .line 210
    .line 211
    invoke-static {p0, p4}, Lvw0;->a(Lvw0;Ljava/util/List;)Lvw0;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    return-object p0
.end method

.method public final T(Ln81;)Ljava/io/Serializable;
    .locals 8

    .line 1
    instance-of v0, p1, Lva3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lva3;

    .line 7
    .line 8
    iget v1, v0, Lva3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lva3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lva3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lva3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lva3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lva3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    new-instance p1, Lm45;

    .line 53
    .line 54
    const-string v1, "page"

    .line 55
    .line 56
    const-string v3, "1"

    .line 57
    .line 58
    invoke-direct {p1, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    new-instance v1, Lm45;

    .line 62
    .line 63
    const-string v3, "pagesize"

    .line 64
    .line 65
    const-string v4, "30"

    .line 66
    .line 67
    invoke-direct {v1, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    filled-new-array {p1, v1}, [Lm45;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    iput v2, v5, Lva3;->n:I

    .line 79
    .line 80
    const-string v2, "/user/purchased/albums"

    .line 81
    .line 82
    const/4 v4, 0x0

    .line 83
    const/16 v6, 0xc

    .line 84
    .line 85
    move-object v1, p0

    .line 86
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    if-ne p1, v0, :cond_3

    .line 91
    .line 92
    return-object v0

    .line 93
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 94
    .line 95
    if-nez p1, :cond_4

    .line 96
    .line 97
    goto :goto_3

    .line 98
    :cond_4
    const-string p0, "albums"

    .line 99
    .line 100
    const-string v0, "goods"

    .line 101
    .line 102
    const-string v1, "info"

    .line 103
    .line 104
    const-string v2, "list"

    .line 105
    .line 106
    filled-new-array {v1, v2, p0, v0}, [Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-static {p1, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    if-nez p0, :cond_5

    .line 115
    .line 116
    :goto_3
    sget-object p0, Lby1;->i:Lby1;

    .line 117
    .line 118
    return-object p0

    .line 119
    :cond_5
    const/4 p1, 0x0

    .line 120
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 121
    .line 122
    .line 123
    move-result v0

    .line 124
    invoke-static {p1, v0}, Lul2;->X0(II)La43;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    .line 129
    .line 130
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    :cond_6
    :goto_4
    move-object v1, p1

    .line 138
    check-cast v1, Lz33;

    .line 139
    .line 140
    iget-boolean v2, v1, Lz33;->k:Z

    .line 141
    .line 142
    if-eqz v2, :cond_8

    .line 143
    .line 144
    invoke-virtual {v1}, Lz33;->nextInt()I

    .line 145
    .line 146
    .line 147
    move-result v1

    .line 148
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    if-eqz v1, :cond_7

    .line 153
    .line 154
    invoke-static {v1}, Lvb3;->N(Lorg/json/JSONObject;)Ls93;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    goto :goto_5

    .line 159
    :cond_7
    move-object v1, v7

    .line 160
    :goto_5
    if-eqz v1, :cond_6

    .line 161
    .line 162
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    goto :goto_4

    .line 166
    :cond_8
    return-object v0
.end method

.method public final U(Ln81;)Ljava/io/Serializable;
    .locals 7

    .line 1
    instance-of v0, p1, Lwa3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lwa3;

    .line 7
    .line 8
    iget v1, v0, Lwa3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lwa3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lwa3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lwa3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lwa3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lwa3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    move-object v1, p0

    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    return-object p0

    .line 50
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    new-instance p1, Lm45;

    .line 54
    .line 55
    const-string v1, "page"

    .line 56
    .line 57
    const-string v3, "1"

    .line 58
    .line 59
    invoke-direct {p1, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    new-instance v1, Lm45;

    .line 63
    .line 64
    const-string v3, "pagesize"

    .line 65
    .line 66
    const-string v4, "50"

    .line 67
    .line 68
    invoke-direct {v1, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    filled-new-array {p1, v1}, [Lm45;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    iput v2, v5, Lwa3;->n:I

    .line 80
    .line 81
    const-string v2, "/user/purchased/songs"

    .line 82
    .line 83
    const/4 v4, 0x0

    .line 84
    const/16 v6, 0xc

    .line 85
    .line 86
    move-object v1, p0

    .line 87
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    if-ne p1, v0, :cond_3

    .line 92
    .line 93
    return-object v0

    .line 94
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 95
    .line 96
    if-nez p1, :cond_4

    .line 97
    .line 98
    sget-object p0, Lby1;->i:Lby1;

    .line 99
    .line 100
    return-object p0

    .line 101
    :cond_4
    const-string p0, "songs"

    .line 102
    .line 103
    const-string v0, "goods"

    .line 104
    .line 105
    const-string v2, "info"

    .line 106
    .line 107
    const-string v3, "list"

    .line 108
    .line 109
    filled-new-array {v2, v3, p0, v0}, [Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-static {p1, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-virtual {v1, p0}, Lvb3;->v0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    check-cast p0, Ljava/io/Serializable;

    .line 122
    .line 123
    return-object p0
.end method

.method public final V(Lorg/json/JSONObject;Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Lxa3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lxa3;

    .line 7
    .line 8
    iget v1, v0, Lxa3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lxa3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lxa3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lxa3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lxa3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lxa3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    const/4 v3, 0x0

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    move-object v1, p0

    .line 43
    goto :goto_4

    .line 44
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    return-object v3

    .line 50
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    move-object p2, v3

    .line 54
    new-instance v3, Ljava/util/HashMap;

    .line 55
    .line 56
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    if-eqz v4, :cond_5

    .line 71
    .line 72
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    check-cast v4, Ljava/lang/String;

    .line 77
    .line 78
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v6

    .line 82
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v7

    .line 89
    if-lez v7, :cond_4

    .line 90
    .line 91
    goto :goto_3

    .line 92
    :cond_4
    move-object v6, p2

    .line 93
    :goto_3
    if-eqz v6, :cond_3

    .line 94
    .line 95
    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 100
    .line 101
    .line 102
    move-result-wide p1

    .line 103
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    const-string p2, "timestamp"

    .line 108
    .line 109
    invoke-virtual {v3, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    iput v2, v5, Lxa3;->n:I

    .line 113
    .line 114
    const-string v2, "/login/qq/qr/check"

    .line 115
    .line 116
    const/4 v4, 0x0

    .line 117
    const/16 v6, 0xc

    .line 118
    .line 119
    move-object v1, p0

    .line 120
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p2

    .line 124
    if-ne p2, v0, :cond_6

    .line 125
    .line 126
    return-object v0

    .line 127
    :cond_6
    :goto_4
    check-cast p2, Lorg/json/JSONObject;

    .line 128
    .line 129
    if-nez p2, :cond_7

    .line 130
    .line 131
    new-instance v0, Ldc3;

    .line 132
    .line 133
    const-string v5, ""

    .line 134
    .line 135
    const-wide/16 v3, 0x0

    .line 136
    .line 137
    const/4 v1, 0x0

    .line 138
    const-string v2, "\u7f51\u7edc\u9519\u8bef"

    .line 139
    .line 140
    move-object v6, v5

    .line 141
    move-object v7, v5

    .line 142
    invoke-direct/range {v0 .. v7}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    return-object v0

    .line 146
    :cond_7
    invoke-virtual {v1, p2}, Lvb3;->P(Lorg/json/JSONObject;)Ldc3;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    return-object p0
.end method

.method public final W(Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p1, Lya3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lya3;

    .line 7
    .line 8
    iget v1, v0, Lya3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lya3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lya3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lya3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lya3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lya3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 53
    .line 54
    .line 55
    move-result-wide v3

    .line 56
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    const-string v1, "timestamp"

    .line 61
    .line 62
    invoke-static {v1, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    iput v2, v5, Lya3;->n:I

    .line 70
    .line 71
    const-string v2, "/login/qq/qr/create"

    .line 72
    .line 73
    const/4 v4, 0x0

    .line 74
    const/16 v6, 0xc

    .line 75
    .line 76
    move-object v1, p0

    .line 77
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    if-ne p1, v0, :cond_3

    .line 82
    .line 83
    return-object v0

    .line 84
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 85
    .line 86
    if-nez p1, :cond_4

    .line 87
    .line 88
    goto :goto_4

    .line 89
    :cond_4
    const-string p0, "data"

    .line 90
    .line 91
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    if-nez p0, :cond_5

    .line 96
    .line 97
    goto :goto_3

    .line 98
    :cond_5
    move-object p1, p0

    .line 99
    :goto_3
    const-string p0, "qrcode_img"

    .line 100
    .line 101
    const-string v0, "image"

    .line 102
    .line 103
    const-string v1, "qrcode"

    .line 104
    .line 105
    const-string v2, "base64"

    .line 106
    .line 107
    filled-new-array {v1, v2, p0, v0}, [Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-static {p1, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    if-nez p0, :cond_6

    .line 116
    .line 117
    const-string p0, ""

    .line 118
    .line 119
    :cond_6
    const-string v0, "qrcodeurl"

    .line 120
    .line 121
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 126
    .line 127
    .line 128
    move-result v1

    .line 129
    if-eqz v1, :cond_7

    .line 130
    .line 131
    const-string v0, "url"

    .line 132
    .line 133
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    :cond_7
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    if-eqz v1, :cond_8

    .line 142
    .line 143
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 144
    .line 145
    .line 146
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    if-eqz v1, :cond_8

    .line 151
    .line 152
    :goto_4
    return-object v7

    .line 153
    :cond_8
    new-instance v1, Lmc3;

    .line 154
    .line 155
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    .line 157
    .line 158
    const-string v2, "qq"

    .line 159
    .line 160
    invoke-direct {v1, v2, p0, v0, p1}, Lmc3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 161
    .line 162
    .line 163
    return-object v1
.end method

.method public final X(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Lza3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lza3;

    .line 7
    .line 8
    iget v1, v0, Lza3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lza3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lza3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lza3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lza3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lza3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    move-object v1, p0

    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    return-object p0

    .line 50
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    const-string p2, "key"

    .line 54
    .line 55
    invoke-static {p2, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    iput v2, v5, Lza3;->n:I

    .line 63
    .line 64
    const-string v2, "/login/qr/check"

    .line 65
    .line 66
    const/4 v4, 0x0

    .line 67
    const/16 v6, 0xc

    .line 68
    .line 69
    move-object v1, p0

    .line 70
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    if-ne p2, v0, :cond_3

    .line 75
    .line 76
    return-object v0

    .line 77
    :cond_3
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 78
    .line 79
    if-nez p2, :cond_4

    .line 80
    .line 81
    new-instance v0, Ldc3;

    .line 82
    .line 83
    const-string v5, ""

    .line 84
    .line 85
    const-wide/16 v3, 0x0

    .line 86
    .line 87
    const/4 v1, 0x0

    .line 88
    const-string v2, "\u7f51\u7edc\u9519\u8bef"

    .line 89
    .line 90
    move-object v6, v5

    .line 91
    move-object v7, v5

    .line 92
    invoke-direct/range {v0 .. v7}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    return-object v0

    .line 96
    :cond_4
    invoke-virtual {v1, p2}, Lvb3;->P(Lorg/json/JSONObject;)Ldc3;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0
.end method

.method public final Y(Ln81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p1, Lab3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lab3;

    .line 7
    .line 8
    iget v1, v0, Lab3;->o:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lab3;->o:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lab3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lab3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lab3;->m:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lab3;->o:I

    .line 32
    .line 33
    const-string v7, "data"

    .line 34
    .line 35
    const-string v8, "timestamp"

    .line 36
    .line 37
    const/4 v9, 0x2

    .line 38
    const/4 v2, 0x1

    .line 39
    const/4 v10, 0x0

    .line 40
    if-eqz v1, :cond_3

    .line 41
    .line 42
    if-eq v1, v2, :cond_2

    .line 43
    .line 44
    if-ne v1, v9, :cond_1

    .line 45
    .line 46
    iget-object p0, v5, Lab3;->l:Ljava/lang/String;

    .line 47
    .line 48
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto/16 :goto_5

    .line 52
    .line 53
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 54
    .line 55
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    return-object v10

    .line 59
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    move-object v1, p0

    .line 63
    goto :goto_2

    .line 64
    :cond_3
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v3

    .line 71
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-static {v8, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    iput v2, v5, Lab3;->o:I

    .line 83
    .line 84
    const-string v2, "/login/qr/key"

    .line 85
    .line 86
    const/4 v4, 0x0

    .line 87
    const/16 v6, 0xc

    .line 88
    .line 89
    move-object v1, p0

    .line 90
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    if-ne p1, v0, :cond_4

    .line 95
    .line 96
    goto :goto_4

    .line 97
    :cond_4
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 98
    .line 99
    if-nez p1, :cond_5

    .line 100
    .line 101
    goto/16 :goto_7

    .line 102
    .line 103
    :cond_5
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    if-nez p0, :cond_6

    .line 108
    .line 109
    goto :goto_3

    .line 110
    :cond_6
    move-object p1, p0

    .line 111
    :goto_3
    const-string p0, "qrcode"

    .line 112
    .line 113
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 118
    .line 119
    .line 120
    move-result v2

    .line 121
    const-string v3, "key"

    .line 122
    .line 123
    if-eqz v2, :cond_7

    .line 124
    .line 125
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-eqz p1, :cond_8

    .line 137
    .line 138
    goto :goto_7

    .line 139
    :cond_8
    new-instance p1, Lm45;

    .line 140
    .line 141
    invoke-direct {p1, v3, p0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    new-instance v2, Lm45;

    .line 145
    .line 146
    const-string v3, "qrimg"

    .line 147
    .line 148
    const-string v4, "true"

    .line 149
    .line 150
    invoke-direct {v2, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 154
    .line 155
    .line 156
    move-result-wide v3

    .line 157
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v3

    .line 161
    new-instance v4, Lm45;

    .line 162
    .line 163
    invoke-direct {v4, v8, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 164
    .line 165
    .line 166
    filled-new-array {p1, v2, v4}, [Lm45;

    .line 167
    .line 168
    .line 169
    move-result-object p1

    .line 170
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    iput-object p0, v5, Lab3;->l:Ljava/lang/String;

    .line 175
    .line 176
    iput v9, v5, Lab3;->o:I

    .line 177
    .line 178
    const-string v2, "/login/qr/create"

    .line 179
    .line 180
    const/4 v4, 0x0

    .line 181
    const/16 v6, 0xc

    .line 182
    .line 183
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object p1

    .line 187
    if-ne p1, v0, :cond_9

    .line 188
    .line 189
    :goto_4
    return-object v0

    .line 190
    :cond_9
    :goto_5
    check-cast p1, Lorg/json/JSONObject;

    .line 191
    .line 192
    if-nez p1, :cond_a

    .line 193
    .line 194
    goto :goto_7

    .line 195
    :cond_a
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    if-nez v0, :cond_b

    .line 200
    .line 201
    goto :goto_6

    .line 202
    :cond_b
    move-object p1, v0

    .line 203
    :goto_6
    const-string v0, "url"

    .line 204
    .line 205
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    const-string v1, "base64"

    .line 210
    .line 211
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 216
    .line 217
    .line 218
    move-result v2

    .line 219
    if-eqz v2, :cond_c

    .line 220
    .line 221
    const-string v1, "qrcode_img"

    .line 222
    .line 223
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    :cond_c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 228
    .line 229
    .line 230
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 231
    .line 232
    .line 233
    move-result p1

    .line 234
    if-eqz p1, :cond_d

    .line 235
    .line 236
    :goto_7
    return-object v10

    .line 237
    :cond_d
    new-instance p1, Lhc3;

    .line 238
    .line 239
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 243
    .line 244
    .line 245
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 246
    .line 247
    .line 248
    iput-object p0, p1, Lhc3;->a:Ljava/lang/String;

    .line 249
    .line 250
    iput-object v0, p1, Lhc3;->b:Ljava/lang/String;

    .line 251
    .line 252
    iput-object v1, p1, Lhc3;->c:Ljava/lang/String;

    .line 253
    .line 254
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 255
    .line 256
    .line 257
    return-object p1
.end method

.method public final Z(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    instance-of v2, v1, Lbb3;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lbb3;

    .line 11
    .line 12
    iget v3, v2, Lbb3;->z:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lbb3;->z:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lbb3;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, Lbb3;-><init>(Lvb3;Ln81;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, Lbb3;->x:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v6, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v3, v2, Lbb3;->z:I

    .line 34
    .line 35
    const/4 v8, 0x3

    .line 36
    const/4 v9, 0x2

    .line 37
    const/4 v4, 0x1

    .line 38
    const-string v10, "MP3"

    .line 39
    .line 40
    if-eqz v3, :cond_4

    .line 41
    .line 42
    if-eq v3, v4, :cond_3

    .line 43
    .line 44
    if-eq v3, v9, :cond_2

    .line 45
    .line 46
    if-ne v3, v8, :cond_1

    .line 47
    .line 48
    iget v3, v2, Lbb3;->u:I

    .line 49
    .line 50
    iget v4, v2, Lbb3;->t:I

    .line 51
    .line 52
    iget v5, v2, Lbb3;->s:I

    .line 53
    .line 54
    iget-object v13, v2, Lbb3;->r:Lm45;

    .line 55
    .line 56
    iget-object v14, v2, Lbb3;->q:Lnr6;

    .line 57
    .line 58
    iget-object v15, v2, Lbb3;->p:Ljava/util/Iterator;

    .line 59
    .line 60
    iget-object v8, v2, Lbb3;->o:Ljava/util/Collection;

    .line 61
    .line 62
    check-cast v8, Ljava/util/Collection;

    .line 63
    .line 64
    iget-object v9, v2, Lbb3;->n:Lsv5;

    .line 65
    .line 66
    check-cast v9, Ljava/util/List;

    .line 67
    .line 68
    iget-object v9, v2, Lbb3;->m:Lsv5;

    .line 69
    .line 70
    const/16 v17, 0x0

    .line 71
    .line 72
    iget-object v12, v2, Lbb3;->l:Ljava/lang/String;

    .line 73
    .line 74
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    move-object/from16 v18, v17

    .line 78
    .line 79
    const/16 v16, 0x2

    .line 80
    .line 81
    const/16 v17, 0x3

    .line 82
    .line 83
    goto/16 :goto_8

    .line 84
    .line 85
    :cond_1
    const/16 v17, 0x0

    .line 86
    .line 87
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 88
    .line 89
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    return-object v17

    .line 93
    :cond_2
    const/16 v17, 0x0

    .line 94
    .line 95
    iget v3, v2, Lbb3;->w:I

    .line 96
    .line 97
    iget v4, v2, Lbb3;->v:I

    .line 98
    .line 99
    iget v5, v2, Lbb3;->u:I

    .line 100
    .line 101
    iget v8, v2, Lbb3;->t:I

    .line 102
    .line 103
    iget v9, v2, Lbb3;->s:I

    .line 104
    .line 105
    iget-object v12, v2, Lbb3;->r:Lm45;

    .line 106
    .line 107
    iget-object v13, v2, Lbb3;->q:Lnr6;

    .line 108
    .line 109
    iget-object v14, v2, Lbb3;->p:Ljava/util/Iterator;

    .line 110
    .line 111
    iget-object v15, v2, Lbb3;->o:Ljava/util/Collection;

    .line 112
    .line 113
    check-cast v15, Ljava/util/Collection;

    .line 114
    .line 115
    iget-object v7, v2, Lbb3;->n:Lsv5;

    .line 116
    .line 117
    check-cast v7, Ljava/util/List;

    .line 118
    .line 119
    iget-object v7, v2, Lbb3;->m:Lsv5;

    .line 120
    .line 121
    iget-object v11, v2, Lbb3;->l:Ljava/lang/String;

    .line 122
    .line 123
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    move-object v0, v12

    .line 127
    move v12, v8

    .line 128
    move-object v8, v15

    .line 129
    move-object v15, v0

    .line 130
    move-object v0, v14

    .line 131
    const/16 v16, 0x2

    .line 132
    .line 133
    move-object v14, v13

    .line 134
    move v13, v5

    .line 135
    move-object v5, v2

    .line 136
    goto/16 :goto_5

    .line 137
    .line 138
    :cond_3
    const/16 v17, 0x0

    .line 139
    .line 140
    iget-object v3, v2, Lbb3;->n:Lsv5;

    .line 141
    .line 142
    iget-object v4, v2, Lbb3;->m:Lsv5;

    .line 143
    .line 144
    iget-object v5, v2, Lbb3;->l:Ljava/lang/String;

    .line 145
    .line 146
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 147
    .line 148
    .line 149
    goto :goto_1

    .line 150
    :cond_4
    const/16 v17, 0x0

    .line 151
    .line 152
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    new-instance v3, Lsv5;

    .line 156
    .line 157
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 158
    .line 159
    .line 160
    move-object/from16 v1, p2

    .line 161
    .line 162
    iput-object v1, v3, Lsv5;->i:Ljava/lang/Object;

    .line 163
    .line 164
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    if-eqz v1, :cond_8

    .line 169
    .line 170
    invoke-static/range {p1 .. p1}, Lxx0;->S(Ljava/lang/Object;)Ljava/util/List;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    move-object/from16 v5, p1

    .line 175
    .line 176
    iput-object v5, v2, Lbb3;->l:Ljava/lang/String;

    .line 177
    .line 178
    iput-object v3, v2, Lbb3;->m:Lsv5;

    .line 179
    .line 180
    iput-object v3, v2, Lbb3;->n:Lsv5;

    .line 181
    .line 182
    iput v4, v2, Lbb3;->z:I

    .line 183
    .line 184
    invoke-virtual {v0, v1, v2}, Lvb3;->r0(Ljava/util/List;Ln81;)Ljava/io/Serializable;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    if-ne v1, v6, :cond_5

    .line 189
    .line 190
    goto/16 :goto_7

    .line 191
    .line 192
    :cond_5
    move-object v4, v3

    .line 193
    :goto_1
    check-cast v1, Ljava/util/Map;

    .line 194
    .line 195
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object v1

    .line 199
    check-cast v1, Lkc3;

    .line 200
    .line 201
    if-eqz v1, :cond_6

    .line 202
    .line 203
    iget-object v1, v1, Lkc3;->i:Ljava/lang/String;

    .line 204
    .line 205
    goto :goto_2

    .line 206
    :cond_6
    move-object/from16 v1, v17

    .line 207
    .line 208
    :goto_2
    if-nez v1, :cond_7

    .line 209
    .line 210
    const-string v1, ""

    .line 211
    .line 212
    :cond_7
    iput-object v1, v3, Lsv5;->i:Ljava/lang/Object;

    .line 213
    .line 214
    move-object v3, v4

    .line 215
    goto :goto_3

    .line 216
    :cond_8
    move-object/from16 v5, p1

    .line 217
    .line 218
    :goto_3
    sget-object v1, Lnr6;->m:Lnr6;

    .line 219
    .line 220
    new-instance v4, Ljava/lang/Integer;

    .line 221
    .line 222
    const/4 v7, 0x0

    .line 223
    invoke-direct {v4, v7}, Ljava/lang/Integer;-><init>(I)V

    .line 224
    .line 225
    .line 226
    new-instance v7, Lm45;

    .line 227
    .line 228
    const-string v8, "FLAC"

    .line 229
    .line 230
    invoke-direct {v7, v8, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    new-instance v4, Lm45;

    .line 234
    .line 235
    invoke-direct {v4, v1, v7}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 236
    .line 237
    .line 238
    sget-object v1, Lnr6;->k:Lnr6;

    .line 239
    .line 240
    new-instance v7, Ljava/lang/Integer;

    .line 241
    .line 242
    const v8, 0x4e200

    .line 243
    .line 244
    .line 245
    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    .line 246
    .line 247
    .line 248
    new-instance v8, Lm45;

    .line 249
    .line 250
    invoke-direct {v8, v10, v7}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 251
    .line 252
    .line 253
    new-instance v7, Lm45;

    .line 254
    .line 255
    invoke-direct {v7, v1, v8}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 256
    .line 257
    .line 258
    sget-object v1, Lnr6;->j:Lnr6;

    .line 259
    .line 260
    new-instance v8, Ljava/lang/Integer;

    .line 261
    .line 262
    const v9, 0x1f400

    .line 263
    .line 264
    .line 265
    invoke-direct {v8, v9}, Ljava/lang/Integer;-><init>(I)V

    .line 266
    .line 267
    .line 268
    new-instance v9, Lm45;

    .line 269
    .line 270
    invoke-direct {v9, v10, v8}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 271
    .line 272
    .line 273
    new-instance v8, Lm45;

    .line 274
    .line 275
    invoke-direct {v8, v1, v9}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 276
    .line 277
    .line 278
    filled-new-array {v4, v7, v8}, [Lm45;

    .line 279
    .line 280
    .line 281
    move-result-object v1

    .line 282
    invoke-static {v1}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    new-instance v4, Ljava/util/ArrayList;

    .line 287
    .line 288
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 289
    .line 290
    .line 291
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 292
    .line 293
    .line 294
    move-result-object v1

    .line 295
    move-object v7, v1

    .line 296
    move-object v8, v3

    .line 297
    move-object v9, v4

    .line 298
    move-object v1, v5

    .line 299
    const/4 v11, 0x0

    .line 300
    const/4 v12, 0x0

    .line 301
    const/4 v13, 0x0

    .line 302
    move-object v5, v2

    .line 303
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 304
    .line 305
    .line 306
    move-result v2

    .line 307
    if-eqz v2, :cond_f

    .line 308
    .line 309
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-result-object v2

    .line 313
    check-cast v2, Lm45;

    .line 314
    .line 315
    iget-object v3, v2, Lm45;->i:Ljava/lang/Object;

    .line 316
    .line 317
    move-object v14, v3

    .line 318
    check-cast v14, Lnr6;

    .line 319
    .line 320
    iget-object v2, v2, Lm45;->j:Ljava/lang/Object;

    .line 321
    .line 322
    move-object v15, v2

    .line 323
    check-cast v15, Lm45;

    .line 324
    .line 325
    iget-object v2, v8, Lsv5;->i:Ljava/lang/Object;

    .line 326
    .line 327
    check-cast v2, Ljava/lang/String;

    .line 328
    .line 329
    iget-object v3, v14, Lnr6;->i:Ljava/lang/String;

    .line 330
    .line 331
    iput-object v1, v5, Lbb3;->l:Ljava/lang/String;

    .line 332
    .line 333
    iput-object v8, v5, Lbb3;->m:Lsv5;

    .line 334
    .line 335
    move-object/from16 v4, v17

    .line 336
    .line 337
    iput-object v4, v5, Lbb3;->n:Lsv5;

    .line 338
    .line 339
    move-object v4, v9

    .line 340
    check-cast v4, Ljava/util/Collection;

    .line 341
    .line 342
    iput-object v4, v5, Lbb3;->o:Ljava/util/Collection;

    .line 343
    .line 344
    iput-object v7, v5, Lbb3;->p:Ljava/util/Iterator;

    .line 345
    .line 346
    iput-object v14, v5, Lbb3;->q:Lnr6;

    .line 347
    .line 348
    iput-object v15, v5, Lbb3;->r:Lm45;

    .line 349
    .line 350
    iput v11, v5, Lbb3;->s:I

    .line 351
    .line 352
    iput v12, v5, Lbb3;->t:I

    .line 353
    .line 354
    iput v13, v5, Lbb3;->u:I

    .line 355
    .line 356
    const/4 v4, 0x0

    .line 357
    iput v4, v5, Lbb3;->v:I

    .line 358
    .line 359
    iput v4, v5, Lbb3;->w:I

    .line 360
    .line 361
    const/4 v4, 0x2

    .line 362
    iput v4, v5, Lbb3;->z:I

    .line 363
    .line 364
    move/from16 v16, v4

    .line 365
    .line 366
    const-string v4, "/song/url"

    .line 367
    .line 368
    invoke-virtual/range {v0 .. v5}, Lvb3;->d0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/io/Serializable;

    .line 369
    .line 370
    .line 371
    move-result-object v2

    .line 372
    if-ne v2, v6, :cond_9

    .line 373
    .line 374
    goto/16 :goto_7

    .line 375
    .line 376
    :cond_9
    move-object v0, v7

    .line 377
    move-object v7, v8

    .line 378
    move-object v8, v9

    .line 379
    move v9, v11

    .line 380
    const/4 v3, 0x0

    .line 381
    const/4 v4, 0x0

    .line 382
    move-object v11, v1

    .line 383
    move-object v1, v2

    .line 384
    :goto_5
    check-cast v1, Lm45;

    .line 385
    .line 386
    iget-object v2, v1, Lm45;->i:Ljava/lang/Object;

    .line 387
    .line 388
    check-cast v2, Llc3;

    .line 389
    .line 390
    iget-object v1, v1, Lm45;->j:Ljava/lang/Object;

    .line 391
    .line 392
    check-cast v1, Ljava/lang/Boolean;

    .line 393
    .line 394
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 395
    .line 396
    .line 397
    move-result v1

    .line 398
    if-eqz v1, :cond_a

    .line 399
    .line 400
    const/4 v4, 0x0

    .line 401
    const/16 v17, 0x3

    .line 402
    .line 403
    const/16 v18, 0x0

    .line 404
    .line 405
    :goto_6
    move-object v1, v11

    .line 406
    move v11, v9

    .line 407
    move-object v9, v8

    .line 408
    move-object v8, v7

    .line 409
    move-object v7, v0

    .line 410
    goto/16 :goto_a

    .line 411
    .line 412
    :cond_a
    if-nez v2, :cond_c

    .line 413
    .line 414
    iget-object v1, v14, Lnr6;->i:Ljava/lang/String;

    .line 415
    .line 416
    iput-object v11, v5, Lbb3;->l:Ljava/lang/String;

    .line 417
    .line 418
    iput-object v7, v5, Lbb3;->m:Lsv5;

    .line 419
    .line 420
    const/4 v2, 0x0

    .line 421
    iput-object v2, v5, Lbb3;->n:Lsv5;

    .line 422
    .line 423
    move-object v2, v8

    .line 424
    check-cast v2, Ljava/util/Collection;

    .line 425
    .line 426
    iput-object v2, v5, Lbb3;->o:Ljava/util/Collection;

    .line 427
    .line 428
    iput-object v0, v5, Lbb3;->p:Ljava/util/Iterator;

    .line 429
    .line 430
    iput-object v14, v5, Lbb3;->q:Lnr6;

    .line 431
    .line 432
    iput-object v15, v5, Lbb3;->r:Lm45;

    .line 433
    .line 434
    iput v9, v5, Lbb3;->s:I

    .line 435
    .line 436
    iput v12, v5, Lbb3;->t:I

    .line 437
    .line 438
    iput v13, v5, Lbb3;->u:I

    .line 439
    .line 440
    iput v4, v5, Lbb3;->v:I

    .line 441
    .line 442
    iput v3, v5, Lbb3;->w:I

    .line 443
    .line 444
    const/4 v2, 0x3

    .line 445
    iput v2, v5, Lbb3;->z:I

    .line 446
    .line 447
    const-string v4, "/song/url"

    .line 448
    .line 449
    move v3, v2

    .line 450
    const-string v2, ""

    .line 451
    .line 452
    const/16 v18, 0x0

    .line 453
    .line 454
    move/from16 v17, v3

    .line 455
    .line 456
    move-object v3, v1

    .line 457
    move-object v1, v11

    .line 458
    move-object v11, v0

    .line 459
    move-object/from16 v0, p0

    .line 460
    .line 461
    invoke-virtual/range {v0 .. v5}, Lvb3;->d0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/io/Serializable;

    .line 462
    .line 463
    .line 464
    move-result-object v2

    .line 465
    if-ne v2, v6, :cond_b

    .line 466
    .line 467
    :goto_7
    return-object v6

    .line 468
    :cond_b
    move v4, v12

    .line 469
    move v3, v13

    .line 470
    move-object v13, v15

    .line 471
    move-object v12, v1

    .line 472
    move-object v1, v2

    .line 473
    move-object v2, v5

    .line 474
    move v5, v9

    .line 475
    move-object v15, v11

    .line 476
    move-object v9, v7

    .line 477
    :goto_8
    check-cast v1, Lm45;

    .line 478
    .line 479
    iget-object v0, v1, Lm45;->i:Ljava/lang/Object;

    .line 480
    .line 481
    check-cast v0, Llc3;

    .line 482
    .line 483
    move-object v7, v9

    .line 484
    move-object v11, v12

    .line 485
    move v12, v4

    .line 486
    move v9, v5

    .line 487
    move-object v5, v2

    .line 488
    move-object v2, v0

    .line 489
    move-object v0, v15

    .line 490
    move-object v15, v13

    .line 491
    move v13, v3

    .line 492
    goto :goto_9

    .line 493
    :cond_c
    move-object v1, v11

    .line 494
    const/16 v17, 0x3

    .line 495
    .line 496
    const/16 v18, 0x0

    .line 497
    .line 498
    move-object v11, v0

    .line 499
    move-object v11, v1

    .line 500
    :goto_9
    if-nez v2, :cond_d

    .line 501
    .line 502
    move-object/from16 v4, v18

    .line 503
    .line 504
    goto :goto_6

    .line 505
    :cond_d
    new-instance v4, Lgx0;

    .line 506
    .line 507
    new-instance v1, Lwn;

    .line 508
    .line 509
    iget-object v2, v15, Lm45;->i:Ljava/lang/Object;

    .line 510
    .line 511
    check-cast v2, Ljava/lang/String;

    .line 512
    .line 513
    iget-object v3, v15, Lm45;->j:Ljava/lang/Object;

    .line 514
    .line 515
    check-cast v3, Ljava/lang/Number;

    .line 516
    .line 517
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 518
    .line 519
    .line 520
    move-result v3

    .line 521
    const/4 v15, 0x0

    .line 522
    invoke-direct {v1, v2, v15, v15, v3}, Lwn;-><init>(Ljava/lang/String;III)V

    .line 523
    .line 524
    .line 525
    invoke-direct {v4, v14, v1}, Lgx0;-><init>(Lnr6;Lwn;)V

    .line 526
    .line 527
    .line 528
    goto :goto_6

    .line 529
    :goto_a
    if-eqz v4, :cond_e

    .line 530
    .line 531
    invoke-interface {v9, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 532
    .line 533
    .line 534
    :cond_e
    move-object/from16 v0, p0

    .line 535
    .line 536
    move-object/from16 v17, v18

    .line 537
    .line 538
    goto/16 :goto_4

    .line 539
    .line 540
    :cond_f
    check-cast v9, Ljava/util/List;

    .line 541
    .line 542
    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    .line 543
    .line 544
    .line 545
    move-result v0

    .line 546
    if-eqz v0, :cond_10

    .line 547
    .line 548
    new-instance v0, Lgx0;

    .line 549
    .line 550
    sget-object v1, Lnr6;->j:Lnr6;

    .line 551
    .line 552
    new-instance v2, Lwn;

    .line 553
    .line 554
    const v9, 0x1f400

    .line 555
    .line 556
    .line 557
    const/4 v15, 0x0

    .line 558
    invoke-direct {v2, v10, v15, v15, v9}, Lwn;-><init>(Ljava/lang/String;III)V

    .line 559
    .line 560
    .line 561
    invoke-direct {v0, v1, v2}, Lgx0;-><init>(Lnr6;Lwn;)V

    .line 562
    .line 563
    .line 564
    invoke-static {v0}, Lxx0;->S(Ljava/lang/Object;)Ljava/util/List;

    .line 565
    .line 566
    .line 567
    move-result-object v0

    .line 568
    return-object v0

    .line 569
    :cond_10
    return-object v9
.end method

.method public final a(Ln81;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p1, Lt93;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lt93;

    .line 7
    .line 8
    iget v1, v0, Lt93;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lt93;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lt93;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lt93;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lt93;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lt93;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iput v2, v5, Lt93;->n:I

    .line 53
    .line 54
    const-string v2, "/user/detail"

    .line 55
    .line 56
    const/4 v3, 0x0

    .line 57
    const/4 v4, 0x0

    .line 58
    const/16 v6, 0xe

    .line 59
    .line 60
    move-object v1, p0

    .line 61
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    if-ne p1, v0, :cond_3

    .line 66
    .line 67
    return-object v0

    .line 68
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 69
    .line 70
    if-nez p1, :cond_4

    .line 71
    .line 72
    goto :goto_5

    .line 73
    :cond_4
    const-string p0, "data"

    .line 74
    .line 75
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    if-nez p0, :cond_5

    .line 80
    .line 81
    goto :goto_3

    .line 82
    :cond_5
    move-object p1, p0

    .line 83
    :goto_3
    const-string p0, "user_id"

    .line 84
    .line 85
    const-string v0, "uid"

    .line 86
    .line 87
    const-string v1, "userid"

    .line 88
    .line 89
    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-static {p1, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    const-wide/16 v0, 0x0

    .line 98
    .line 99
    if-eqz p0, :cond_6

    .line 100
    .line 101
    invoke-static {p0}, Lfs6;->A0(Ljava/lang/String;)Ljava/lang/Long;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    if-eqz p0, :cond_6

    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 108
    .line 109
    .line 110
    move-result-wide v2

    .line 111
    goto :goto_4

    .line 112
    :cond_6
    move-wide v2, v0

    .line 113
    :goto_4
    const-string p0, "username"

    .line 114
    .line 115
    const-string v4, "name"

    .line 116
    .line 117
    const-string v5, "nickname"

    .line 118
    .line 119
    const-string v6, "nick_name"

    .line 120
    .line 121
    filled-new-array {v5, v6, p0, v4}, [Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-static {p1, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    if-nez p0, :cond_7

    .line 130
    .line 131
    const-string p0, ""

    .line 132
    .line 133
    :cond_7
    invoke-static {p0}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    const-string v4, "user_pic"

    .line 138
    .line 139
    const-string v5, "imgurl"

    .line 140
    .line 141
    const-string v6, "pic"

    .line 142
    .line 143
    const-string v8, "avatar"

    .line 144
    .line 145
    const-string v9, "head_img"

    .line 146
    .line 147
    filled-new-array {v6, v8, v9, v4, v5}, [Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v4

    .line 151
    invoke-static {p1, v4}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    cmp-long v0, v2, v0

    .line 156
    .line 157
    if-gtz v0, :cond_8

    .line 158
    .line 159
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 160
    .line 161
    .line 162
    move-result v0

    .line 163
    if-eqz v0, :cond_8

    .line 164
    .line 165
    :goto_5
    return-object v7

    .line 166
    :cond_8
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-eqz v0, :cond_9

    .line 171
    .line 172
    const-string p0, "\u9177\u72d7\u7528\u6237"

    .line 173
    .line 174
    :cond_9
    new-instance v0, Lmq0;

    .line 175
    .line 176
    invoke-direct {v0, v2, v3, p0, p1}, Lmq0;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    return-object v0
.end method

.method public final a0(IILn81;)Ljava/io/Serializable;
    .locals 7

    .line 1
    instance-of v0, p3, Lcb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lcb3;

    .line 7
    .line 8
    iget v1, v0, Lcb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lcb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lcb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p3}, Lcb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p3, v5, Lcb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lcb3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_2

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    new-instance p3, Lm45;

    .line 57
    .line 58
    const-string v1, "page"

    .line 59
    .line 60
    invoke-direct {p3, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    new-instance p2, Lm45;

    .line 68
    .line 69
    const-string v1, "pagesize"

    .line 70
    .line 71
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    filled-new-array {p3, p2}, [Lm45;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    iput v2, v5, Lcb3;->n:I

    .line 83
    .line 84
    const-string v2, "/top/playlist"

    .line 85
    .line 86
    const/4 v4, 0x0

    .line 87
    const/16 v6, 0xc

    .line 88
    .line 89
    move-object v1, p0

    .line 90
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    if-ne p3, v0, :cond_3

    .line 95
    .line 96
    return-object v0

    .line 97
    :cond_3
    :goto_2
    check-cast p3, Lorg/json/JSONObject;

    .line 98
    .line 99
    if-nez p3, :cond_4

    .line 100
    .line 101
    sget-object p0, Lby1;->i:Lby1;

    .line 102
    .line 103
    return-object p0

    .line 104
    :cond_4
    const-string p0, "list"

    .line 105
    .line 106
    const-string p1, "info"

    .line 107
    .line 108
    const-string p2, "special_list"

    .line 109
    .line 110
    const-string v0, "plist"

    .line 111
    .line 112
    filled-new-array {p2, v0, p0, p1}, [Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-static {p3, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-static {p0}, Lvb3;->u0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Ljava/io/Serializable;

    .line 125
    .line 126
    return-object p0
.end method

.method public final b(Ljava/lang/String;Lnk6;Ln81;)Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p3

    .line 4
    .line 5
    instance-of v2, v0, Lu93;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v0

    .line 10
    check-cast v2, Lu93;

    .line 11
    .line 12
    iget v3, v2, Lu93;->u:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lu93;->u:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lu93;

    .line 25
    .line 26
    invoke-direct {v2, v1, v0}, Lu93;-><init>(Lvb3;Ln81;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v0, v2, Lu93;->s:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v7, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v3, v2, Lu93;->u:I

    .line 34
    .line 35
    const-string v8, ""

    .line 36
    .line 37
    const/4 v9, 0x1

    .line 38
    const/4 v10, 0x2

    .line 39
    const/4 v11, 0x0

    .line 40
    if-eqz v3, :cond_3

    .line 41
    .line 42
    if-eq v3, v9, :cond_2

    .line 43
    .line 44
    if-ne v3, v10, :cond_1

    .line 45
    .line 46
    iget v3, v2, Lu93;->p:I

    .line 47
    .line 48
    iget v4, v2, Lu93;->o:I

    .line 49
    .line 50
    iget-object v5, v2, Lu93;->n:Lsv5;

    .line 51
    .line 52
    iget-object v6, v2, Lu93;->m:Ljava/lang/String;

    .line 53
    .line 54
    iget-object v12, v2, Lu93;->l:Ljava/lang/String;

    .line 55
    .line 56
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    move v0, v3

    .line 60
    move-object/from16 v18, v8

    .line 61
    .line 62
    move/from16 p3, v9

    .line 63
    .line 64
    move v3, v10

    .line 65
    move-object v14, v12

    .line 66
    move-object v12, v5

    .line 67
    move v5, v11

    .line 68
    goto/16 :goto_8

    .line 69
    .line 70
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 71
    .line 72
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    const/4 v0, 0x0

    .line 76
    return-object v0

    .line 77
    :cond_2
    iget v3, v2, Lu93;->r:I

    .line 78
    .line 79
    iget v4, v2, Lu93;->q:I

    .line 80
    .line 81
    iget v5, v2, Lu93;->p:I

    .line 82
    .line 83
    iget v6, v2, Lu93;->o:I

    .line 84
    .line 85
    iget-object v12, v2, Lu93;->n:Lsv5;

    .line 86
    .line 87
    iget-object v13, v2, Lu93;->m:Ljava/lang/String;

    .line 88
    .line 89
    iget-object v14, v2, Lu93;->l:Ljava/lang/String;

    .line 90
    .line 91
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    move/from16 p3, v4

    .line 95
    .line 96
    move v4, v3

    .line 97
    move v3, v5

    .line 98
    move/from16 v5, p3

    .line 99
    .line 100
    move/from16 p3, v9

    .line 101
    .line 102
    goto/16 :goto_2

    .line 103
    .line 104
    :cond_3
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    iput-object v8, v1, Lvb3;->i:Ljava/lang/String;

    .line 108
    .line 109
    invoke-static/range {p1 .. p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    if-eqz v0, :cond_4

    .line 114
    .line 115
    const-string v0, "\u6b4c\u5355 id \u4e3a\u7a7a"

    .line 116
    .line 117
    iput-object v0, v1, Lvb3;->i:Ljava/lang/String;

    .line 118
    .line 119
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 120
    .line 121
    return-object v0

    .line 122
    :cond_4
    invoke-static/range {p2 .. p2}, Lyl2;->T(Lnk6;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 127
    .line 128
    .line 129
    move-result v0

    .line 130
    if-eqz v0, :cond_5

    .line 131
    .line 132
    const-string v0, "\u6b4c\u66f2 hash \u4e3a\u7a7a"

    .line 133
    .line 134
    iput-object v0, v1, Lvb3;->i:Ljava/lang/String;

    .line 135
    .line 136
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 137
    .line 138
    return-object v0

    .line 139
    :cond_5
    invoke-static/range {p2 .. p2}, Lxx0;->S(Ljava/lang/Object;)Ljava/util/List;

    .line 140
    .line 141
    .line 142
    move-result-object v12

    .line 143
    new-instance v0, Lm33;

    .line 144
    .line 145
    const/4 v3, 0x7

    .line 146
    invoke-direct {v0, v3}, Lm33;-><init>(I)V

    .line 147
    .line 148
    .line 149
    const/16 v17, 0x1e

    .line 150
    .line 151
    const-string v13, ","

    .line 152
    .line 153
    const/4 v14, 0x0

    .line 154
    const/4 v15, 0x0

    .line 155
    move-object/from16 v16, v0

    .line 156
    .line 157
    invoke-static/range {v12 .. v17}, Lwx0;->e1(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;Lnc2;I)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    new-instance v3, Lsv5;

    .line 162
    .line 163
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 164
    .line 165
    .line 166
    iput-object v8, v3, Lsv5;->i:Ljava/lang/Object;

    .line 167
    .line 168
    move-object/from16 v12, p1

    .line 169
    .line 170
    move-object v13, v0

    .line 171
    move-object v14, v2

    .line 172
    move-object v15, v3

    .line 173
    move v2, v10

    .line 174
    move v0, v11

    .line 175
    :goto_1
    if-ge v0, v2, :cond_13

    .line 176
    .line 177
    new-instance v3, Lm45;

    .line 178
    .line 179
    const-string v4, "listid"

    .line 180
    .line 181
    invoke-direct {v3, v4, v12}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    new-instance v4, Lm45;

    .line 185
    .line 186
    const-string v5, "data"

    .line 187
    .line 188
    invoke-direct {v4, v5, v13}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    filled-new-array {v3, v4}, [Lm45;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    invoke-static {v3}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 196
    .line 197
    .line 198
    move-result-object v3

    .line 199
    iput-object v12, v14, Lu93;->l:Ljava/lang/String;

    .line 200
    .line 201
    iput-object v13, v14, Lu93;->m:Ljava/lang/String;

    .line 202
    .line 203
    iput-object v15, v14, Lu93;->n:Lsv5;

    .line 204
    .line 205
    iput v2, v14, Lu93;->o:I

    .line 206
    .line 207
    iput v0, v14, Lu93;->p:I

    .line 208
    .line 209
    iput v0, v14, Lu93;->q:I

    .line 210
    .line 211
    iput v11, v14, Lu93;->r:I

    .line 212
    .line 213
    iput v9, v14, Lu93;->u:I

    .line 214
    .line 215
    sget-object v4, Lzo1;->a:Lvj1;

    .line 216
    .line 217
    sget-object v4, Lvi1;->k:Lvi1;

    .line 218
    .line 219
    move v5, v0

    .line 220
    new-instance v0, Lla3;

    .line 221
    .line 222
    const/4 v6, 0x0

    .line 223
    move/from16 v16, v2

    .line 224
    .line 225
    const-string v2, "/playlist/tracks/add"

    .line 226
    .line 227
    move-object/from16 v17, v4

    .line 228
    .line 229
    const/4 v4, 0x1

    .line 230
    move/from16 v18, v5

    .line 231
    .line 232
    const/4 v5, 0x1

    .line 233
    move/from16 p3, v9

    .line 234
    .line 235
    move-object/from16 v9, v17

    .line 236
    .line 237
    invoke-direct/range {v0 .. v6}, Lla3;-><init>(Lvb3;Ljava/lang/String;Ljava/util/Map;ZZLm81;)V

    .line 238
    .line 239
    .line 240
    invoke-static {v9, v0, v14}, Lle0;->u0(Lo91;Lbd2;Lm81;)Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v0

    .line 244
    if-ne v0, v7, :cond_6

    .line 245
    .line 246
    goto/16 :goto_7

    .line 247
    .line 248
    :cond_6
    move v4, v11

    .line 249
    move-object v2, v14

    .line 250
    move/from16 v6, v16

    .line 251
    .line 252
    move/from16 v3, v18

    .line 253
    .line 254
    move v5, v3

    .line 255
    move-object v14, v12

    .line 256
    move-object v12, v15

    .line 257
    :goto_2
    check-cast v0, Lm45;

    .line 258
    .line 259
    iget-object v9, v0, Lm45;->i:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v9, Ljava/lang/Number;

    .line 262
    .line 263
    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    .line 264
    .line 265
    .line 266
    move-result v9

    .line 267
    iget-object v0, v0, Lm45;->j:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v0, Lorg/json/JSONObject;

    .line 270
    .line 271
    const/16 v15, 0xc8

    .line 272
    .line 273
    const/16 v10, 0x12c

    .line 274
    .line 275
    if-gt v15, v9, :cond_7

    .line 276
    .line 277
    if-ge v9, v10, :cond_7

    .line 278
    .line 279
    move/from16 v15, p3

    .line 280
    .line 281
    goto :goto_3

    .line 282
    :cond_7
    move v15, v11

    .line 283
    :goto_3
    const-string v10, "HTTP "

    .line 284
    .line 285
    const-string v11, "playlist/tracks/add listid="

    .line 286
    .line 287
    move-object/from16 v18, v8

    .line 288
    .line 289
    const-string v8, "AuraKugou"

    .line 290
    .line 291
    if-eqz v0, :cond_e

    .line 292
    .line 293
    if-eqz v15, :cond_8

    .line 294
    .line 295
    invoke-static {v0}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 296
    .line 297
    .line 298
    move-result v15

    .line 299
    if-eqz v15, :cond_8

    .line 300
    .line 301
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 302
    .line 303
    return-object v0

    .line 304
    :cond_8
    const-string v15, "info"

    .line 305
    .line 306
    move-object/from16 v19, v7

    .line 307
    .line 308
    const-string v7, "error"

    .line 309
    .line 310
    move/from16 p2, v4

    .line 311
    .line 312
    const-string v4, "error_msg"

    .line 313
    .line 314
    move/from16 v20, v5

    .line 315
    .line 316
    const-string v5, "msg"

    .line 317
    .line 318
    move/from16 v21, v3

    .line 319
    .line 320
    const-string v3, "message"

    .line 321
    .line 322
    filled-new-array {v4, v5, v3, v15, v7}, [Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v3

    .line 326
    invoke-static {v0, v3}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v3

    .line 330
    if-nez v3, :cond_9

    .line 331
    .line 332
    move-object/from16 v3, v18

    .line 333
    .line 334
    :cond_9
    const-string v4, "errcode"

    .line 335
    .line 336
    const/4 v5, 0x0

    .line 337
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 338
    .line 339
    .line 340
    move-result v4

    .line 341
    const-string v7, "error_code"

    .line 342
    .line 343
    invoke-virtual {v0, v7, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 344
    .line 345
    .line 346
    move-result v4

    .line 347
    const-string v7, "\u5df2\u5728"

    .line 348
    .line 349
    invoke-static {v3, v7, v5}, Lyr6;->B0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 350
    .line 351
    .line 352
    move-result v7

    .line 353
    if-nez v7, :cond_d

    .line 354
    .line 355
    const-string v7, "\u5df2\u5b58\u5728"

    .line 356
    .line 357
    invoke-static {v3, v7, v5}, Lyr6;->B0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 358
    .line 359
    .line 360
    move-result v7

    .line 361
    if-nez v7, :cond_d

    .line 362
    .line 363
    const-string v7, "\u5df2\u7ecf"

    .line 364
    .line 365
    invoke-static {v3, v7, v5}, Lyr6;->B0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 366
    .line 367
    .line 368
    move-result v7

    .line 369
    if-eqz v7, :cond_a

    .line 370
    .line 371
    goto/16 :goto_5

    .line 372
    .line 373
    :cond_a
    const-string v7, "status"

    .line 374
    .line 375
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object v7

    .line 379
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v0

    .line 383
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 384
    .line 385
    .line 386
    const/16 v15, 0x12c

    .line 387
    .line 388
    invoke-static {v15, v0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    new-instance v15, Ljava/lang/StringBuilder;

    .line 393
    .line 394
    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    .line 399
    .line 400
    const-string v11, " \u5931\u8d25 HTTP="

    .line 401
    .line 402
    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 403
    .line 404
    .line 405
    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 406
    .line 407
    .line 408
    const-string v11, " status="

    .line 409
    .line 410
    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    .line 412
    .line 413
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 414
    .line 415
    .line 416
    const-string v7, " code="

    .line 417
    .line 418
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    .line 420
    .line 421
    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    const-string v7, " msg="

    .line 425
    .line 426
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    .line 428
    .line 429
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    .line 431
    .line 432
    const-string v7, " body="

    .line 433
    .line 434
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    .line 436
    .line 437
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    .line 439
    .line 440
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 441
    .line 442
    .line 443
    move-result-object v0

    .line 444
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    .line 446
    .line 447
    if-eqz v4, :cond_b

    .line 448
    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    .line 450
    .line 451
    const-string v7, "["

    .line 452
    .line 453
    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 457
    .line 458
    .line 459
    const-string v7, "] "

    .line 460
    .line 461
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    .line 466
    .line 467
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 468
    .line 469
    .line 470
    move-result-object v0

    .line 471
    invoke-static {v0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 472
    .line 473
    .line 474
    move-result-object v0

    .line 475
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 476
    .line 477
    .line 478
    move-result-object v3

    .line 479
    goto :goto_4

    .line 480
    :cond_b
    invoke-static {v3}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 481
    .line 482
    .line 483
    move-result v0

    .line 484
    if-nez v0, :cond_c

    .line 485
    .line 486
    goto :goto_4

    .line 487
    :cond_c
    invoke-static {v9, v10}, Ltj4;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v3

    .line 491
    :goto_4
    iput-object v3, v12, Lsv5;->i:Ljava/lang/Object;

    .line 492
    .line 493
    if-eqz v4, :cond_10

    .line 494
    .line 495
    new-instance v0, Ljava/lang/Integer;

    .line 496
    .line 497
    const/4 v3, 0x3

    .line 498
    invoke-direct {v0, v3}, Ljava/lang/Integer;-><init>(I)V

    .line 499
    .line 500
    .line 501
    new-instance v3, Ljava/lang/Integer;

    .line 502
    .line 503
    const/16 v7, 0x1f4

    .line 504
    .line 505
    invoke-direct {v3, v7}, Ljava/lang/Integer;-><init>(I)V

    .line 506
    .line 507
    .line 508
    new-instance v7, Ljava/lang/Integer;

    .line 509
    .line 510
    const/16 v8, 0x1f7

    .line 511
    .line 512
    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    .line 513
    .line 514
    .line 515
    filled-new-array {v0, v3, v7}, [Ljava/lang/Integer;

    .line 516
    .line 517
    .line 518
    move-result-object v0

    .line 519
    invoke-static {v0}, Lml;->R0([Ljava/lang/Object;)Ljava/util/Set;

    .line 520
    .line 521
    .line 522
    move-result-object v0

    .line 523
    new-instance v3, Ljava/lang/Integer;

    .line 524
    .line 525
    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    .line 526
    .line 527
    .line 528
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 529
    .line 530
    .line 531
    move-result v0

    .line 532
    if-nez v0, :cond_10

    .line 533
    .line 534
    iget-object v0, v12, Lsv5;->i:Ljava/lang/Object;

    .line 535
    .line 536
    check-cast v0, Ljava/lang/String;

    .line 537
    .line 538
    iput-object v0, v1, Lvb3;->i:Ljava/lang/String;

    .line 539
    .line 540
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 541
    .line 542
    return-object v0

    .line 543
    :cond_d
    :goto_5
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 544
    .line 545
    return-object v0

    .line 546
    :cond_e
    move/from16 v21, v3

    .line 547
    .line 548
    move/from16 p2, v4

    .line 549
    .line 550
    move/from16 v20, v5

    .line 551
    .line 552
    move-object/from16 v19, v7

    .line 553
    .line 554
    const/4 v5, 0x0

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    .line 556
    .line 557
    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 558
    .line 559
    .line 560
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 561
    .line 562
    .line 563
    const-string v3, " \u672a\u62ff\u5230\u54cd\u5e94 HTTP="

    .line 564
    .line 565
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 566
    .line 567
    .line 568
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 569
    .line 570
    .line 571
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 572
    .line 573
    .line 574
    move-result-object v0

    .line 575
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    .line 577
    .line 578
    if-nez v9, :cond_f

    .line 579
    .line 580
    const-string v0, "\u672c\u5730\u670d\u52a1\u65e0\u54cd\u5e94"

    .line 581
    .line 582
    goto :goto_6

    .line 583
    :cond_f
    invoke-static {v9, v10}, Ltj4;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    :goto_6
    iput-object v0, v12, Lsv5;->i:Ljava/lang/Object;

    .line 588
    .line 589
    :cond_10
    if-nez v20, :cond_12

    .line 590
    .line 591
    iput-object v14, v2, Lu93;->l:Ljava/lang/String;

    .line 592
    .line 593
    iput-object v13, v2, Lu93;->m:Ljava/lang/String;

    .line 594
    .line 595
    iput-object v12, v2, Lu93;->n:Lsv5;

    .line 596
    .line 597
    iput v6, v2, Lu93;->o:I

    .line 598
    .line 599
    move/from16 v0, v21

    .line 600
    .line 601
    iput v0, v2, Lu93;->p:I

    .line 602
    .line 603
    move/from16 v4, v20

    .line 604
    .line 605
    iput v4, v2, Lu93;->q:I

    .line 606
    .line 607
    move/from16 v3, p2

    .line 608
    .line 609
    iput v3, v2, Lu93;->r:I

    .line 610
    .line 611
    const/4 v3, 0x2

    .line 612
    iput v3, v2, Lu93;->u:I

    .line 613
    .line 614
    const-wide/16 v7, 0x15e

    .line 615
    .line 616
    invoke-static {v7, v8, v2}, Le61;->F(JLm81;)Ljava/lang/Object;

    .line 617
    .line 618
    .line 619
    move-result-object v4

    .line 620
    move-object/from16 v7, v19

    .line 621
    .line 622
    if-ne v4, v7, :cond_11

    .line 623
    .line 624
    :goto_7
    return-object v7

    .line 625
    :cond_11
    move v4, v6

    .line 626
    move-object v6, v13

    .line 627
    :goto_8
    move-object v13, v6

    .line 628
    move-object v15, v12

    .line 629
    move-object v12, v14

    .line 630
    move-object v14, v2

    .line 631
    move v2, v4

    .line 632
    goto :goto_9

    .line 633
    :cond_12
    move-object/from16 v7, v19

    .line 634
    .line 635
    move/from16 v0, v21

    .line 636
    .line 637
    const/4 v3, 0x2

    .line 638
    move-object v15, v12

    .line 639
    move-object v12, v14

    .line 640
    move-object v14, v2

    .line 641
    move v2, v6

    .line 642
    :goto_9
    add-int/lit8 v0, v0, 0x1

    .line 643
    .line 644
    move/from16 v9, p3

    .line 645
    .line 646
    move v10, v3

    .line 647
    move v11, v5

    .line 648
    move-object/from16 v8, v18

    .line 649
    .line 650
    goto/16 :goto_1

    .line 651
    .line 652
    :cond_13
    iget-object v0, v15, Lsv5;->i:Ljava/lang/Object;

    .line 653
    .line 654
    check-cast v0, Ljava/lang/String;

    .line 655
    .line 656
    iput-object v0, v1, Lvb3;->i:Ljava/lang/String;

    .line 657
    .line 658
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 659
    .line 660
    return-object v0
.end method

.method public final b0(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p3, Ldb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Ldb3;

    .line 7
    .line 8
    iget v1, v0, Ldb3;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ldb3;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Ldb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p3}, Ldb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p3, v5, Ldb3;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Ldb3;->p:I

    .line 32
    .line 33
    const/4 v2, 0x2

    .line 34
    const/4 v3, 0x1

    .line 35
    const/4 v4, 0x0

    .line 36
    if-eqz v1, :cond_3

    .line 37
    .line 38
    if-eq v1, v3, :cond_2

    .line 39
    .line 40
    if-ne v1, v2, :cond_1

    .line 41
    .line 42
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto/16 :goto_6

    .line 46
    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v4

    .line 53
    :cond_2
    iget-object p2, v5, Ldb3;->m:Ljava/lang/String;

    .line 54
    .line 55
    iget-object p1, v5, Ldb3;->l:Ljava/lang/String;

    .line 56
    .line 57
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    goto :goto_3

    .line 61
    :cond_3
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 65
    .line 66
    .line 67
    move-result p3

    .line 68
    if-nez p3, :cond_c

    .line 69
    .line 70
    invoke-static {p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 71
    .line 72
    .line 73
    move-result p3

    .line 74
    if-eqz p3, :cond_4

    .line 75
    .line 76
    goto :goto_7

    .line 77
    :cond_4
    new-instance p3, Ljava/lang/Long;

    .line 78
    .line 79
    const-wide/16 v6, 0x0

    .line 80
    .line 81
    invoke-direct {p3, v6, v7}, Ljava/lang/Long;-><init>(J)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    .line 85
    .line 86
    .line 87
    move-result-wide v8

    .line 88
    cmp-long v1, v8, v6

    .line 89
    .line 90
    if-lez v1, :cond_5

    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_5
    move-object p3, v4

    .line 94
    :goto_2
    if-nez p3, :cond_7

    .line 95
    .line 96
    iput-object p1, v5, Ldb3;->l:Ljava/lang/String;

    .line 97
    .line 98
    iput-object p2, v5, Ldb3;->m:Ljava/lang/String;

    .line 99
    .line 100
    iput v3, v5, Ldb3;->p:I

    .line 101
    .line 102
    invoke-virtual {p0, p1, p2, v5}, Lvb3;->e0(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object p3

    .line 106
    if-ne p3, v0, :cond_6

    .line 107
    .line 108
    goto :goto_5

    .line 109
    :cond_6
    :goto_3
    check-cast p3, Ljava/lang/Long;

    .line 110
    .line 111
    :cond_7
    if-eqz p3, :cond_9

    .line 112
    .line 113
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v6

    .line 117
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p3

    .line 121
    if-nez p3, :cond_8

    .line 122
    .line 123
    goto :goto_4

    .line 124
    :cond_8
    move-object p2, p3

    .line 125
    :cond_9
    :goto_4
    new-instance p3, Lm45;

    .line 126
    .line 127
    const-string v1, "listid"

    .line 128
    .line 129
    invoke-direct {p3, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 130
    .line 131
    .line 132
    new-instance p1, Lm45;

    .line 133
    .line 134
    const-string v1, "fileids"

    .line 135
    .line 136
    invoke-direct {p1, v1, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 137
    .line 138
    .line 139
    filled-new-array {p3, p1}, [Lm45;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    iput-object v4, v5, Ldb3;->l:Ljava/lang/String;

    .line 148
    .line 149
    iput-object v4, v5, Ldb3;->m:Ljava/lang/String;

    .line 150
    .line 151
    iput v2, v5, Ldb3;->p:I

    .line 152
    .line 153
    const-string v2, "/playlist/tracks/del"

    .line 154
    .line 155
    const/4 v4, 0x1

    .line 156
    const/16 v6, 0x8

    .line 157
    .line 158
    move-object v1, p0

    .line 159
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object p3

    .line 163
    if-ne p3, v0, :cond_a

    .line 164
    .line 165
    :goto_5
    return-object v0

    .line 166
    :cond_a
    :goto_6
    check-cast p3, Lorg/json/JSONObject;

    .line 167
    .line 168
    if-nez p3, :cond_b

    .line 169
    .line 170
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 171
    .line 172
    return-object p0

    .line 173
    :cond_b
    invoke-static {p3}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 174
    .line 175
    .line 176
    move-result p0

    .line 177
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    return-object p0

    .line 182
    :cond_c
    :goto_7
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 183
    .line 184
    return-object p0
.end method

.method public final c(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Lv93;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lv93;

    .line 7
    .line 8
    iget v1, v0, Lv93;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lv93;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lv93;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lv93;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lv93;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lv93;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    const/4 v7, 0x0

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result p2

    .line 56
    if-eqz p2, :cond_3

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :cond_3
    new-instance p2, Lm45;

    .line 60
    .line 61
    const-string v1, "album_id"

    .line 62
    .line 63
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    new-instance v1, Lm45;

    .line 67
    .line 68
    const-string v3, "id"

    .line 69
    .line 70
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    filled-new-array {p2, v1}, [Lm45;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    iput v2, v5, Lv93;->n:I

    .line 82
    .line 83
    const-string v2, "/album/detail"

    .line 84
    .line 85
    const/4 v4, 0x0

    .line 86
    const/16 v6, 0xc

    .line 87
    .line 88
    move-object v1, p0

    .line 89
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    if-ne p2, v0, :cond_4

    .line 94
    .line 95
    return-object v0

    .line 96
    :cond_4
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 97
    .line 98
    if-nez p2, :cond_5

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_5
    const-string p0, "list"

    .line 102
    .line 103
    const-string p1, "albums"

    .line 104
    .line 105
    const-string v0, "info"

    .line 106
    .line 107
    filled-new-array {v0, p0, p1}, [Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-static {p2, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    if-nez p0, :cond_6

    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_6
    const/4 p1, 0x0

    .line 119
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 120
    .line 121
    .line 122
    move-result p2

    .line 123
    invoke-static {p1, p2}, Lul2;->X0(II)La43;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    :cond_7
    move-object p2, p1

    .line 132
    check-cast p2, Lz33;

    .line 133
    .line 134
    iget-boolean v0, p2, Lz33;->k:Z

    .line 135
    .line 136
    if-eqz v0, :cond_9

    .line 137
    .line 138
    invoke-virtual {p2}, Lz33;->nextInt()I

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 143
    .line 144
    .line 145
    move-result-object p2

    .line 146
    if-eqz p2, :cond_8

    .line 147
    .line 148
    invoke-static {p2}, Lvb3;->N(Lorg/json/JSONObject;)Ls93;

    .line 149
    .line 150
    .line 151
    move-result-object p2

    .line 152
    goto :goto_3

    .line 153
    :cond_8
    move-object p2, v7

    .line 154
    :goto_3
    if-eqz p2, :cond_7

    .line 155
    .line 156
    return-object p2

    .line 157
    :cond_9
    :goto_4
    return-object v7
.end method

.method public final c0(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p3, Leb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Leb3;

    .line 7
    .line 8
    iget v1, v0, Leb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Leb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Leb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p3}, Leb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p3, v5, Leb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Leb3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_2

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result p3

    .line 56
    if-nez p3, :cond_6

    .line 57
    .line 58
    invoke-static {p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 59
    .line 60
    .line 61
    move-result p3

    .line 62
    if-eqz p3, :cond_3

    .line 63
    .line 64
    goto :goto_3

    .line 65
    :cond_3
    new-instance p3, Lm45;

    .line 66
    .line 67
    const-string v1, "listid"

    .line 68
    .line 69
    invoke-direct {p3, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    invoke-static {p2}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    new-instance p2, Lm45;

    .line 81
    .line 82
    const-string v1, "name"

    .line 83
    .line 84
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    new-instance p1, Lm45;

    .line 88
    .line 89
    const-string v1, "type"

    .line 90
    .line 91
    const-string v3, "0"

    .line 92
    .line 93
    invoke-direct {p1, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    iget-wide v3, p0, Lvb3;->g:J

    .line 97
    .line 98
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    new-instance v3, Lm45;

    .line 103
    .line 104
    const-string v4, "total_ver"

    .line 105
    .line 106
    invoke-direct {v3, v4, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    filled-new-array {p3, p2, p1, v3}, [Lm45;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    iput v2, v5, Leb3;->n:I

    .line 118
    .line 119
    const-string v2, "/playlist/update"

    .line 120
    .line 121
    const/4 v4, 0x1

    .line 122
    const/16 v6, 0x8

    .line 123
    .line 124
    move-object v1, p0

    .line 125
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    if-ne p3, v0, :cond_4

    .line 130
    .line 131
    return-object v0

    .line 132
    :cond_4
    :goto_2
    check-cast p3, Lorg/json/JSONObject;

    .line 133
    .line 134
    if-nez p3, :cond_5

    .line 135
    .line 136
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 137
    .line 138
    return-object p0

    .line 139
    :cond_5
    invoke-static {p3}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 140
    .line 141
    .line 142
    move-result p0

    .line 143
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    return-object p0

    .line 148
    :cond_6
    :goto_3
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 149
    .line 150
    return-object p0
.end method

.method public final d(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    instance-of v5, v4, Lw93;

    .line 12
    .line 13
    if-eqz v5, :cond_0

    .line 14
    .line 15
    move-object v5, v4

    .line 16
    check-cast v5, Lw93;

    .line 17
    .line 18
    iget v6, v5, Lw93;->s:I

    .line 19
    .line 20
    const/high16 v7, -0x80000000

    .line 21
    .line 22
    and-int v8, v6, v7

    .line 23
    .line 24
    if-eqz v8, :cond_0

    .line 25
    .line 26
    sub-int/2addr v6, v7

    .line 27
    iput v6, v5, Lw93;->s:I

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    new-instance v5, Lw93;

    .line 31
    .line 32
    invoke-direct {v5, v0, v4}, Lw93;-><init>(Lvb3;Ln81;)V

    .line 33
    .line 34
    .line 35
    :goto_0
    iget-object v4, v5, Lw93;->q:Ljava/lang/Object;

    .line 36
    .line 37
    sget-object v6, Ly91;->i:Ly91;

    .line 38
    .line 39
    iget v7, v5, Lw93;->s:I

    .line 40
    .line 41
    const/4 v8, 0x2

    .line 42
    const/4 v9, 0x1

    .line 43
    const/4 v10, 0x0

    .line 44
    if-eqz v7, :cond_3

    .line 45
    .line 46
    if-eq v7, v9, :cond_2

    .line 47
    .line 48
    if-ne v7, v8, :cond_1

    .line 49
    .line 50
    iget-object v0, v5, Lw93;->m:Lvw0;

    .line 51
    .line 52
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    goto :goto_3

    .line 56
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 57
    .line 58
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    return-object v10

    .line 62
    :cond_2
    iget v1, v5, Lw93;->p:I

    .line 63
    .line 64
    iget v2, v5, Lw93;->o:I

    .line 65
    .line 66
    iget v3, v5, Lw93;->n:I

    .line 67
    .line 68
    iget-object v7, v5, Lw93;->l:Ljava/lang/String;

    .line 69
    .line 70
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    move-object/from16 v25, v4

    .line 74
    .line 75
    move v4, v1

    .line 76
    move-object v1, v7

    .line 77
    move-object/from16 v7, v25

    .line 78
    .line 79
    move/from16 v25, v3

    .line 80
    .line 81
    move v3, v2

    .line 82
    move/from16 v2, v25

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_3
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    div-int v4, v2, v3

    .line 89
    .line 90
    add-int/2addr v4, v9

    .line 91
    iput-object v1, v5, Lw93;->l:Ljava/lang/String;

    .line 92
    .line 93
    iput v2, v5, Lw93;->n:I

    .line 94
    .line 95
    iput v3, v5, Lw93;->o:I

    .line 96
    .line 97
    iput v4, v5, Lw93;->p:I

    .line 98
    .line 99
    iput v9, v5, Lw93;->s:I

    .line 100
    .line 101
    invoke-virtual {v0, v1, v4, v3, v5}, Lvb3;->f(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v7

    .line 105
    if-ne v7, v6, :cond_4

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_4
    :goto_1
    check-cast v7, Lvw0;

    .line 109
    .line 110
    if-nez v2, :cond_6

    .line 111
    .line 112
    iput-object v10, v5, Lw93;->l:Ljava/lang/String;

    .line 113
    .line 114
    iput-object v7, v5, Lw93;->m:Lvw0;

    .line 115
    .line 116
    iput v2, v5, Lw93;->n:I

    .line 117
    .line 118
    iput v3, v5, Lw93;->o:I

    .line 119
    .line 120
    iput v4, v5, Lw93;->p:I

    .line 121
    .line 122
    iput v8, v5, Lw93;->s:I

    .line 123
    .line 124
    invoke-virtual {v0, v1, v5}, Lvb3;->c(Ljava/lang/String;Ln81;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    if-ne v4, v6, :cond_5

    .line 129
    .line 130
    :goto_2
    return-object v6

    .line 131
    :cond_5
    move-object v0, v7

    .line 132
    :goto_3
    check-cast v4, Ls93;

    .line 133
    .line 134
    move-object v7, v0

    .line 135
    goto :goto_4

    .line 136
    :cond_6
    move-object v4, v10

    .line 137
    :goto_4
    if-eqz v4, :cond_8

    .line 138
    .line 139
    new-instance v11, Llm0;

    .line 140
    .line 141
    iget-object v0, v4, Ls93;->e:Ljava/lang/String;

    .line 142
    .line 143
    invoke-static {v0}, Lfs6;->A0(Ljava/lang/String;)Ljava/lang/Long;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    if-eqz v0, :cond_7

    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 150
    .line 151
    .line 152
    move-result-wide v0

    .line 153
    :goto_5
    move-wide v12, v0

    .line 154
    goto :goto_6

    .line 155
    :cond_7
    const-wide/16 v0, 0x0

    .line 156
    .line 157
    goto :goto_5

    .line 158
    :goto_6
    iget-object v14, v4, Ls93;->d:Ljava/lang/String;

    .line 159
    .line 160
    iget-wide v0, v4, Ls93;->f:J

    .line 161
    .line 162
    iget-object v2, v4, Ls93;->h:Ljava/lang/String;

    .line 163
    .line 164
    const/16 v23, 0x0

    .line 165
    .line 166
    const/16 v24, 0x3e8

    .line 167
    .line 168
    const/16 v17, 0x0

    .line 169
    .line 170
    const/16 v19, 0x0

    .line 171
    .line 172
    const/16 v20, 0x0

    .line 173
    .line 174
    const/16 v21, 0x0

    .line 175
    .line 176
    const/16 v22, 0x0

    .line 177
    .line 178
    move-wide v15, v0

    .line 179
    move-object/from16 v18, v2

    .line 180
    .line 181
    invoke-direct/range {v11 .. v24}, Llm0;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Lfn3;Ljava/lang/String;III)V

    .line 182
    .line 183
    .line 184
    goto :goto_7

    .line 185
    :cond_8
    move-object v11, v10

    .line 186
    :goto_7
    if-eqz v4, :cond_9

    .line 187
    .line 188
    iget-object v0, v4, Ls93;->b:Ljava/lang/String;

    .line 189
    .line 190
    goto :goto_8

    .line 191
    :cond_9
    move-object v0, v10

    .line 192
    :goto_8
    const-string v1, ""

    .line 193
    .line 194
    if-nez v0, :cond_a

    .line 195
    .line 196
    move-object v0, v1

    .line 197
    :cond_a
    if-eqz v4, :cond_b

    .line 198
    .line 199
    iget-object v10, v4, Ls93;->c:Ljava/lang/String;

    .line 200
    .line 201
    :cond_b
    if-nez v10, :cond_c

    .line 202
    .line 203
    goto :goto_9

    .line 204
    :cond_c
    move-object v1, v10

    .line 205
    :goto_9
    iget-object v2, v7, Lvw0;->a:Ljava/util/List;

    .line 206
    .line 207
    new-instance v3, Ljava/util/ArrayList;

    .line 208
    .line 209
    const/16 v4, 0xa

    .line 210
    .line 211
    invoke-static {v2, v4}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 216
    .line 217
    .line 218
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    if-eqz v4, :cond_d

    .line 227
    .line 228
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v4

    .line 232
    check-cast v4, Lkc3;

    .line 233
    .line 234
    invoke-virtual {v4}, Lkc3;->c()Lnk6;

    .line 235
    .line 236
    .line 237
    move-result-object v4

    .line 238
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    .line 240
    .line 241
    goto :goto_a

    .line 242
    :cond_d
    iget v2, v7, Lvw0;->b:I

    .line 243
    .line 244
    iget-boolean v4, v7, Lvw0;->c:Z

    .line 245
    .line 246
    iget-object v5, v7, Lvw0;->d:Ljava/lang/Integer;

    .line 247
    .line 248
    new-instance v6, Lvw0;

    .line 249
    .line 250
    invoke-direct {v6, v3, v2, v4, v5}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 251
    .line 252
    .line 253
    new-instance v2, Lsq0;

    .line 254
    .line 255
    invoke-direct {v2, v0, v1, v6, v11}, Lsq0;-><init>(Ljava/lang/String;Ljava/lang/String;Lvw0;Llm0;)V

    .line 256
    .line 257
    .line 258
    return-object v2
.end method

.method public final d0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/io/Serializable;
    .locals 15

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v2, p5

    .line 6
    .line 7
    instance-of v3, v2, Lfb3;

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    move-object v3, v2

    .line 12
    check-cast v3, Lfb3;

    .line 13
    .line 14
    iget v4, v3, Lfb3;->q:I

    .line 15
    .line 16
    const/high16 v5, -0x80000000

    .line 17
    .line 18
    and-int v6, v4, v5

    .line 19
    .line 20
    if-eqz v6, :cond_0

    .line 21
    .line 22
    sub-int/2addr v4, v5

    .line 23
    iput v4, v3, Lfb3;->q:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v3, Lfb3;

    .line 27
    .line 28
    invoke-direct {v3, p0, v2}, Lfb3;-><init>(Lvb3;Ln81;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v2, v3, Lfb3;->o:Ljava/lang/Object;

    .line 32
    .line 33
    sget-object v11, Ly91;->i:Ly91;

    .line 34
    .line 35
    iget v4, v3, Lfb3;->q:I

    .line 36
    .line 37
    const/4 v12, 0x1

    .line 38
    const/4 v13, 0x0

    .line 39
    if-eqz v4, :cond_2

    .line 40
    .line 41
    if-ne v4, v12, :cond_1

    .line 42
    .line 43
    iget-object v0, v3, Lfb3;->n:Ljava/lang/String;

    .line 44
    .line 45
    iget-object v1, v3, Lfb3;->m:Ljava/lang/String;

    .line 46
    .line 47
    iget-object v3, v3, Lfb3;->l:Ljava/lang/String;

    .line 48
    .line 49
    invoke-static {v2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    move-object v14, v2

    .line 53
    move-object v2, v0

    .line 54
    move-object v0, v3

    .line 55
    move-object v3, v14

    .line 56
    goto/16 :goto_3

    .line 57
    .line 58
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 59
    .line 60
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    return-object v13

    .line 64
    :cond_2
    invoke-static {v2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    new-instance v2, Lm45;

    .line 68
    .line 69
    const-string v4, "hash"

    .line 70
    .line 71
    invoke-direct {v2, v4, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    new-instance v4, Lm45;

    .line 75
    .line 76
    const-string v6, "album_audio_id"

    .line 77
    .line 78
    move-object/from16 v7, p2

    .line 79
    .line 80
    invoke-direct {v4, v6, v7}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    .line 87
    .line 88
    .line 89
    move-result v6

    .line 90
    sparse-switch v6, :sswitch_data_0

    .line 91
    .line 92
    .line 93
    goto/16 :goto_1

    .line 94
    .line 95
    :sswitch_0
    const-string v6, "standard"

    .line 96
    .line 97
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    goto :goto_1

    .line 101
    :sswitch_1
    const-string v6, "vivid"

    .line 102
    .line 103
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v6

    .line 107
    if-nez v6, :cond_4

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :sswitch_2
    const-string v6, "hires"

    .line 111
    .line 112
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v6

    .line 116
    if-nez v6, :cond_4

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :sswitch_3
    const-string v6, "dolby"

    .line 120
    .line 121
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v6

    .line 125
    if-nez v6, :cond_4

    .line 126
    .line 127
    goto :goto_1

    .line 128
    :sswitch_4
    const-string v6, "high"

    .line 129
    .line 130
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v6

    .line 134
    if-nez v6, :cond_3

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :sswitch_5
    const-string v6, "sky"

    .line 138
    .line 139
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v6

    .line 143
    if-nez v6, :cond_4

    .line 144
    .line 145
    goto :goto_1

    .line 146
    :sswitch_6
    const-string v6, "jymaster"

    .line 147
    .line 148
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result v6

    .line 152
    if-nez v6, :cond_4

    .line 153
    .line 154
    goto :goto_1

    .line 155
    :sswitch_7
    const-string v6, "higher"

    .line 156
    .line 157
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    move-result v6

    .line 161
    if-nez v6, :cond_3

    .line 162
    .line 163
    goto :goto_1

    .line 164
    :sswitch_8
    const-string v6, "exhigh"

    .line 165
    .line 166
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v6

    .line 170
    if-nez v6, :cond_3

    .line 171
    .line 172
    goto :goto_1

    .line 173
    :cond_3
    const-string v6, "320"

    .line 174
    .line 175
    goto :goto_2

    .line 176
    :sswitch_9
    const-string v6, "lossless"

    .line 177
    .line 178
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v6

    .line 182
    if-nez v6, :cond_4

    .line 183
    .line 184
    goto :goto_1

    .line 185
    :sswitch_a
    const-string v6, "spatial"

    .line 186
    .line 187
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v6

    .line 191
    if-nez v6, :cond_4

    .line 192
    .line 193
    :goto_1
    const-string v6, "128"

    .line 194
    .line 195
    goto :goto_2

    .line 196
    :cond_4
    const-string v6, "flac"

    .line 197
    .line 198
    :goto_2
    new-instance v7, Lm45;

    .line 199
    .line 200
    const-string v8, "quality"

    .line 201
    .line 202
    invoke-direct {v7, v8, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    new-instance v6, Lm45;

    .line 206
    .line 207
    const-string v8, "ppage_id"

    .line 208
    .line 209
    const-string v9, "356753938,823673182,967485191"

    .line 210
    .line 211
    invoke-direct {v6, v8, v9}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 212
    .line 213
    .line 214
    filled-new-array {v2, v4, v7, v6}, [Lm45;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    invoke-static {v2}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 219
    .line 220
    .line 221
    move-result-object v7

    .line 222
    iput-object v0, v3, Lfb3;->l:Ljava/lang/String;

    .line 223
    .line 224
    iput-object v1, v3, Lfb3;->m:Ljava/lang/String;

    .line 225
    .line 226
    move-object/from16 v6, p4

    .line 227
    .line 228
    iput-object v6, v3, Lfb3;->n:Ljava/lang/String;

    .line 229
    .line 230
    iput v12, v3, Lfb3;->q:I

    .line 231
    .line 232
    sget-object v2, Lzo1;->a:Lvj1;

    .line 233
    .line 234
    sget-object v2, Lvi1;->k:Lvi1;

    .line 235
    .line 236
    new-instance v4, Lla3;

    .line 237
    .line 238
    const/4 v10, 0x0

    .line 239
    const/4 v8, 0x0

    .line 240
    const/4 v9, 0x0

    .line 241
    move-object v5, p0

    .line 242
    invoke-direct/range {v4 .. v10}, Lla3;-><init>(Lvb3;Ljava/lang/String;Ljava/util/Map;ZZLm81;)V

    .line 243
    .line 244
    .line 245
    invoke-static {v2, v4, v3}, Lle0;->u0(Lo91;Lbd2;Lm81;)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    if-ne v2, v11, :cond_5

    .line 250
    .line 251
    return-object v11

    .line 252
    :cond_5
    move-object v3, v2

    .line 253
    move-object/from16 v2, p4

    .line 254
    .line 255
    :goto_3
    check-cast v3, Lm45;

    .line 256
    .line 257
    iget-object v4, v3, Lm45;->i:Ljava/lang/Object;

    .line 258
    .line 259
    check-cast v4, Ljava/lang/Number;

    .line 260
    .line 261
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 262
    .line 263
    .line 264
    move-result v4

    .line 265
    iget-object v3, v3, Lm45;->j:Ljava/lang/Object;

    .line 266
    .line 267
    check-cast v3, Lorg/json/JSONObject;

    .line 268
    .line 269
    if-nez v4, :cond_6

    .line 270
    .line 271
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 272
    .line 273
    new-instance v1, Lm45;

    .line 274
    .line 275
    invoke-direct {v1, v13, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 276
    .line 277
    .line 278
    return-object v1

    .line 279
    :cond_6
    if-nez v3, :cond_7

    .line 280
    .line 281
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 282
    .line 283
    new-instance v1, Lm45;

    .line 284
    .line 285
    invoke-direct {v1, v13, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 286
    .line 287
    .line 288
    return-object v1

    .line 289
    :cond_7
    const-string v4, "data"

    .line 290
    .line 291
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v4

    .line 295
    instance-of v5, v4, Lorg/json/JSONObject;

    .line 296
    .line 297
    if-eqz v5, :cond_8

    .line 298
    .line 299
    move-object v3, v4

    .line 300
    check-cast v3, Lorg/json/JSONObject;

    .line 301
    .line 302
    :cond_8
    const-string v4, "url"

    .line 303
    .line 304
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    move-result-object v4

    .line 308
    instance-of v5, v4, Ljava/lang/String;

    .line 309
    .line 310
    const-string v6, ""

    .line 311
    .line 312
    const/4 v7, 0x0

    .line 313
    if-eqz v5, :cond_9

    .line 314
    .line 315
    check-cast v4, Ljava/lang/String;

    .line 316
    .line 317
    goto :goto_4

    .line 318
    :cond_9
    instance-of v5, v4, Lorg/json/JSONArray;

    .line 319
    .line 320
    if-eqz v5, :cond_a

    .line 321
    .line 322
    check-cast v4, Lorg/json/JSONArray;

    .line 323
    .line 324
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object v4

    .line 328
    goto :goto_4

    .line 329
    :cond_a
    move-object v4, v6

    .line 330
    :goto_4
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 331
    .line 332
    .line 333
    move-result v5

    .line 334
    if-eqz v5, :cond_d

    .line 335
    .line 336
    const-string v4, "backup_url"

    .line 337
    .line 338
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v4

    .line 342
    instance-of v5, v4, Ljava/lang/String;

    .line 343
    .line 344
    if-eqz v5, :cond_b

    .line 345
    .line 346
    move-object v6, v4

    .line 347
    check-cast v6, Ljava/lang/String;

    .line 348
    .line 349
    goto :goto_5

    .line 350
    :cond_b
    instance-of v5, v4, Lorg/json/JSONArray;

    .line 351
    .line 352
    if-eqz v5, :cond_c

    .line 353
    .line 354
    check-cast v4, Lorg/json/JSONArray;

    .line 355
    .line 356
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v6

    .line 360
    :cond_c
    :goto_5
    move-object v4, v6

    .line 361
    :cond_d
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 362
    .line 363
    .line 364
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 365
    .line 366
    .line 367
    move-result v5

    .line 368
    const-string v6, "fail_process"

    .line 369
    .line 370
    const-string v8, "AuraKugou"

    .line 371
    .line 372
    if-eqz v5, :cond_e

    .line 373
    .line 374
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    move-result-object v1

    .line 378
    new-instance v3, Ljava/lang/StringBuilder;

    .line 379
    .line 380
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 381
    .line 382
    .line 383
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    .line 385
    .line 386
    const-string v2, " \u65e0\u53ef\u7528\u5730\u5740: hash="

    .line 387
    .line 388
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    const-string v0, ", fail="

    .line 395
    .line 396
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    .line 398
    .line 399
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 400
    .line 401
    .line 402
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v0

    .line 406
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    .line 408
    .line 409
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 410
    .line 411
    new-instance v1, Lm45;

    .line 412
    .line 413
    invoke-direct {v1, v13, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 414
    .line 415
    .line 416
    return-object v1

    .line 417
    :cond_e
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 418
    .line 419
    .line 420
    move-result-object v2

    .line 421
    if-eqz v2, :cond_11

    .line 422
    .line 423
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    .line 424
    .line 425
    .line 426
    move-result v5

    .line 427
    invoke-static {v7, v5}, Lul2;->X0(II)La43;

    .line 428
    .line 429
    .line 430
    move-result-object v5

    .line 431
    instance-of v6, v5, Ljava/util/Collection;

    .line 432
    .line 433
    if-eqz v6, :cond_f

    .line 434
    .line 435
    move-object v6, v5

    .line 436
    check-cast v6, Ljava/util/Collection;

    .line 437
    .line 438
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    .line 439
    .line 440
    .line 441
    move-result v6

    .line 442
    if-eqz v6, :cond_f

    .line 443
    .line 444
    goto :goto_6

    .line 445
    :cond_f
    invoke-virtual {v5}, Ly33;->iterator()Ljava/util/Iterator;

    .line 446
    .line 447
    .line 448
    move-result-object v5

    .line 449
    :cond_10
    move-object v6, v5

    .line 450
    check-cast v6, Lz33;

    .line 451
    .line 452
    iget-boolean v9, v6, Lz33;->k:Z

    .line 453
    .line 454
    if-eqz v9, :cond_11

    .line 455
    .line 456
    invoke-virtual {v6}, Lz33;->nextInt()I

    .line 457
    .line 458
    .line 459
    move-result v6

    .line 460
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 461
    .line 462
    .line 463
    move-result-object v6

    .line 464
    const-string v9, "buy"

    .line 465
    .line 466
    invoke-static {v6, v9}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 467
    .line 468
    .line 469
    move-result v6

    .line 470
    if-eqz v6, :cond_10

    .line 471
    .line 472
    goto :goto_7

    .line 473
    :cond_11
    :goto_6
    const-string v2, "file_size"

    .line 474
    .line 475
    const-wide/16 v5, 0x0

    .line 476
    .line 477
    invoke-virtual {v3, v2, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 478
    .line 479
    .line 480
    move-result-wide v5

    .line 481
    const-string v2, "fileSize"

    .line 482
    .line 483
    invoke-virtual {v3, v2, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 484
    .line 485
    .line 486
    move-result-wide v2

    .line 487
    const-wide/16 v5, 0x1

    .line 488
    .line 489
    cmp-long v5, v5, v2

    .line 490
    .line 491
    if-gtz v5, :cond_12

    .line 492
    .line 493
    const-wide/32 v5, 0x32000

    .line 494
    .line 495
    .line 496
    cmp-long v2, v2, v5

    .line 497
    .line 498
    if-gez v2, :cond_12

    .line 499
    .line 500
    goto :goto_7

    .line 501
    :cond_12
    move v12, v7

    .line 502
    :goto_7
    if-eqz v12, :cond_13

    .line 503
    .line 504
    new-instance v2, Ljava/lang/StringBuilder;

    .line 505
    .line 506
    const-string v3, "\u9177\u72d7\u8fd4\u56de\u8bd5\u542c\u7247\u6bb5: hash="

    .line 507
    .line 508
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 509
    .line 510
    .line 511
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    .line 513
    .line 514
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 515
    .line 516
    .line 517
    move-result-object v0

    .line 518
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    .line 520
    .line 521
    :cond_13
    new-instance v0, Llc3;

    .line 522
    .line 523
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 524
    .line 525
    .line 526
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 527
    .line 528
    .line 529
    iput-object v4, v0, Llc3;->a:Ljava/lang/String;

    .line 530
    .line 531
    iput-boolean v12, v0, Llc3;->b:Z

    .line 532
    .line 533
    iput-object v1, v0, Llc3;->c:Ljava/lang/String;

    .line 534
    .line 535
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 536
    .line 537
    .line 538
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 539
    .line 540
    new-instance v2, Lm45;

    .line 541
    .line 542
    invoke-direct {v2, v0, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 543
    .line 544
    .line 545
    return-object v2

    .line 546
    nop

    .line 547
    :sswitch_data_0
    .sparse-switch
        -0x77e762fc -> :sswitch_a
        -0x7268e0c4 -> :sswitch_9
        -0x4cdaa72b -> :sswitch_8
        -0x488ff631 -> :sswitch_7
        -0x3c643f8f -> :sswitch_6
        0x1bd21 -> :sswitch_5
        0x30dda2 -> :sswitch_4
        0x5b54558 -> :sswitch_3
        0x5eaffff -> :sswitch_2
        0x6b0587e -> :sswitch_1
        0x4e3d1ebd -> :sswitch_0
    .end sparse-switch
.end method

.method public final e0(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p3, Lgb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lgb3;

    .line 7
    .line 8
    iget v1, v0, Lgb3;->q:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lgb3;->q:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lgb3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lgb3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lgb3;->o:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Lgb3;->q:I

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, 0x1

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    if-ne v2, v4, :cond_1

    .line 36
    .line 37
    iget p1, v0, Lgb3;->n:I

    .line 38
    .line 39
    iget-object p2, v0, Lgb3;->m:Ljava/lang/String;

    .line 40
    .line 41
    iget-object v2, v0, Lgb3;->l:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    move-object v10, v0

    .line 47
    move-object v0, p2

    .line 48
    move-object p2, v2

    .line 49
    :goto_1
    move-object v2, v10

    .line 50
    goto :goto_3

    .line 51
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v3

    .line 57
    :cond_2
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    move-object p3, p2

    .line 61
    move-object p2, p1

    .line 62
    move p1, v4

    .line 63
    :goto_2
    const/16 v2, 0xb

    .line 64
    .line 65
    if-ge p1, v2, :cond_8

    .line 66
    .line 67
    iput-object p2, v0, Lgb3;->l:Ljava/lang/String;

    .line 68
    .line 69
    iput-object p3, v0, Lgb3;->m:Ljava/lang/String;

    .line 70
    .line 71
    iput p1, v0, Lgb3;->n:I

    .line 72
    .line 73
    iput v4, v0, Lgb3;->q:I

    .line 74
    .line 75
    const/16 v2, 0xc8

    .line 76
    .line 77
    invoke-virtual {p0, p2, p1, v2, v0}, Lvb3;->M(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    if-ne v2, v1, :cond_3

    .line 82
    .line 83
    return-object v1

    .line 84
    :cond_3
    move-object v10, v0

    .line 85
    move-object v0, p3

    .line 86
    move-object p3, v2

    .line 87
    goto :goto_1

    .line 88
    :goto_3
    check-cast p3, Lvw0;

    .line 89
    .line 90
    iget-object v5, p3, Lvw0;->a:Ljava/util/List;

    .line 91
    .line 92
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 93
    .line 94
    .line 95
    move-result v5

    .line 96
    if-nez v5, :cond_8

    .line 97
    .line 98
    iget-object v5, p3, Lvw0;->a:Ljava/util/List;

    .line 99
    .line 100
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 105
    .line 106
    .line 107
    move-result v6

    .line 108
    if-eqz v6, :cond_5

    .line 109
    .line 110
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v6

    .line 114
    move-object v7, v6

    .line 115
    check-cast v7, Lkc3;

    .line 116
    .line 117
    iget-object v7, v7, Lkc3;->a:Ljava/lang/String;

    .line 118
    .line 119
    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v7

    .line 123
    if-eqz v7, :cond_4

    .line 124
    .line 125
    goto :goto_4

    .line 126
    :cond_5
    move-object v6, v3

    .line 127
    :goto_4
    check-cast v6, Lkc3;

    .line 128
    .line 129
    if-eqz v6, :cond_7

    .line 130
    .line 131
    iget-wide v5, v6, Lkc3;->l:J

    .line 132
    .line 133
    new-instance v7, Ljava/lang/Long;

    .line 134
    .line 135
    invoke-direct {v7, v5, v6}, Ljava/lang/Long;-><init>(J)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    .line 139
    .line 140
    .line 141
    move-result-wide v5

    .line 142
    const-wide/16 v8, 0x0

    .line 143
    .line 144
    cmp-long v5, v5, v8

    .line 145
    .line 146
    if-lez v5, :cond_6

    .line 147
    .line 148
    goto :goto_5

    .line 149
    :cond_6
    move-object v7, v3

    .line 150
    :goto_5
    if-eqz v7, :cond_7

    .line 151
    .line 152
    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    .line 153
    .line 154
    .line 155
    move-result-wide p0

    .line 156
    new-instance p2, Ljava/lang/Long;

    .line 157
    .line 158
    invoke-direct {p2, p0, p1}, Ljava/lang/Long;-><init>(J)V

    .line 159
    .line 160
    .line 161
    return-object p2

    .line 162
    :cond_7
    iget-boolean p3, p3, Lvw0;->c:Z

    .line 163
    .line 164
    if-eqz p3, :cond_8

    .line 165
    .line 166
    add-int/2addr p1, v4

    .line 167
    move-object p3, v0

    .line 168
    move-object v0, v2

    .line 169
    goto :goto_2

    .line 170
    :cond_8
    return-object v3
.end method

.method public final f(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p4, Lx93;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lx93;

    .line 7
    .line 8
    iget v1, v0, Lx93;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lx93;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lx93;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lx93;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lx93;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lx93;->p:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    iget p3, v5, Lx93;->m:I

    .line 39
    .line 40
    iget p2, v5, Lx93;->l:I

    .line 41
    .line 42
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    move-object v1, p0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    return-object p0

    .line 54
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 58
    .line 59
    .line 60
    move-result p4

    .line 61
    if-eqz p4, :cond_3

    .line 62
    .line 63
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :cond_3
    new-instance p4, Lm45;

    .line 69
    .line 70
    const-string v1, "album_id"

    .line 71
    .line 72
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    new-instance v1, Lm45;

    .line 80
    .line 81
    const-string v3, "page"

    .line 82
    .line 83
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    new-instance v3, Lm45;

    .line 91
    .line 92
    const-string v4, "pagesize"

    .line 93
    .line 94
    invoke-direct {v3, v4, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    filled-new-array {p4, v1, v3}, [Lm45;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    iput p2, v5, Lx93;->l:I

    .line 106
    .line 107
    iput p3, v5, Lx93;->m:I

    .line 108
    .line 109
    iput v2, v5, Lx93;->p:I

    .line 110
    .line 111
    const-string v2, "/album/songs"

    .line 112
    .line 113
    const/4 v4, 0x0

    .line 114
    const/16 v6, 0xc

    .line 115
    .line 116
    move-object v1, p0

    .line 117
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p4

    .line 121
    if-ne p4, v0, :cond_4

    .line 122
    .line 123
    return-object v0

    .line 124
    :cond_4
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 125
    .line 126
    if-nez p4, :cond_5

    .line 127
    .line 128
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    return-object p0

    .line 133
    :cond_5
    invoke-virtual {v1, p4, p2, p3}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    return-object p0
.end method

.method public final g(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p4, Ly93;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Ly93;

    .line 7
    .line 8
    iget v1, v0, Ly93;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ly93;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Ly93;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Ly93;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Ly93;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Ly93;->p:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v8, 0x0

    .line 35
    sget-object v9, Lby1;->i:Lby1;

    .line 36
    .line 37
    const/4 v10, 0x1

    .line 38
    if-eqz v1, :cond_2

    .line 39
    .line 40
    if-ne v1, v10, :cond_1

    .line 41
    .line 42
    iget p3, v5, Ly93;->m:I

    .line 43
    .line 44
    iget p2, v5, Ly93;->l:I

    .line 45
    .line 46
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-object v8

    .line 56
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 60
    .line 61
    .line 62
    move-result p4

    .line 63
    if-eqz p4, :cond_3

    .line 64
    .line 65
    new-instance p0, Lvw0;

    .line 66
    .line 67
    sub-int/2addr p2, v10

    .line 68
    mul-int/2addr p2, p3

    .line 69
    invoke-direct {p0, v9, p2, v7, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 70
    .line 71
    .line 72
    return-object p0

    .line 73
    :cond_3
    new-instance p4, Lm45;

    .line 74
    .line 75
    const-string v1, "id"

    .line 76
    .line 77
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    new-instance v1, Lm45;

    .line 85
    .line 86
    const-string v2, "page"

    .line 87
    .line 88
    invoke-direct {v1, v2, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    new-instance v2, Lm45;

    .line 96
    .line 97
    const-string v3, "pagesize"

    .line 98
    .line 99
    invoke-direct {v2, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    new-instance p1, Lm45;

    .line 103
    .line 104
    const-string v3, "sort"

    .line 105
    .line 106
    const-string v4, "hot"

    .line 107
    .line 108
    invoke-direct {p1, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    filled-new-array {p4, v1, v2, p1}, [Lm45;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 116
    .line 117
    .line 118
    move-result-object v3

    .line 119
    iput p2, v5, Ly93;->l:I

    .line 120
    .line 121
    iput p3, v5, Ly93;->m:I

    .line 122
    .line 123
    iput v10, v5, Ly93;->p:I

    .line 124
    .line 125
    const-string v2, "/artist/albums"

    .line 126
    .line 127
    const/4 v4, 0x0

    .line 128
    const/16 v6, 0xc

    .line 129
    .line 130
    move-object v1, p0

    .line 131
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p4

    .line 135
    if-ne p4, v0, :cond_4

    .line 136
    .line 137
    return-object v0

    .line 138
    :cond_4
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 139
    .line 140
    if-nez p4, :cond_5

    .line 141
    .line 142
    new-instance p0, Lvw0;

    .line 143
    .line 144
    sub-int/2addr p2, v10

    .line 145
    mul-int/2addr p2, p3

    .line 146
    invoke-direct {p0, v9, p2, v7, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 147
    .line 148
    .line 149
    return-object p0

    .line 150
    :cond_5
    const-string p0, "info"

    .line 151
    .line 152
    const-string p1, "data"

    .line 153
    .line 154
    const-string v0, "list"

    .line 155
    .line 156
    const-string v1, "albums"

    .line 157
    .line 158
    filled-new-array {v0, v1, p0, p1}, [Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    invoke-static {p4, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    if-nez p0, :cond_6

    .line 167
    .line 168
    new-instance p0, Lvw0;

    .line 169
    .line 170
    sub-int/2addr p2, v10

    .line 171
    mul-int/2addr p2, p3

    .line 172
    invoke-direct {p0, v9, p2, v7, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 173
    .line 174
    .line 175
    return-object p0

    .line 176
    :cond_6
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 177
    .line 178
    .line 179
    move-result p1

    .line 180
    invoke-static {v7, p1}, Lul2;->X0(II)La43;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 187
    .line 188
    .line 189
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 190
    .line 191
    .line 192
    move-result-object p1

    .line 193
    :cond_7
    :goto_3
    move-object v1, p1

    .line 194
    check-cast v1, Lz33;

    .line 195
    .line 196
    iget-boolean v2, v1, Lz33;->k:Z

    .line 197
    .line 198
    if-eqz v2, :cond_9

    .line 199
    .line 200
    invoke-virtual {v1}, Lz33;->nextInt()I

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    if-eqz v1, :cond_8

    .line 209
    .line 210
    invoke-static {v1}, Lvb3;->N(Lorg/json/JSONObject;)Ls93;

    .line 211
    .line 212
    .line 213
    move-result-object v1

    .line 214
    goto :goto_4

    .line 215
    :cond_8
    move-object v1, v8

    .line 216
    :goto_4
    if-eqz v1, :cond_7

    .line 217
    .line 218
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    goto :goto_3

    .line 222
    :cond_9
    const-string p0, "totalnum"

    .line 223
    .line 224
    const-string p1, "count"

    .line 225
    .line 226
    const-string v1, "total"

    .line 227
    .line 228
    filled-new-array {v1, p0, p1}, [Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    invoke-static {p4, p0}, Lvb3;->w0(Lorg/json/JSONObject;[Ljava/lang/String;)I

    .line 233
    .line 234
    .line 235
    move-result p0

    .line 236
    sub-int/2addr p2, v10

    .line 237
    mul-int/2addr p2, p3

    .line 238
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 239
    .line 240
    .line 241
    move-result p1

    .line 242
    add-int/2addr p1, p2

    .line 243
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 244
    .line 245
    .line 246
    move-result p2

    .line 247
    if-nez p2, :cond_b

    .line 248
    .line 249
    if-lez p0, :cond_a

    .line 250
    .line 251
    if-ge p1, p0, :cond_b

    .line 252
    .line 253
    goto :goto_5

    .line 254
    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 255
    .line 256
    .line 257
    move-result p2

    .line 258
    if-lt p2, p3, :cond_b

    .line 259
    .line 260
    :goto_5
    move v7, v10

    .line 261
    :cond_b
    new-instance p2, Ljava/lang/Integer;

    .line 262
    .line 263
    invoke-direct {p2, p0}, Ljava/lang/Integer;-><init>(I)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 267
    .line 268
    .line 269
    move-result p0

    .line 270
    if-lez p0, :cond_c

    .line 271
    .line 272
    move-object v8, p2

    .line 273
    :cond_c
    new-instance p0, Lvw0;

    .line 274
    .line 275
    invoke-direct {p0, v0, p1, v7, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 276
    .line 277
    .line 278
    return-object p0
.end method

.method public final g0(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p4, Lhb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lhb3;

    .line 7
    .line 8
    iget v1, v0, Lhb3;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lhb3;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lhb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lhb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lhb3;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lhb3;->p:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v8, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v8, :cond_1

    .line 38
    .line 39
    iget p3, v5, Lhb3;->m:I

    .line 40
    .line 41
    iget p2, v5, Lhb3;->l:I

    .line 42
    .line 43
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v7

    .line 53
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    new-instance p4, Lm45;

    .line 57
    .line 58
    const-string v1, "keyword"

    .line 59
    .line 60
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    new-instance v1, Lm45;

    .line 68
    .line 69
    const-string v2, "page"

    .line 70
    .line 71
    invoke-direct {v1, v2, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    new-instance v2, Lm45;

    .line 79
    .line 80
    const-string v3, "pagesize"

    .line 81
    .line 82
    invoke-direct {v2, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    filled-new-array {p4, v1, v2}, [Lm45;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    iput p2, v5, Lhb3;->l:I

    .line 94
    .line 95
    iput p3, v5, Lhb3;->m:I

    .line 96
    .line 97
    iput v8, v5, Lhb3;->p:I

    .line 98
    .line 99
    const-string v2, "/search/album"

    .line 100
    .line 101
    const/4 v4, 0x0

    .line 102
    const/16 v6, 0xc

    .line 103
    .line 104
    move-object v1, p0

    .line 105
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p4

    .line 109
    if-ne p4, v0, :cond_3

    .line 110
    .line 111
    return-object v0

    .line 112
    :cond_3
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 113
    .line 114
    const/4 p0, 0x0

    .line 115
    sget-object p1, Lby1;->i:Lby1;

    .line 116
    .line 117
    if-nez p4, :cond_4

    .line 118
    .line 119
    new-instance p4, Lvw0;

    .line 120
    .line 121
    sub-int/2addr p2, v8

    .line 122
    mul-int/2addr p2, p3

    .line 123
    invoke-direct {p4, p1, p2, p0, v7}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 124
    .line 125
    .line 126
    return-object p4

    .line 127
    :cond_4
    const-string v0, "list"

    .line 128
    .line 129
    const-string v1, "albums"

    .line 130
    .line 131
    const-string v2, "info"

    .line 132
    .line 133
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-static {p4, v0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    if-nez v0, :cond_5

    .line 142
    .line 143
    new-instance p4, Lvw0;

    .line 144
    .line 145
    sub-int/2addr p2, v8

    .line 146
    mul-int/2addr p2, p3

    .line 147
    invoke-direct {p4, p1, p2, p0, v7}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 148
    .line 149
    .line 150
    return-object p4

    .line 151
    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 152
    .line 153
    .line 154
    move-result p1

    .line 155
    invoke-static {p0, p1}, Lul2;->X0(II)La43;

    .line 156
    .line 157
    .line 158
    move-result-object p1

    .line 159
    new-instance v1, Ljava/util/ArrayList;

    .line 160
    .line 161
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 162
    .line 163
    .line 164
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    :cond_6
    :goto_3
    move-object v2, p1

    .line 169
    check-cast v2, Lz33;

    .line 170
    .line 171
    iget-boolean v3, v2, Lz33;->k:Z

    .line 172
    .line 173
    if-eqz v3, :cond_8

    .line 174
    .line 175
    invoke-virtual {v2}, Lz33;->nextInt()I

    .line 176
    .line 177
    .line 178
    move-result v2

    .line 179
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    if-eqz v2, :cond_7

    .line 184
    .line 185
    invoke-static {v2}, Lvb3;->N(Lorg/json/JSONObject;)Ls93;

    .line 186
    .line 187
    .line 188
    move-result-object v2

    .line 189
    goto :goto_4

    .line 190
    :cond_7
    move-object v2, v7

    .line 191
    :goto_4
    if-eqz v2, :cond_6

    .line 192
    .line 193
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    goto :goto_3

    .line 197
    :cond_8
    const-string p1, "totalnum"

    .line 198
    .line 199
    const-string v0, "count"

    .line 200
    .line 201
    const-string v2, "total"

    .line 202
    .line 203
    filled-new-array {v2, p1, v0}, [Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object p1

    .line 207
    invoke-static {p4, p1}, Lvb3;->w0(Lorg/json/JSONObject;[Ljava/lang/String;)I

    .line 208
    .line 209
    .line 210
    move-result p1

    .line 211
    sub-int/2addr p2, v8

    .line 212
    mul-int/2addr p2, p3

    .line 213
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 214
    .line 215
    .line 216
    move-result p4

    .line 217
    add-int/2addr p4, p2

    .line 218
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 219
    .line 220
    .line 221
    move-result p2

    .line 222
    if-nez p2, :cond_a

    .line 223
    .line 224
    if-lez p1, :cond_9

    .line 225
    .line 226
    if-ge p4, p1, :cond_a

    .line 227
    .line 228
    goto :goto_5

    .line 229
    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 230
    .line 231
    .line 232
    move-result p2

    .line 233
    if-lt p2, p3, :cond_a

    .line 234
    .line 235
    goto :goto_5

    .line 236
    :cond_a
    move v8, p0

    .line 237
    :goto_5
    new-instance p0, Ljava/lang/Integer;

    .line 238
    .line 239
    invoke-direct {p0, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 243
    .line 244
    .line 245
    move-result p1

    .line 246
    if-lez p1, :cond_b

    .line 247
    .line 248
    move-object v7, p0

    .line 249
    :cond_b
    new-instance p0, Lvw0;

    .line 250
    .line 251
    invoke-direct {p0, v1, p4, v8, v7}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 252
    .line 253
    .line 254
    return-object p0
.end method

.method public final h(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v6, p1

    .line 4
    .line 5
    move-object/from16 v1, p4

    .line 6
    .line 7
    instance-of v2, v1, Lz93;

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    move-object v2, v1

    .line 12
    check-cast v2, Lz93;

    .line 13
    .line 14
    iget v3, v2, Lz93;->t:I

    .line 15
    .line 16
    const/high16 v4, -0x80000000

    .line 17
    .line 18
    and-int v5, v3, v4

    .line 19
    .line 20
    if-eqz v5, :cond_0

    .line 21
    .line 22
    sub-int/2addr v3, v4

    .line 23
    iput v3, v2, Lz93;->t:I

    .line 24
    .line 25
    :goto_0
    move-object v4, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    new-instance v2, Lz93;

    .line 28
    .line 29
    invoke-direct {v2, v0, v1}, Lz93;-><init>(Lvb3;Ln81;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :goto_1
    iget-object v1, v4, Lz93;->r:Ljava/lang/Object;

    .line 34
    .line 35
    sget-object v7, Ly91;->i:Ly91;

    .line 36
    .line 37
    iget v2, v4, Lz93;->t:I

    .line 38
    .line 39
    const/4 v8, 0x4

    .line 40
    const/4 v9, 0x3

    .line 41
    const/4 v10, 0x2

    .line 42
    const/4 v11, 0x1

    .line 43
    const/4 v12, 0x0

    .line 44
    if-eqz v2, :cond_5

    .line 45
    .line 46
    if-eq v2, v11, :cond_4

    .line 47
    .line 48
    if-eq v2, v10, :cond_3

    .line 49
    .line 50
    if-eq v2, v9, :cond_2

    .line 51
    .line 52
    if-ne v2, v8, :cond_1

    .line 53
    .line 54
    iget-object v2, v4, Lz93;->o:Ljava/util/List;

    .line 55
    .line 56
    iget-object v3, v4, Lz93;->n:Lvw0;

    .line 57
    .line 58
    :try_start_0
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    .line 60
    .line 61
    goto/16 :goto_a

    .line 62
    .line 63
    :catchall_0
    move-exception v0

    .line 64
    goto/16 :goto_f

    .line 65
    .line 66
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 67
    .line 68
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    return-object v12

    .line 72
    :cond_2
    iget v2, v4, Lz93;->q:I

    .line 73
    .line 74
    iget v3, v4, Lz93;->p:I

    .line 75
    .line 76
    iget-object v5, v4, Lz93;->n:Lvw0;

    .line 77
    .line 78
    iget-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 79
    .line 80
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    move-object/from16 v21, v5

    .line 84
    .line 85
    move v5, v3

    .line 86
    move-object/from16 v3, v21

    .line 87
    .line 88
    goto/16 :goto_8

    .line 89
    .line 90
    :cond_3
    iget v2, v4, Lz93;->q:I

    .line 91
    .line 92
    iget v3, v4, Lz93;->p:I

    .line 93
    .line 94
    iget-object v5, v4, Lz93;->n:Lvw0;

    .line 95
    .line 96
    iget-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 97
    .line 98
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    goto/16 :goto_5

    .line 102
    .line 103
    :cond_4
    iget v2, v4, Lz93;->q:I

    .line 104
    .line 105
    iget v3, v4, Lz93;->p:I

    .line 106
    .line 107
    iget-object v5, v4, Lz93;->m:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v5, Ljava/util/Map;

    .line 110
    .line 111
    iget-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 112
    .line 113
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    move v14, v2

    .line 117
    move v13, v3

    .line 118
    move-object v2, v5

    .line 119
    goto :goto_2

    .line 120
    :cond_5
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    invoke-static {v6}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 124
    .line 125
    .line 126
    move-result v1

    .line 127
    if-eqz v1, :cond_6

    .line 128
    .line 129
    invoke-static/range {p2 .. p3}, Lvb3;->v(II)Lvw0;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    return-object v0

    .line 134
    :cond_6
    new-instance v1, Lm45;

    .line 135
    .line 136
    const-string v2, "id"

    .line 137
    .line 138
    invoke-direct {v1, v2, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    new-instance v3, Lm45;

    .line 146
    .line 147
    const-string v5, "page"

    .line 148
    .line 149
    invoke-direct {v3, v5, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    new-instance v5, Lm45;

    .line 157
    .line 158
    const-string v13, "pagesize"

    .line 159
    .line 160
    invoke-direct {v5, v13, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    new-instance v2, Lm45;

    .line 164
    .line 165
    const-string v13, "sort"

    .line 166
    .line 167
    const-string v14, "hot"

    .line 168
    .line 169
    invoke-direct {v2, v13, v14}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    filled-new-array {v1, v3, v5, v2}, [Lm45;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-static {v1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    iput-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 181
    .line 182
    iput-object v2, v4, Lz93;->m:Ljava/lang/Object;

    .line 183
    .line 184
    move/from16 v13, p2

    .line 185
    .line 186
    iput v13, v4, Lz93;->p:I

    .line 187
    .line 188
    move/from16 v14, p3

    .line 189
    .line 190
    iput v14, v4, Lz93;->q:I

    .line 191
    .line 192
    iput v11, v4, Lz93;->t:I

    .line 193
    .line 194
    const-string v1, "/artist/audios"

    .line 195
    .line 196
    const/4 v3, 0x0

    .line 197
    const/16 v5, 0xc

    .line 198
    .line 199
    invoke-static/range {v0 .. v5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v1

    .line 203
    if-ne v1, v7, :cond_7

    .line 204
    .line 205
    goto/16 :goto_9

    .line 206
    .line 207
    :cond_7
    :goto_2
    check-cast v1, Lorg/json/JSONObject;

    .line 208
    .line 209
    if-eqz v1, :cond_8

    .line 210
    .line 211
    invoke-virtual {v0, v1, v13, v14}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    :goto_3
    move-object v15, v1

    .line 216
    goto :goto_4

    .line 217
    :cond_8
    invoke-static {v13, v14}, Lvb3;->v(II)Lvw0;

    .line 218
    .line 219
    .line 220
    move-result-object v1

    .line 221
    goto :goto_3

    .line 222
    :goto_4
    iget-object v1, v15, Lvw0;->a:Ljava/util/List;

    .line 223
    .line 224
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    if-eqz v1, :cond_c

    .line 229
    .line 230
    if-gt v13, v11, :cond_c

    .line 231
    .line 232
    iput-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 233
    .line 234
    iput-object v12, v4, Lz93;->m:Ljava/lang/Object;

    .line 235
    .line 236
    iput-object v15, v4, Lz93;->n:Lvw0;

    .line 237
    .line 238
    iput v13, v4, Lz93;->p:I

    .line 239
    .line 240
    iput v14, v4, Lz93;->q:I

    .line 241
    .line 242
    iput v10, v4, Lz93;->t:I

    .line 243
    .line 244
    const-string v1, "/artist/audios"

    .line 245
    .line 246
    const/4 v3, 0x1

    .line 247
    const/16 v5, 0x8

    .line 248
    .line 249
    invoke-static/range {v0 .. v5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    if-ne v1, v7, :cond_9

    .line 254
    .line 255
    goto/16 :goto_9

    .line 256
    .line 257
    :cond_9
    move v3, v13

    .line 258
    move v2, v14

    .line 259
    move-object v5, v15

    .line 260
    :goto_5
    check-cast v1, Lorg/json/JSONObject;

    .line 261
    .line 262
    if-eqz v1, :cond_a

    .line 263
    .line 264
    invoke-virtual {v0, v1, v3, v2}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    move-object v15, v1

    .line 269
    goto :goto_6

    .line 270
    :cond_a
    move-object v15, v12

    .line 271
    :goto_6
    if-eqz v15, :cond_b

    .line 272
    .line 273
    iget-object v1, v15, Lvw0;->a:Ljava/util/List;

    .line 274
    .line 275
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 276
    .line 277
    .line 278
    move-result v1

    .line 279
    if-nez v1, :cond_b

    .line 280
    .line 281
    goto :goto_7

    .line 282
    :cond_b
    move-object v15, v5

    .line 283
    goto :goto_7

    .line 284
    :cond_c
    move v3, v13

    .line 285
    move v2, v14

    .line 286
    :goto_7
    iget-object v1, v15, Lvw0;->a:Ljava/util/List;

    .line 287
    .line 288
    iput-object v6, v4, Lz93;->l:Ljava/lang/String;

    .line 289
    .line 290
    iput-object v12, v4, Lz93;->m:Ljava/lang/Object;

    .line 291
    .line 292
    iput-object v15, v4, Lz93;->n:Lvw0;

    .line 293
    .line 294
    iput v3, v4, Lz93;->p:I

    .line 295
    .line 296
    iput v2, v4, Lz93;->q:I

    .line 297
    .line 298
    iput v9, v4, Lz93;->t:I

    .line 299
    .line 300
    invoke-virtual {v0, v1, v4}, Lvb3;->w(Ljava/util/List;Ln81;)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v1

    .line 304
    if-ne v1, v7, :cond_d

    .line 305
    .line 306
    goto :goto_9

    .line 307
    :cond_d
    move v5, v3

    .line 308
    move-object v3, v15

    .line 309
    :goto_8
    check-cast v1, Ljava/util/List;

    .line 310
    .line 311
    if-eqz v1, :cond_e

    .line 312
    .line 313
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 314
    .line 315
    .line 316
    move-result v9

    .line 317
    if-eqz v9, :cond_e

    .line 318
    .line 319
    goto/16 :goto_13

    .line 320
    .line 321
    :cond_e
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 322
    .line 323
    .line 324
    move-result-object v9

    .line 325
    :cond_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 326
    .line 327
    .line 328
    move-result v10

    .line 329
    if-eqz v10, :cond_19

    .line 330
    .line 331
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v10

    .line 335
    check-cast v10, Lkc3;

    .line 336
    .line 337
    iget-object v10, v10, Lkc3;->h:Ljava/lang/String;

    .line 338
    .line 339
    invoke-static {v10}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 340
    .line 341
    .line 342
    move-result v10

    .line 343
    if-eqz v10, :cond_f

    .line 344
    .line 345
    :try_start_1
    iput-object v12, v4, Lz93;->l:Ljava/lang/String;

    .line 346
    .line 347
    iput-object v12, v4, Lz93;->m:Ljava/lang/Object;

    .line 348
    .line 349
    iput-object v3, v4, Lz93;->n:Lvw0;

    .line 350
    .line 351
    iput-object v1, v4, Lz93;->o:Ljava/util/List;

    .line 352
    .line 353
    iput v5, v4, Lz93;->p:I

    .line 354
    .line 355
    iput v2, v4, Lz93;->q:I

    .line 356
    .line 357
    iput v8, v4, Lz93;->t:I

    .line 358
    .line 359
    const/16 v2, 0x1e

    .line 360
    .line 361
    invoke-virtual {v0, v6, v11, v2, v4}, Lvb3;->g(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 365
    if-ne v0, v7, :cond_10

    .line 366
    .line 367
    :goto_9
    return-object v7

    .line 368
    :cond_10
    move-object v2, v1

    .line 369
    move-object v1, v0

    .line 370
    :goto_a
    :try_start_2
    check-cast v1, Lvw0;

    .line 371
    .line 372
    iget-object v0, v1, Lvw0;->a:Ljava/util/List;

    .line 373
    .line 374
    new-instance v1, Ljava/util/ArrayList;

    .line 375
    .line 376
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 377
    .line 378
    .line 379
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 380
    .line 381
    .line 382
    move-result-object v0

    .line 383
    :cond_11
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 384
    .line 385
    .line 386
    move-result v4

    .line 387
    if-eqz v4, :cond_14

    .line 388
    .line 389
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    move-result-object v4

    .line 393
    check-cast v4, Ls93;

    .line 394
    .line 395
    iget-object v5, v4, Ls93;->c:Ljava/lang/String;

    .line 396
    .line 397
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 398
    .line 399
    .line 400
    move-result v6

    .line 401
    if-nez v6, :cond_12

    .line 402
    .line 403
    goto :goto_c

    .line 404
    :cond_12
    move-object v5, v12

    .line 405
    :goto_c
    if-eqz v5, :cond_13

    .line 406
    .line 407
    iget-object v4, v4, Ls93;->a:Ljava/lang/String;

    .line 408
    .line 409
    new-instance v6, Lm45;

    .line 410
    .line 411
    invoke-direct {v6, v4, v5}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 412
    .line 413
    .line 414
    goto :goto_d

    .line 415
    :cond_13
    move-object v6, v12

    .line 416
    :goto_d
    if-eqz v6, :cond_11

    .line 417
    .line 418
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 419
    .line 420
    .line 421
    goto :goto_b

    .line 422
    :cond_14
    invoke-static {v1}, Lq34;->j0(Ljava/lang/Iterable;)Ljava/util/Map;

    .line 423
    .line 424
    .line 425
    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 426
    :goto_e
    move-object v1, v2

    .line 427
    goto :goto_10

    .line 428
    :catchall_1
    move-exception v0

    .line 429
    move-object v2, v1

    .line 430
    :goto_f
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 431
    .line 432
    .line 433
    move-result-object v0

    .line 434
    goto :goto_e

    .line 435
    :goto_10
    instance-of v2, v0, Luy5;

    .line 436
    .line 437
    if-eqz v2, :cond_15

    .line 438
    .line 439
    sget-object v0, Lcy1;->i:Lcy1;

    .line 440
    .line 441
    :cond_15
    check-cast v0, Ljava/util/Map;

    .line 442
    .line 443
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 444
    .line 445
    .line 446
    move-result v2

    .line 447
    if-nez v2, :cond_19

    .line 448
    .line 449
    new-instance v2, Ljava/util/ArrayList;

    .line 450
    .line 451
    const/16 v4, 0xa

    .line 452
    .line 453
    invoke-static {v1, v4}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 454
    .line 455
    .line 456
    move-result v4

    .line 457
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 458
    .line 459
    .line 460
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 461
    .line 462
    .line 463
    move-result-object v1

    .line 464
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 465
    .line 466
    .line 467
    move-result v4

    .line 468
    if-eqz v4, :cond_18

    .line 469
    .line 470
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 471
    .line 472
    .line 473
    move-result-object v4

    .line 474
    move-object v5, v4

    .line 475
    check-cast v5, Lkc3;

    .line 476
    .line 477
    iget-object v4, v5, Lkc3;->h:Ljava/lang/String;

    .line 478
    .line 479
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 480
    .line 481
    .line 482
    move-result v4

    .line 483
    if-nez v4, :cond_16

    .line 484
    .line 485
    goto :goto_12

    .line 486
    :cond_16
    iget-object v4, v5, Lkc3;->e:Ljava/lang/String;

    .line 487
    .line 488
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v4

    .line 492
    check-cast v4, Ljava/lang/String;

    .line 493
    .line 494
    if-nez v4, :cond_17

    .line 495
    .line 496
    const-string v4, ""

    .line 497
    .line 498
    :cond_17
    move-object v13, v4

    .line 499
    const/16 v19, 0x0

    .line 500
    .line 501
    const/16 v20, 0x3f7f

    .line 502
    .line 503
    const/4 v6, 0x0

    .line 504
    const/4 v7, 0x0

    .line 505
    const/4 v8, 0x0

    .line 506
    const/4 v9, 0x0

    .line 507
    const/4 v10, 0x0

    .line 508
    const-wide/16 v11, 0x0

    .line 509
    .line 510
    const/4 v14, 0x0

    .line 511
    const/4 v15, 0x0

    .line 512
    const-wide/16 v16, 0x0

    .line 513
    .line 514
    const/16 v18, 0x0

    .line 515
    .line 516
    invoke-static/range {v5 .. v20}, Lkc3;->a(Lkc3;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLjava/util/List;I)Lkc3;

    .line 517
    .line 518
    .line 519
    move-result-object v5

    .line 520
    :goto_12
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 521
    .line 522
    .line 523
    goto :goto_11

    .line 524
    :cond_18
    move-object v1, v2

    .line 525
    :cond_19
    :goto_13
    invoke-static {v3, v1}, Lvw0;->a(Lvw0;Ljava/util/List;)Lvw0;

    .line 526
    .line 527
    .line 528
    move-result-object v0

    .line 529
    return-object v0
.end method

.method public final h0(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 30

    .line 1
    move-object/from16 v0, p4

    .line 2
    .line 3
    instance-of v1, v0, Lib3;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lib3;

    .line 9
    .line 10
    iget v2, v1, Lib3;->p:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Lib3;->p:I

    .line 20
    .line 21
    move-object/from16 v2, p0

    .line 22
    .line 23
    :goto_0
    move-object v6, v1

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    new-instance v1, Lib3;

    .line 26
    .line 27
    move-object/from16 v2, p0

    .line 28
    .line 29
    invoke-direct {v1, v2, v0}, Lib3;-><init>(Lvb3;Ln81;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :goto_1
    iget-object v0, v6, Lib3;->n:Ljava/lang/Object;

    .line 34
    .line 35
    sget-object v1, Ly91;->i:Ly91;

    .line 36
    .line 37
    iget v3, v6, Lib3;->p:I

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    const/4 v9, 0x1

    .line 41
    if-eqz v3, :cond_2

    .line 42
    .line 43
    if-ne v3, v9, :cond_1

    .line 44
    .line 45
    iget v1, v6, Lib3;->m:I

    .line 46
    .line 47
    iget v2, v6, Lib3;->l:I

    .line 48
    .line 49
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    move/from16 v29, v2

    .line 53
    .line 54
    move-object v2, v0

    .line 55
    move/from16 v0, v29

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 59
    .line 60
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    return-object v8

    .line 64
    :cond_2
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    new-instance v0, Lm45;

    .line 68
    .line 69
    const-string v3, "keyword"

    .line 70
    .line 71
    move-object/from16 v4, p1

    .line 72
    .line 73
    invoke-direct {v0, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    new-instance v4, Lm45;

    .line 81
    .line 82
    const-string v5, "page"

    .line 83
    .line 84
    invoke-direct {v4, v5, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    new-instance v5, Lm45;

    .line 92
    .line 93
    const-string v7, "pagesize"

    .line 94
    .line 95
    invoke-direct {v5, v7, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    filled-new-array {v0, v4, v5}, [Lm45;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-static {v0}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 103
    .line 104
    .line 105
    move-result-object v4

    .line 106
    move/from16 v0, p2

    .line 107
    .line 108
    iput v0, v6, Lib3;->l:I

    .line 109
    .line 110
    move/from16 v10, p3

    .line 111
    .line 112
    iput v10, v6, Lib3;->m:I

    .line 113
    .line 114
    iput v9, v6, Lib3;->p:I

    .line 115
    .line 116
    const-string v3, "/search/artist"

    .line 117
    .line 118
    const/4 v5, 0x0

    .line 119
    const/16 v7, 0xc

    .line 120
    .line 121
    invoke-static/range {v2 .. v7}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    if-ne v2, v1, :cond_3

    .line 126
    .line 127
    return-object v1

    .line 128
    :cond_3
    move v1, v10

    .line 129
    :goto_2
    check-cast v2, Lorg/json/JSONObject;

    .line 130
    .line 131
    const/4 v3, 0x0

    .line 132
    sget-object v4, Lby1;->i:Lby1;

    .line 133
    .line 134
    if-nez v2, :cond_4

    .line 135
    .line 136
    new-instance v2, Lvw0;

    .line 137
    .line 138
    sub-int/2addr v0, v9

    .line 139
    mul-int/2addr v0, v1

    .line 140
    invoke-direct {v2, v4, v0, v3, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 141
    .line 142
    .line 143
    return-object v2

    .line 144
    :cond_4
    const-string v5, "list"

    .line 145
    .line 146
    const-string v6, "artists"

    .line 147
    .line 148
    const-string v7, "info"

    .line 149
    .line 150
    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-static {v2, v5}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    if-nez v5, :cond_5

    .line 159
    .line 160
    new-instance v2, Lvw0;

    .line 161
    .line 162
    sub-int/2addr v0, v9

    .line 163
    mul-int/2addr v0, v1

    .line 164
    invoke-direct {v2, v4, v0, v3, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 165
    .line 166
    .line 167
    return-object v2

    .line 168
    :cond_5
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 169
    .line 170
    .line 171
    move-result v4

    .line 172
    invoke-static {v3, v4}, Lul2;->X0(II)La43;

    .line 173
    .line 174
    .line 175
    move-result-object v4

    .line 176
    new-instance v6, Ljava/util/ArrayList;

    .line 177
    .line 178
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v4}, Ly33;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v4

    .line 185
    :goto_3
    move-object v7, v4

    .line 186
    check-cast v7, Lz33;

    .line 187
    .line 188
    iget-boolean v10, v7, Lz33;->k:Z

    .line 189
    .line 190
    if-eqz v10, :cond_d

    .line 191
    .line 192
    invoke-virtual {v7}, Lz33;->nextInt()I

    .line 193
    .line 194
    .line 195
    move-result v7

    .line 196
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    if-eqz v7, :cond_b

    .line 201
    .line 202
    const-string v14, "id"

    .line 203
    .line 204
    const-string v15, "mix_singer_id"

    .line 205
    .line 206
    const-string v10, "singerid"

    .line 207
    .line 208
    const-string v11, "artist_id"

    .line 209
    .line 210
    const-string v12, "AuthorID"

    .line 211
    .line 212
    const-string v13, "author_id"

    .line 213
    .line 214
    filled-new-array/range {v10 .. v15}, [Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v10

    .line 218
    invoke-static {v7, v10}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v14

    .line 222
    if-nez v14, :cond_6

    .line 223
    .line 224
    :goto_4
    move-object v11, v8

    .line 225
    goto/16 :goto_6

    .line 226
    .line 227
    :cond_6
    const-string v19, "singer"

    .line 228
    .line 229
    const-string v20, "name"

    .line 230
    .line 231
    const-string v15, "singername"

    .line 232
    .line 233
    const-string v16, "artist_name"

    .line 234
    .line 235
    const-string v17, "SingerName"

    .line 236
    .line 237
    const-string v18, "author_name"

    .line 238
    .line 239
    filled-new-array/range {v15 .. v20}, [Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v10

    .line 243
    invoke-static {v7, v10}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v10

    .line 247
    const-string v11, ""

    .line 248
    .line 249
    if-nez v10, :cond_7

    .line 250
    .line 251
    move-object v10, v11

    .line 252
    :cond_7
    invoke-static {v10}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v10

    .line 256
    invoke-static {v10}, Lvb3;->s0(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 257
    .line 258
    .line 259
    move-result-object v10

    .line 260
    invoke-static {v10}, Lwx0;->Z0(Ljava/util/List;)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v10

    .line 264
    check-cast v10, Ljava/lang/String;

    .line 265
    .line 266
    if-nez v10, :cond_8

    .line 267
    .line 268
    move-object v15, v11

    .line 269
    goto :goto_5

    .line 270
    :cond_8
    move-object v15, v10

    .line 271
    :goto_5
    invoke-static {v15}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 272
    .line 273
    .line 274
    move-result v10

    .line 275
    if-eqz v10, :cond_9

    .line 276
    .line 277
    goto :goto_4

    .line 278
    :cond_9
    move-object v10, v11

    .line 279
    new-instance v11, Lwb3;

    .line 280
    .line 281
    const-string v27, "headimg"

    .line 282
    .line 283
    const-string v28, "cover"

    .line 284
    .line 285
    const-string v16, "sizable_avatar"

    .line 286
    .line 287
    const-string v17, "sizable_cover"

    .line 288
    .line 289
    const-string v18, "avatar"

    .line 290
    .line 291
    const-string v19, "avatar_url"

    .line 292
    .line 293
    const-string v20, "avatarUrl"

    .line 294
    .line 295
    const-string v21, "imgurl"

    .line 296
    .line 297
    const-string v22, "img"

    .line 298
    .line 299
    const-string v23, "pic"

    .line 300
    .line 301
    const-string v24, "ImgUrl"

    .line 302
    .line 303
    const-string v25, "author_avatar"

    .line 304
    .line 305
    const-string v26, "singer_avatar"

    .line 306
    .line 307
    filled-new-array/range {v16 .. v28}, [Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v12

    .line 311
    invoke-static {v7, v12}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v16

    .line 315
    const-string v12, "desc"

    .line 316
    .line 317
    const-string v13, "resume"

    .line 318
    .line 319
    const-string v3, "intro"

    .line 320
    .line 321
    const-string v8, "description"

    .line 322
    .line 323
    filled-new-array {v3, v8, v12, v13}, [Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v3

    .line 327
    invoke-static {v7, v3}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    if-nez v3, :cond_a

    .line 332
    .line 333
    move-object v3, v10

    .line 334
    :cond_a
    invoke-static {v3}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v17

    .line 338
    const-string v3, "song_count"

    .line 339
    .line 340
    const-string v8, "total_song"

    .line 341
    .line 342
    const-string v10, "songcount"

    .line 343
    .line 344
    filled-new-array {v10, v3, v8}, [Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v3

    .line 348
    invoke-static {v7, v3}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 349
    .line 350
    .line 351
    move-result-wide v12

    .line 352
    long-to-int v12, v12

    .line 353
    const-string v3, "album_count"

    .line 354
    .line 355
    const-string v8, "total_album"

    .line 356
    .line 357
    const-string v10, "albumcount"

    .line 358
    .line 359
    filled-new-array {v10, v3, v8}, [Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    invoke-static {v7, v3}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 364
    .line 365
    .line 366
    move-result-wide v7

    .line 367
    long-to-int v13, v7

    .line 368
    invoke-direct/range {v11 .. v17}, Lwb3;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    .line 370
    .line 371
    goto :goto_6

    .line 372
    :cond_b
    const/4 v11, 0x0

    .line 373
    :goto_6
    if-eqz v11, :cond_c

    .line 374
    .line 375
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 376
    .line 377
    .line 378
    :cond_c
    const/4 v3, 0x0

    .line 379
    const/4 v8, 0x0

    .line 380
    goto/16 :goto_3

    .line 381
    .line 382
    :cond_d
    const-string v3, "totalnum"

    .line 383
    .line 384
    const-string v4, "count"

    .line 385
    .line 386
    const-string v5, "total"

    .line 387
    .line 388
    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object v3

    .line 392
    invoke-static {v2, v3}, Lvb3;->w0(Lorg/json/JSONObject;[Ljava/lang/String;)I

    .line 393
    .line 394
    .line 395
    move-result v2

    .line 396
    sub-int/2addr v0, v9

    .line 397
    mul-int/2addr v0, v1

    .line 398
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 399
    .line 400
    .line 401
    move-result v3

    .line 402
    add-int/2addr v3, v0

    .line 403
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 404
    .line 405
    .line 406
    move-result v0

    .line 407
    if-nez v0, :cond_f

    .line 408
    .line 409
    if-lez v2, :cond_e

    .line 410
    .line 411
    if-ge v3, v2, :cond_f

    .line 412
    .line 413
    goto :goto_7

    .line 414
    :cond_e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 415
    .line 416
    .line 417
    move-result v0

    .line 418
    if-lt v0, v1, :cond_f

    .line 419
    .line 420
    goto :goto_7

    .line 421
    :cond_f
    const/4 v9, 0x0

    .line 422
    :goto_7
    new-instance v0, Ljava/lang/Integer;

    .line 423
    .line 424
    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 425
    .line 426
    .line 427
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 428
    .line 429
    .line 430
    move-result v1

    .line 431
    if-lez v1, :cond_10

    .line 432
    .line 433
    move-object v8, v0

    .line 434
    goto :goto_8

    .line 435
    :cond_10
    const/4 v8, 0x0

    .line 436
    :goto_8
    new-instance v0, Lvw0;

    .line 437
    .line 438
    invoke-direct {v0, v6, v3, v9, v8}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 439
    .line 440
    .line 441
    return-object v0
.end method

.method public final i(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 27

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    instance-of v1, v0, Laa3;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Laa3;

    .line 9
    .line 10
    iget v2, v1, Laa3;->n:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Laa3;->n:I

    .line 20
    .line 21
    move-object/from16 v2, p0

    .line 22
    .line 23
    :goto_0
    move-object v6, v1

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    new-instance v1, Laa3;

    .line 26
    .line 27
    move-object/from16 v2, p0

    .line 28
    .line 29
    invoke-direct {v1, v2, v0}, Laa3;-><init>(Lvb3;Ln81;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :goto_1
    iget-object v0, v6, Laa3;->l:Ljava/lang/Object;

    .line 34
    .line 35
    sget-object v1, Ly91;->i:Ly91;

    .line 36
    .line 37
    iget v3, v6, Laa3;->n:I

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    const/4 v4, 0x1

    .line 41
    if-eqz v3, :cond_2

    .line 42
    .line 43
    if-ne v3, v4, :cond_1

    .line 44
    .line 45
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v8

    .line 55
    :cond_2
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    invoke-static/range {p1 .. p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    if-eqz v0, :cond_3

    .line 63
    .line 64
    goto/16 :goto_6

    .line 65
    .line 66
    :cond_3
    const-string v0, "id"

    .line 67
    .line 68
    move-object/from16 v3, p1

    .line 69
    .line 70
    invoke-static {v0, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 75
    .line 76
    .line 77
    iput v4, v6, Laa3;->n:I

    .line 78
    .line 79
    const-string v3, "/artist/detail"

    .line 80
    .line 81
    const/4 v5, 0x0

    .line 82
    const/16 v7, 0xc

    .line 83
    .line 84
    move-object v4, v0

    .line 85
    invoke-static/range {v2 .. v7}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    if-ne v0, v1, :cond_4

    .line 90
    .line 91
    return-object v1

    .line 92
    :cond_4
    :goto_2
    check-cast v0, Lorg/json/JSONObject;

    .line 93
    .line 94
    if-nez v0, :cond_5

    .line 95
    .line 96
    goto/16 :goto_6

    .line 97
    .line 98
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 101
    .line 102
    .line 103
    const-string v16, "profile"

    .line 104
    .line 105
    const-string v17, "user"

    .line 106
    .line 107
    const-string v9, "data"

    .line 108
    .line 109
    const-string v10, "info"

    .line 110
    .line 111
    const-string v11, "base"

    .line 112
    .line 113
    const-string v12, "artist"

    .line 114
    .line 115
    const-string v13, "singer"

    .line 116
    .line 117
    const-string v14, "artist_info"

    .line 118
    .line 119
    const-string v15, "singer_info"

    .line 120
    .line 121
    filled-new-array/range {v9 .. v17}, [Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    const/4 v3, 0x0

    .line 126
    invoke-static {v1, v2, v0, v3}, Lvb3;->o(Ljava/util/ArrayList;[Ljava/lang/String;Lorg/json/JSONObject;I)V

    .line 127
    .line 128
    .line 129
    const-string v13, "mix_singer_id"

    .line 130
    .line 131
    const-string v14, "id"

    .line 132
    .line 133
    const-string v9, "singerid"

    .line 134
    .line 135
    const-string v10, "artist_id"

    .line 136
    .line 137
    const-string v11, "AuthorID"

    .line 138
    .line 139
    const-string v12, "author_id"

    .line 140
    .line 141
    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    move v4, v3

    .line 150
    :cond_6
    const/4 v5, 0x6

    .line 151
    if-ge v4, v2, :cond_7

    .line 152
    .line 153
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object v6

    .line 157
    add-int/lit8 v4, v4, 0x1

    .line 158
    .line 159
    check-cast v6, Lorg/json/JSONObject;

    .line 160
    .line 161
    invoke-static {v0, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v7

    .line 165
    check-cast v7, [Ljava/lang/String;

    .line 166
    .line 167
    invoke-static {v6, v7}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v6

    .line 171
    if-eqz v6, :cond_6

    .line 172
    .line 173
    move-object v12, v6

    .line 174
    goto :goto_3

    .line 175
    :cond_7
    move-object v12, v8

    .line 176
    :goto_3
    if-nez v12, :cond_8

    .line 177
    .line 178
    goto :goto_6

    .line 179
    :cond_8
    const-string v17, "singer"

    .line 180
    .line 181
    const-string v18, "name"

    .line 182
    .line 183
    const-string v13, "singername"

    .line 184
    .line 185
    const-string v14, "artist_name"

    .line 186
    .line 187
    const-string v15, "SingerName"

    .line 188
    .line 189
    const-string v16, "author_name"

    .line 190
    .line 191
    filled-new-array/range {v13 .. v18}, [Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 196
    .line 197
    .line 198
    move-result v2

    .line 199
    move v4, v3

    .line 200
    :cond_9
    if-ge v4, v2, :cond_a

    .line 201
    .line 202
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v6

    .line 206
    add-int/lit8 v4, v4, 0x1

    .line 207
    .line 208
    check-cast v6, Lorg/json/JSONObject;

    .line 209
    .line 210
    invoke-static {v0, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v7

    .line 214
    check-cast v7, [Ljava/lang/String;

    .line 215
    .line 216
    invoke-static {v6, v7}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v6

    .line 220
    if-eqz v6, :cond_9

    .line 221
    .line 222
    goto :goto_4

    .line 223
    :cond_a
    move-object v6, v8

    .line 224
    :goto_4
    const-string v0, ""

    .line 225
    .line 226
    if-nez v6, :cond_b

    .line 227
    .line 228
    move-object v6, v0

    .line 229
    :cond_b
    invoke-static {v6}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v2

    .line 233
    invoke-static {v2}, Lvb3;->s0(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 234
    .line 235
    .line 236
    move-result-object v2

    .line 237
    invoke-static {v2}, Lwx0;->Z0(Ljava/util/List;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v2

    .line 241
    check-cast v2, Ljava/lang/String;

    .line 242
    .line 243
    if-nez v2, :cond_c

    .line 244
    .line 245
    move-object v13, v0

    .line 246
    goto :goto_5

    .line 247
    :cond_c
    move-object v13, v2

    .line 248
    :goto_5
    invoke-static {v13}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 249
    .line 250
    .line 251
    move-result v2

    .line 252
    if-eqz v2, :cond_d

    .line 253
    .line 254
    :goto_6
    return-object v8

    .line 255
    :cond_d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 256
    .line 257
    .line 258
    move-result v2

    .line 259
    move v4, v3

    .line 260
    :cond_e
    if-ge v4, v2, :cond_10

    .line 261
    .line 262
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v5

    .line 266
    add-int/lit8 v4, v4, 0x1

    .line 267
    .line 268
    check-cast v5, Lorg/json/JSONObject;

    .line 269
    .line 270
    const-string v25, "headimg"

    .line 271
    .line 272
    const-string v26, "cover"

    .line 273
    .line 274
    const-string v14, "sizable_avatar"

    .line 275
    .line 276
    const-string v15, "sizable_cover"

    .line 277
    .line 278
    const-string v16, "avatar"

    .line 279
    .line 280
    const-string v17, "avatar_url"

    .line 281
    .line 282
    const-string v18, "avatarUrl"

    .line 283
    .line 284
    const-string v19, "imgurl"

    .line 285
    .line 286
    const-string v20, "img"

    .line 287
    .line 288
    const-string v21, "pic"

    .line 289
    .line 290
    const-string v22, "ImgUrl"

    .line 291
    .line 292
    const-string v23, "author_avatar"

    .line 293
    .line 294
    const-string v24, "singer_avatar"

    .line 295
    .line 296
    filled-new-array/range {v14 .. v26}, [Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v6

    .line 300
    invoke-static {v5, v6}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v5

    .line 304
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 305
    .line 306
    .line 307
    move-result v6

    .line 308
    if-nez v6, :cond_f

    .line 309
    .line 310
    goto :goto_7

    .line 311
    :cond_f
    move-object v5, v8

    .line 312
    :goto_7
    if-eqz v5, :cond_e

    .line 313
    .line 314
    goto :goto_8

    .line 315
    :cond_10
    move-object v5, v8

    .line 316
    :goto_8
    if-nez v5, :cond_11

    .line 317
    .line 318
    move-object v14, v0

    .line 319
    goto :goto_9

    .line 320
    :cond_11
    move-object v14, v5

    .line 321
    :goto_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 322
    .line 323
    .line 324
    move-result v2

    .line 325
    move v4, v3

    .line 326
    :cond_12
    if-ge v4, v2, :cond_13

    .line 327
    .line 328
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    move-result-object v5

    .line 332
    add-int/lit8 v4, v4, 0x1

    .line 333
    .line 334
    check-cast v5, Lorg/json/JSONObject;

    .line 335
    .line 336
    const-string v6, "desc"

    .line 337
    .line 338
    const-string v7, "resume"

    .line 339
    .line 340
    const-string v9, "intro"

    .line 341
    .line 342
    const-string v10, "description"

    .line 343
    .line 344
    filled-new-array {v9, v10, v6, v7}, [Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v6

    .line 348
    invoke-static {v5, v6}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v5

    .line 352
    if-eqz v5, :cond_12

    .line 353
    .line 354
    goto :goto_a

    .line 355
    :cond_13
    move-object v5, v8

    .line 356
    :goto_a
    if-nez v5, :cond_14

    .line 357
    .line 358
    goto :goto_b

    .line 359
    :cond_14
    move-object v0, v5

    .line 360
    :goto_b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 361
    .line 362
    .line 363
    move-result v2

    .line 364
    move v4, v3

    .line 365
    :cond_15
    const-wide/16 v5, 0x0

    .line 366
    .line 367
    if-ge v4, v2, :cond_17

    .line 368
    .line 369
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v7

    .line 373
    add-int/lit8 v4, v4, 0x1

    .line 374
    .line 375
    check-cast v7, Lorg/json/JSONObject;

    .line 376
    .line 377
    const-string v9, "song_count"

    .line 378
    .line 379
    const-string v10, "total_song"

    .line 380
    .line 381
    const-string v11, "songcount"

    .line 382
    .line 383
    filled-new-array {v11, v9, v10}, [Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v9

    .line 387
    invoke-static {v7, v9}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 388
    .line 389
    .line 390
    move-result-wide v9

    .line 391
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 392
    .line 393
    .line 394
    move-result-object v7

    .line 395
    cmp-long v9, v9, v5

    .line 396
    .line 397
    if-lez v9, :cond_16

    .line 398
    .line 399
    goto :goto_c

    .line 400
    :cond_16
    move-object v7, v8

    .line 401
    :goto_c
    if-eqz v7, :cond_15

    .line 402
    .line 403
    goto :goto_d

    .line 404
    :cond_17
    move-object v7, v8

    .line 405
    :goto_d
    if-eqz v7, :cond_18

    .line 406
    .line 407
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 408
    .line 409
    .line 410
    move-result-wide v9

    .line 411
    long-to-int v2, v9

    .line 412
    move v10, v2

    .line 413
    goto :goto_e

    .line 414
    :cond_18
    move v10, v3

    .line 415
    :goto_e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 416
    .line 417
    .line 418
    move-result v2

    .line 419
    move v4, v3

    .line 420
    :cond_19
    if-ge v4, v2, :cond_1b

    .line 421
    .line 422
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    move-result-object v7

    .line 426
    add-int/lit8 v4, v4, 0x1

    .line 427
    .line 428
    check-cast v7, Lorg/json/JSONObject;

    .line 429
    .line 430
    const-string v9, "album_count"

    .line 431
    .line 432
    const-string v11, "total_album"

    .line 433
    .line 434
    const-string v15, "albumcount"

    .line 435
    .line 436
    filled-new-array {v15, v9, v11}, [Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v9

    .line 440
    invoke-static {v7, v9}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 441
    .line 442
    .line 443
    move-result-wide v15

    .line 444
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 445
    .line 446
    .line 447
    move-result-object v7

    .line 448
    cmp-long v9, v15, v5

    .line 449
    .line 450
    if-lez v9, :cond_1a

    .line 451
    .line 452
    goto :goto_f

    .line 453
    :cond_1a
    move-object v7, v8

    .line 454
    :goto_f
    if-eqz v7, :cond_19

    .line 455
    .line 456
    move-object v8, v7

    .line 457
    :cond_1b
    if-eqz v8, :cond_1c

    .line 458
    .line 459
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 460
    .line 461
    .line 462
    move-result-wide v1

    .line 463
    long-to-int v3, v1

    .line 464
    :cond_1c
    move v11, v3

    .line 465
    new-instance v9, Lwb3;

    .line 466
    .line 467
    invoke-static {v0}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 468
    .line 469
    .line 470
    move-result-object v15

    .line 471
    invoke-direct/range {v9 .. v15}, Lwb3;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    return-object v9
.end method

.method public final i0(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Ljb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Ljb3;

    .line 7
    .line 8
    iget v1, v0, Ljb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ljb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Ljb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Ljb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Ljb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Ljb3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    const/4 v7, 0x0

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    new-instance p2, Lm45;

    .line 53
    .line 54
    const-string v1, "keywords"

    .line 55
    .line 56
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    new-instance p1, Lm45;

    .line 60
    .line 61
    const-string v1, "type"

    .line 62
    .line 63
    const-string v3, "lyric"

    .line 64
    .line 65
    invoke-direct {p1, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    new-instance v1, Lm45;

    .line 69
    .line 70
    const-string v3, "pagesize"

    .line 71
    .line 72
    const-string v4, "10"

    .line 73
    .line 74
    invoke-direct {v1, v3, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    filled-new-array {p2, p1, v1}, [Lm45;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    iput v2, v5, Ljb3;->n:I

    .line 86
    .line 87
    const-string v2, "/search"

    .line 88
    .line 89
    const/4 v4, 0x0

    .line 90
    const/16 v6, 0xc

    .line 91
    .line 92
    move-object v1, p0

    .line 93
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    if-ne p2, v0, :cond_3

    .line 98
    .line 99
    return-object v0

    .line 100
    :cond_3
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 101
    .line 102
    if-nez p2, :cond_4

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_4
    const-string p0, "data"

    .line 106
    .line 107
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    if-nez p0, :cond_5

    .line 112
    .line 113
    goto :goto_3

    .line 114
    :cond_5
    move-object p2, p0

    .line 115
    :goto_3
    const-string p0, "lists"

    .line 116
    .line 117
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    if-nez p0, :cond_6

    .line 122
    .line 123
    const-string p0, "info"

    .line 124
    .line 125
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    if-nez p0, :cond_6

    .line 130
    .line 131
    goto :goto_4

    .line 132
    :cond_6
    const/4 p1, 0x0

    .line 133
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    if-nez p0, :cond_7

    .line 138
    .line 139
    goto :goto_4

    .line 140
    :cond_7
    const-string p1, "lyrics"

    .line 141
    .line 142
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 147
    .line 148
    .line 149
    move-result p2

    .line 150
    if-eqz p2, :cond_8

    .line 151
    .line 152
    const-string p1, "Lyrics"

    .line 153
    .line 154
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 159
    .line 160
    .line 161
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 162
    .line 163
    .line 164
    move-result p0

    .line 165
    if-nez p0, :cond_9

    .line 166
    .line 167
    return-object p1

    .line 168
    :cond_9
    :goto_4
    return-object v7
.end method

.method public final j(Ljava/lang/String;IILn81;)Ljava/lang/Object;
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    instance-of v5, v4, Lba3;

    .line 12
    .line 13
    if-eqz v5, :cond_0

    .line 14
    .line 15
    move-object v5, v4

    .line 16
    check-cast v5, Lba3;

    .line 17
    .line 18
    iget v6, v5, Lba3;->t:I

    .line 19
    .line 20
    const/high16 v7, -0x80000000

    .line 21
    .line 22
    and-int v8, v6, v7

    .line 23
    .line 24
    if-eqz v8, :cond_0

    .line 25
    .line 26
    sub-int/2addr v6, v7

    .line 27
    iput v6, v5, Lba3;->t:I

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    new-instance v5, Lba3;

    .line 31
    .line 32
    invoke-direct {v5, v0, v4}, Lba3;-><init>(Lvb3;Ln81;)V

    .line 33
    .line 34
    .line 35
    :goto_0
    iget-object v4, v5, Lba3;->r:Ljava/lang/Object;

    .line 36
    .line 37
    sget-object v6, Ly91;->i:Ly91;

    .line 38
    .line 39
    iget v7, v5, Lba3;->t:I

    .line 40
    .line 41
    const/16 v8, 0xa

    .line 42
    .line 43
    const/4 v9, 0x3

    .line 44
    const/4 v10, 0x2

    .line 45
    const/4 v11, 0x1

    .line 46
    const/4 v12, 0x0

    .line 47
    if-eqz v7, :cond_4

    .line 48
    .line 49
    if-eq v7, v11, :cond_3

    .line 50
    .line 51
    if-eq v7, v10, :cond_2

    .line 52
    .line 53
    if-ne v7, v9, :cond_1

    .line 54
    .line 55
    iget v0, v5, Lba3;->o:I

    .line 56
    .line 57
    iget-object v1, v5, Lba3;->n:Lwb3;

    .line 58
    .line 59
    iget-object v2, v5, Lba3;->m:Lvw0;

    .line 60
    .line 61
    iget-object v3, v5, Lba3;->l:Ljava/lang/String;

    .line 62
    .line 63
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    goto/16 :goto_5

    .line 67
    .line 68
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 69
    .line 70
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-object v12

    .line 74
    :cond_2
    iget v1, v5, Lba3;->q:I

    .line 75
    .line 76
    iget v2, v5, Lba3;->p:I

    .line 77
    .line 78
    iget v3, v5, Lba3;->o:I

    .line 79
    .line 80
    iget-object v7, v5, Lba3;->m:Lvw0;

    .line 81
    .line 82
    iget-object v10, v5, Lba3;->l:Ljava/lang/String;

    .line 83
    .line 84
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_3
    iget v1, v5, Lba3;->q:I

    .line 89
    .line 90
    iget v2, v5, Lba3;->p:I

    .line 91
    .line 92
    iget v3, v5, Lba3;->o:I

    .line 93
    .line 94
    iget-object v7, v5, Lba3;->l:Ljava/lang/String;

    .line 95
    .line 96
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    move-object/from16 v27, v4

    .line 100
    .line 101
    move v4, v1

    .line 102
    move-object v1, v7

    .line 103
    move-object/from16 v7, v27

    .line 104
    .line 105
    move/from16 v27, v3

    .line 106
    .line 107
    move v3, v2

    .line 108
    move/from16 v2, v27

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_4
    invoke-static {v4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    div-int v4, v2, v3

    .line 115
    .line 116
    add-int/2addr v4, v11

    .line 117
    iput-object v1, v5, Lba3;->l:Ljava/lang/String;

    .line 118
    .line 119
    iput v2, v5, Lba3;->o:I

    .line 120
    .line 121
    iput v3, v5, Lba3;->p:I

    .line 122
    .line 123
    iput v4, v5, Lba3;->q:I

    .line 124
    .line 125
    iput v11, v5, Lba3;->t:I

    .line 126
    .line 127
    invoke-virtual {v0, v1, v4, v3, v5}, Lvb3;->h(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v7

    .line 131
    if-ne v7, v6, :cond_5

    .line 132
    .line 133
    goto :goto_4

    .line 134
    :cond_5
    :goto_1
    check-cast v7, Lvw0;

    .line 135
    .line 136
    if-nez v2, :cond_7

    .line 137
    .line 138
    iput-object v1, v5, Lba3;->l:Ljava/lang/String;

    .line 139
    .line 140
    iput-object v7, v5, Lba3;->m:Lvw0;

    .line 141
    .line 142
    iput v2, v5, Lba3;->o:I

    .line 143
    .line 144
    iput v3, v5, Lba3;->p:I

    .line 145
    .line 146
    iput v4, v5, Lba3;->q:I

    .line 147
    .line 148
    iput v10, v5, Lba3;->t:I

    .line 149
    .line 150
    invoke-virtual {v0, v1, v5}, Lvb3;->i(Ljava/lang/String;Ln81;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v10

    .line 154
    if-ne v10, v6, :cond_6

    .line 155
    .line 156
    goto :goto_4

    .line 157
    :cond_6
    move-object/from16 v27, v10

    .line 158
    .line 159
    move-object v10, v1

    .line 160
    move v1, v4

    .line 161
    move-object/from16 v4, v27

    .line 162
    .line 163
    move/from16 v27, v3

    .line 164
    .line 165
    move v3, v2

    .line 166
    move/from16 v2, v27

    .line 167
    .line 168
    :goto_2
    check-cast v4, Lwb3;

    .line 169
    .line 170
    move-object/from16 v27, v10

    .line 171
    .line 172
    move v10, v1

    .line 173
    move-object v1, v4

    .line 174
    move v4, v2

    .line 175
    move v2, v3

    .line 176
    move-object/from16 v3, v27

    .line 177
    .line 178
    goto :goto_3

    .line 179
    :cond_7
    move v10, v4

    .line 180
    move v4, v3

    .line 181
    move-object v3, v1

    .line 182
    move-object v1, v12

    .line 183
    :goto_3
    if-nez v2, :cond_a

    .line 184
    .line 185
    iput-object v3, v5, Lba3;->l:Ljava/lang/String;

    .line 186
    .line 187
    iput-object v7, v5, Lba3;->m:Lvw0;

    .line 188
    .line 189
    iput-object v1, v5, Lba3;->n:Lwb3;

    .line 190
    .line 191
    iput v2, v5, Lba3;->o:I

    .line 192
    .line 193
    iput v4, v5, Lba3;->p:I

    .line 194
    .line 195
    iput v10, v5, Lba3;->q:I

    .line 196
    .line 197
    iput v9, v5, Lba3;->t:I

    .line 198
    .line 199
    const/16 v4, 0xc

    .line 200
    .line 201
    invoke-virtual {v0, v3, v11, v4, v5}, Lvb3;->g(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v4

    .line 205
    if-ne v4, v6, :cond_8

    .line 206
    .line 207
    :goto_4
    return-object v6

    .line 208
    :cond_8
    move v0, v2

    .line 209
    move-object v2, v7

    .line 210
    :goto_5
    check-cast v4, Lvw0;

    .line 211
    .line 212
    iget-object v4, v4, Lvw0;->a:Ljava/util/List;

    .line 213
    .line 214
    new-instance v5, Ljava/util/ArrayList;

    .line 215
    .line 216
    invoke-static {v4, v8}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 217
    .line 218
    .line 219
    move-result v6

    .line 220
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 221
    .line 222
    .line 223
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 224
    .line 225
    .line 226
    move-result-object v4

    .line 227
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 228
    .line 229
    .line 230
    move-result v6

    .line 231
    if-eqz v6, :cond_9

    .line 232
    .line 233
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v6

    .line 237
    check-cast v6, Ls93;

    .line 238
    .line 239
    invoke-virtual {v6}, Ls93;->a()Lbk0;

    .line 240
    .line 241
    .line 242
    move-result-object v6

    .line 243
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    .line 245
    .line 246
    goto :goto_6

    .line 247
    :cond_9
    move-object v7, v2

    .line 248
    move v2, v0

    .line 249
    :goto_7
    move-object/from16 v21, v5

    .line 250
    .line 251
    goto :goto_8

    .line 252
    :cond_a
    sget-object v5, Lby1;->i:Lby1;

    .line 253
    .line 254
    goto :goto_7

    .line 255
    :goto_8
    const-string v0, ""

    .line 256
    .line 257
    if-eqz v1, :cond_c

    .line 258
    .line 259
    iget-object v4, v1, Lwb3;->c:Ljava/lang/String;

    .line 260
    .line 261
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 262
    .line 263
    .line 264
    move-result v5

    .line 265
    if-nez v5, :cond_b

    .line 266
    .line 267
    goto :goto_9

    .line 268
    :cond_b
    move-object v4, v12

    .line 269
    :goto_9
    if-nez v4, :cond_13

    .line 270
    .line 271
    :cond_c
    invoke-interface/range {v21 .. v21}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    :cond_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 276
    .line 277
    .line 278
    move-result v5

    .line 279
    if-eqz v5, :cond_f

    .line 280
    .line 281
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v5

    .line 285
    check-cast v5, Lbk0;

    .line 286
    .line 287
    iget-object v5, v5, Lbk0;->c:Ljava/lang/String;

    .line 288
    .line 289
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 290
    .line 291
    .line 292
    move-result v6

    .line 293
    if-nez v6, :cond_e

    .line 294
    .line 295
    goto :goto_a

    .line 296
    :cond_e
    move-object v5, v12

    .line 297
    :goto_a
    if-eqz v5, :cond_d

    .line 298
    .line 299
    move-object v4, v5

    .line 300
    goto :goto_b

    .line 301
    :cond_f
    move-object v4, v12

    .line 302
    :goto_b
    if-nez v4, :cond_13

    .line 303
    .line 304
    iget-object v4, v7, Lvw0;->a:Ljava/util/List;

    .line 305
    .line 306
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 307
    .line 308
    .line 309
    move-result-object v4

    .line 310
    :cond_10
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 311
    .line 312
    .line 313
    move-result v5

    .line 314
    if-eqz v5, :cond_12

    .line 315
    .line 316
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 317
    .line 318
    .line 319
    move-result-object v5

    .line 320
    check-cast v5, Lkc3;

    .line 321
    .line 322
    iget-object v5, v5, Lkc3;->h:Ljava/lang/String;

    .line 323
    .line 324
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 325
    .line 326
    .line 327
    move-result v6

    .line 328
    if-nez v6, :cond_11

    .line 329
    .line 330
    goto :goto_c

    .line 331
    :cond_11
    move-object v5, v12

    .line 332
    :goto_c
    if-eqz v5, :cond_10

    .line 333
    .line 334
    move-object v4, v5

    .line 335
    goto :goto_d

    .line 336
    :cond_12
    move-object v4, v12

    .line 337
    :goto_d
    if-nez v4, :cond_13

    .line 338
    .line 339
    move-object v4, v0

    .line 340
    :cond_13
    if-eqz v1, :cond_14

    .line 341
    .line 342
    iget-object v5, v1, Lwb3;->b:Ljava/lang/String;

    .line 343
    .line 344
    goto :goto_e

    .line 345
    :cond_14
    move-object v5, v12

    .line 346
    :goto_e
    if-nez v5, :cond_15

    .line 347
    .line 348
    move-object v5, v0

    .line 349
    :cond_15
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 350
    .line 351
    .line 352
    move-result v6

    .line 353
    if-eqz v6, :cond_17

    .line 354
    .line 355
    invoke-static/range {v21 .. v21}, Lwx0;->Z0(Ljava/util/List;)Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v5

    .line 359
    check-cast v5, Lbk0;

    .line 360
    .line 361
    if-eqz v5, :cond_16

    .line 362
    .line 363
    iget-object v5, v5, Lbk0;->e:Ljava/lang/String;

    .line 364
    .line 365
    goto :goto_f

    .line 366
    :cond_16
    move-object v5, v12

    .line 367
    :goto_f
    if-nez v5, :cond_17

    .line 368
    .line 369
    move-object v5, v0

    .line 370
    :cond_17
    move-object/from16 v16, v5

    .line 371
    .line 372
    if-nez v2, :cond_22

    .line 373
    .line 374
    invoke-static {v3}, Lfs6;->A0(Ljava/lang/String;)Ljava/lang/Long;

    .line 375
    .line 376
    .line 377
    move-result-object v2

    .line 378
    if-eqz v2, :cond_18

    .line 379
    .line 380
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 381
    .line 382
    .line 383
    move-result-wide v2

    .line 384
    :goto_10
    move-wide v14, v2

    .line 385
    goto :goto_11

    .line 386
    :cond_18
    invoke-static {v3}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 387
    .line 388
    .line 389
    move-result-object v2

    .line 390
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v2

    .line 394
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 395
    .line 396
    .line 397
    move-result v3

    .line 398
    if-nez v3, :cond_19

    .line 399
    .line 400
    const-wide/16 v2, 0x0

    .line 401
    .line 402
    goto :goto_10

    .line 403
    :cond_19
    invoke-static {v2}, Lfs6;->A0(Ljava/lang/String;)Ljava/lang/Long;

    .line 404
    .line 405
    .line 406
    move-result-object v3

    .line 407
    if-eqz v3, :cond_1a

    .line 408
    .line 409
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 410
    .line 411
    .line 412
    move-result-wide v2

    .line 413
    goto :goto_10

    .line 414
    :cond_1a
    const-string v3, "kugou:"

    .line 415
    .line 416
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 417
    .line 418
    .line 419
    move-result-object v2

    .line 420
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 421
    .line 422
    .line 423
    move-result v2

    .line 424
    int-to-long v2, v2

    .line 425
    goto :goto_10

    .line 426
    :goto_11
    if-eqz v1, :cond_1b

    .line 427
    .line 428
    iget-object v2, v1, Lwb3;->d:Ljava/lang/String;

    .line 429
    .line 430
    goto :goto_12

    .line 431
    :cond_1b
    move-object v2, v12

    .line 432
    :goto_12
    if-nez v2, :cond_1c

    .line 433
    .line 434
    move-object/from16 v20, v0

    .line 435
    .line 436
    goto :goto_13

    .line 437
    :cond_1c
    move-object/from16 v20, v2

    .line 438
    .line 439
    :goto_13
    if-eqz v1, :cond_1e

    .line 440
    .line 441
    iget v0, v1, Lwb3;->e:I

    .line 442
    .line 443
    new-instance v2, Ljava/lang/Integer;

    .line 444
    .line 445
    invoke-direct {v2, v0}, Ljava/lang/Integer;-><init>(I)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 449
    .line 450
    .line 451
    move-result v0

    .line 452
    if-lez v0, :cond_1d

    .line 453
    .line 454
    goto :goto_14

    .line 455
    :cond_1d
    move-object v2, v12

    .line 456
    :goto_14
    if-eqz v2, :cond_1e

    .line 457
    .line 458
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 459
    .line 460
    .line 461
    move-result v0

    .line 462
    :goto_15
    move/from16 v24, v0

    .line 463
    .line 464
    goto :goto_16

    .line 465
    :cond_1e
    iget-object v0, v7, Lvw0;->d:Ljava/lang/Integer;

    .line 466
    .line 467
    if-eqz v0, :cond_1f

    .line 468
    .line 469
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 470
    .line 471
    .line 472
    move-result v0

    .line 473
    goto :goto_15

    .line 474
    :cond_1f
    const/4 v0, 0x0

    .line 475
    goto :goto_15

    .line 476
    :goto_16
    if-eqz v1, :cond_21

    .line 477
    .line 478
    iget v0, v1, Lwb3;->f:I

    .line 479
    .line 480
    new-instance v1, Ljava/lang/Integer;

    .line 481
    .line 482
    invoke-direct {v1, v0}, Ljava/lang/Integer;-><init>(I)V

    .line 483
    .line 484
    .line 485
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 486
    .line 487
    .line 488
    move-result v0

    .line 489
    if-lez v0, :cond_20

    .line 490
    .line 491
    move-object v12, v1

    .line 492
    :cond_20
    if-eqz v12, :cond_21

    .line 493
    .line 494
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 495
    .line 496
    .line 497
    move-result v0

    .line 498
    :goto_17
    move/from16 v25, v0

    .line 499
    .line 500
    goto :goto_18

    .line 501
    :cond_21
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    .line 502
    .line 503
    .line 504
    move-result v0

    .line 505
    goto :goto_17

    .line 506
    :goto_18
    new-instance v13, Llm0;

    .line 507
    .line 508
    const-wide/16 v17, 0x0

    .line 509
    .line 510
    const/16 v19, 0x0

    .line 511
    .line 512
    const/16 v22, 0x0

    .line 513
    .line 514
    const/16 v23, 0x0

    .line 515
    .line 516
    const/16 v26, 0xcc

    .line 517
    .line 518
    invoke-direct/range {v13 .. v26}, Llm0;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Lfn3;Ljava/lang/String;III)V

    .line 519
    .line 520
    .line 521
    move-object v12, v13

    .line 522
    :cond_22
    move-object/from16 v5, v16

    .line 523
    .line 524
    iget-object v0, v7, Lvw0;->a:Ljava/util/List;

    .line 525
    .line 526
    new-instance v1, Ljava/util/ArrayList;

    .line 527
    .line 528
    invoke-static {v0, v8}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 529
    .line 530
    .line 531
    move-result v2

    .line 532
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 533
    .line 534
    .line 535
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 540
    .line 541
    .line 542
    move-result v2

    .line 543
    if-eqz v2, :cond_23

    .line 544
    .line 545
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 546
    .line 547
    .line 548
    move-result-object v2

    .line 549
    check-cast v2, Lkc3;

    .line 550
    .line 551
    invoke-virtual {v2}, Lkc3;->c()Lnk6;

    .line 552
    .line 553
    .line 554
    move-result-object v2

    .line 555
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 556
    .line 557
    .line 558
    goto :goto_19

    .line 559
    :cond_23
    iget v0, v7, Lvw0;->b:I

    .line 560
    .line 561
    iget-boolean v2, v7, Lvw0;->c:Z

    .line 562
    .line 563
    iget-object v3, v7, Lvw0;->d:Ljava/lang/Integer;

    .line 564
    .line 565
    new-instance v6, Lvw0;

    .line 566
    .line 567
    invoke-direct {v6, v1, v0, v2, v3}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 568
    .line 569
    .line 570
    new-instance v0, Lsq0;

    .line 571
    .line 572
    invoke-direct {v0, v5, v4, v6, v12}, Lsq0;-><init>(Ljava/lang/String;Ljava/lang/String;Lvw0;Llm0;)V

    .line 573
    .line 574
    .line 575
    return-object v0
.end method

.method public final j0(Ljava/lang/String;IILn81;)Ljava/io/Serializable;
    .locals 7

    .line 1
    instance-of v0, p4, Lkb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lkb3;

    .line 7
    .line 8
    iget v1, v0, Lkb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lkb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lkb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lkb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lkb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lkb3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    move-object v1, p0

    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    return-object p0

    .line 50
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    new-instance p4, Lm45;

    .line 54
    .line 55
    const-string v1, "keywords"

    .line 56
    .line 57
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    new-instance p2, Lm45;

    .line 65
    .line 66
    const-string v1, "page"

    .line 67
    .line 68
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    new-instance p3, Lm45;

    .line 76
    .line 77
    const-string v1, "pagesize"

    .line 78
    .line 79
    invoke-direct {p3, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    new-instance p1, Lm45;

    .line 83
    .line 84
    const-string v1, "type"

    .line 85
    .line 86
    const-string v3, "lyric"

    .line 87
    .line 88
    invoke-direct {p1, v1, v3}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    filled-new-array {p4, p2, p3, p1}, [Lm45;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    iput v2, v5, Lkb3;->n:I

    .line 100
    .line 101
    const-string v2, "/search"

    .line 102
    .line 103
    const/4 v4, 0x0

    .line 104
    const/16 v6, 0xc

    .line 105
    .line 106
    move-object v1, p0

    .line 107
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object p4

    .line 111
    if-ne p4, v0, :cond_3

    .line 112
    .line 113
    return-object v0

    .line 114
    :cond_3
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 115
    .line 116
    if-nez p4, :cond_4

    .line 117
    .line 118
    sget-object p0, Lby1;->i:Lby1;

    .line 119
    .line 120
    return-object p0

    .line 121
    :cond_4
    const-string p0, "songs"

    .line 122
    .line 123
    const-string p1, "info"

    .line 124
    .line 125
    const-string p2, "lists"

    .line 126
    .line 127
    filled-new-array {p2, p0, p1}, [Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-static {p4, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-virtual {v1, p0}, Lvb3;->v0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    check-cast p0, Ljava/io/Serializable;

    .line 140
    .line 141
    return-object p0
.end method

.method public final k0(Ljava/lang/String;IIZLn81;)Ljava/io/Serializable;
    .locals 6

    .line 1
    instance-of v0, p5, Llb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Llb3;

    .line 7
    .line 8
    iget v1, v0, Llb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Llb3;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Llb3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p5}, Llb3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p5, v0, Llb3;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Llb3;->n:I

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, 0x1

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    if-ne v2, v4, :cond_1

    .line 36
    .line 37
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 42
    .line 43
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-object v3

    .line 47
    :cond_2
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    new-instance p5, Lm45;

    .line 51
    .line 52
    const-string v2, "keywords"

    .line 53
    .line 54
    invoke-direct {p5, v2, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    new-instance p2, Lm45;

    .line 62
    .line 63
    const-string v2, "page"

    .line 64
    .line 65
    invoke-direct {p2, v2, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    new-instance p3, Lm45;

    .line 73
    .line 74
    const-string v2, "pagesize"

    .line 75
    .line 76
    invoke-direct {p3, v2, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    new-instance p1, Lm45;

    .line 80
    .line 81
    const-string v2, "type"

    .line 82
    .line 83
    const-string v5, "song"

    .line 84
    .line 85
    invoke-direct {p1, v2, v5}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    filled-new-array {p5, p2, p3, p1}, [Lm45;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 93
    .line 94
    .line 95
    move-result-object p2

    .line 96
    iput v4, v0, Llb3;->n:I

    .line 97
    .line 98
    const-string p1, "/search"

    .line 99
    .line 100
    const/16 p5, 0x8

    .line 101
    .line 102
    move p3, p4

    .line 103
    move-object p4, v0

    .line 104
    invoke-static/range {p0 .. p5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p5

    .line 108
    if-ne p5, v1, :cond_3

    .line 109
    .line 110
    return-object v1

    .line 111
    :cond_3
    :goto_1
    check-cast p5, Lorg/json/JSONObject;

    .line 112
    .line 113
    if-nez p5, :cond_4

    .line 114
    .line 115
    goto :goto_3

    .line 116
    :cond_4
    const-string p1, "data"

    .line 117
    .line 118
    invoke-virtual {p5, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    if-nez p1, :cond_5

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_5
    move-object p5, p1

    .line 126
    :goto_2
    const-string p1, "lists"

    .line 127
    .line 128
    invoke-virtual {p5, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    if-nez p1, :cond_6

    .line 133
    .line 134
    const-string p1, "songs"

    .line 135
    .line 136
    invoke-virtual {p5, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    if-nez p1, :cond_6

    .line 141
    .line 142
    const-string p1, "info"

    .line 143
    .line 144
    invoke-virtual {p5, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    if-nez p1, :cond_6

    .line 149
    .line 150
    :goto_3
    sget-object p0, Lby1;->i:Lby1;

    .line 151
    .line 152
    return-object p0

    .line 153
    :cond_6
    const/4 p2, 0x0

    .line 154
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 155
    .line 156
    .line 157
    move-result p3

    .line 158
    invoke-static {p2, p3}, Lul2;->X0(II)La43;

    .line 159
    .line 160
    .line 161
    move-result-object p2

    .line 162
    new-instance p3, Ljava/util/ArrayList;

    .line 163
    .line 164
    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 165
    .line 166
    .line 167
    invoke-virtual {p2}, Ly33;->iterator()Ljava/util/Iterator;

    .line 168
    .line 169
    .line 170
    move-result-object p2

    .line 171
    :cond_7
    :goto_4
    move-object p4, p2

    .line 172
    check-cast p4, Lz33;

    .line 173
    .line 174
    iget-boolean p5, p4, Lz33;->k:Z

    .line 175
    .line 176
    if-eqz p5, :cond_9

    .line 177
    .line 178
    invoke-virtual {p4}, Lz33;->nextInt()I

    .line 179
    .line 180
    .line 181
    move-result p4

    .line 182
    invoke-virtual {p1, p4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 183
    .line 184
    .line 185
    move-result-object p4

    .line 186
    if-nez p4, :cond_8

    .line 187
    .line 188
    move-object p4, v3

    .line 189
    goto :goto_5

    .line 190
    :cond_8
    invoke-virtual {p0, p4}, Lvb3;->Q(Lorg/json/JSONObject;)Lkc3;

    .line 191
    .line 192
    .line 193
    move-result-object p4

    .line 194
    :goto_5
    if-eqz p4, :cond_7

    .line 195
    .line 196
    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    .line 198
    .line 199
    goto :goto_4

    .line 200
    :cond_9
    return-object p3
.end method

.method public final l()Ljava/lang/String;
.locals 7
    move-object/from16 v6, p0
    invoke-static/range {v6 .. v6}, Laurabuyfix/KugouSessionKeeper;->onServerStartCheck(Ljava/lang/Object;)V

    .line 1
    const-string v0, "\u9177\u72d7\u672c\u5730\u670d\u52a1\u5df2\u542f\u52a8\uff0c\u7aef\u53e3 "

    .line 2
    .line 3
    iget v1, p0, Lvb3;->d:I

    .line 4
    .line 5
    if-lez v1, :cond_0

    .line 6
    .line 7
    goto/16 :goto_5

    .line 8
    .line 9
    :cond_0
    iget-boolean v1, p0, Lvb3;->e:Z

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    :goto_0
    move v1, v2

    .line 15
    goto/16 :goto_5

    .line 16
    .line 17
    :cond_1
    monitor-enter p0

    .line 18
    :try_start_0
    iget v1, p0, Lvb3;->d:I

    .line 19
    .line 20
    if-lez v1, :cond_2

    .line 21
    .line 22
    iget v1, p0, Lvb3;->d:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    :goto_1
    monitor-exit p0

    .line 25
    goto :goto_5

    .line 26
    :catchall_0
    move-exception v0

    .line 27
    goto/16 :goto_7

    .line 28
    .line 29
    :cond_2
    :try_start_1
    iget-boolean v1, p0, Lvb3;->e:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    .line 31
    if-eqz v1, :cond_3

    .line 32
    .line 33
    :goto_2
    monitor-exit p0

    .line 34
    goto :goto_0

    .line 35
    :cond_3
    :try_start_2
    sget-boolean v1, Lcom/md3music/premium/KugouApiService;->a:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 36
    .line 37
    const/4 v3, 0x1

    .line 38
    if-eqz v1, :cond_4

    .line 39
    .line 40
    goto :goto_3

    .line 41
    :cond_4
    :try_start_3
    const-string v1, "kugou_server"

    .line 42
    .line 43
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    sput-boolean v3, Lcom/md3music/premium/KugouApiService;->a:Z
    :try_end_3
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 47
    .line 48
    :goto_3
    :try_start_4
    new-instance v1, Ljava/io/File;

    .line 49
    .line 50
    iget-object v4, p0, Lvb3;->a:Lbtm/m/auraplayer/AuraApplication;

    .line 51
    .line 52
    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    const-string v5, "kugou-server"

    .line 57
    .line 58
    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 62
    .line 63
    .line 64
    :try_start_5
    iget-object v4, p0, Lvb3;->c:Lcom/md3music/premium/KugouApiService;

    .line 65
    .line 66
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v4, v2, v1}, Lcom/md3music/premium/KugouApiService;->nativeStartNode(ILjava/lang/String;)I

    .line 74
    .line 75
    .line 76
    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 77
    goto :goto_4

    .line 78
    :catchall_1
    move-exception v1

    .line 79
    :try_start_6
    const-string v4, "AuraKugou"

    .line 80
    .line 81
    const-string v5, "\u9177\u72d7\u672c\u5730\u670d\u52a1\u542f\u52a8\u5f02\u5e38"

    .line 82
    .line 83
    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    .line 85
    .line 86
    move v1, v2

    .line 87
    :goto_4
    if-gtz v1, :cond_5

    .line 88
    .line 89
    iput-boolean v3, p0, Lvb3;->e:Z

    .line 90
    .line 91
    const-string v0, "AuraKugou"

    .line 92
    .line 93
    const-string v1, "\u9177\u72d7\u672c\u5730\u670d\u52a1\u542f\u52a8\u5931\u8d25"

    .line 94
    .line 95
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_5
    iput v1, p0, Lvb3;->d:I

    .line 100
    .line 101
    const-string v2, "AuraKugou"

    .line 102
    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    .line 104
    .line 105
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    goto :goto_1

    .line 119
    :catch_0
    move-exception v0

    .line 120
    const-string v1, "KugouApiService"

    .line 121
    .line 122
    const-string v4, "libkugou_server \u52a0\u8f7d\u5931\u8d25"

    .line 123
    .line 124
    invoke-static {v1, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    .line 126
    .line 127
    iput-boolean v3, p0, Lvb3;->e:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 128
    .line 129
    goto :goto_2

    .line 130
    :goto_5
    if-lez v1, :cond_6

    .line 131
    .line 132
    const-string p0, "http://127.0.0.1:"

    .line 133
    .line 134
    invoke-static {v1, p0}, Ltj4;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    goto :goto_6

    .line 139
    :cond_6
    const/4 p0, 0x0

    .line 140
    :goto_6
    return-object p0

    .line 141
    :goto_7
    monitor-exit p0

    .line 142
    throw v0
.end method

.method public final l0(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Lmb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lmb3;

    .line 7
    .line 8
    iget v1, v0, Lmb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lmb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lmb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lmb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lmb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lmb3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result p2

    .line 56
    if-eqz p2, :cond_3

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :cond_3
    const-string p2, "keywords"

    .line 60
    .line 61
    invoke-static {p2, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    iput v2, v5, Lmb3;->n:I

    .line 69
    .line 70
    const-string v2, "/search/suggest"

    .line 71
    .line 72
    const/4 v4, 0x0

    .line 73
    const/16 v6, 0xc

    .line 74
    .line 75
    move-object v1, p0

    .line 76
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    if-ne p2, v0, :cond_4

    .line 81
    .line 82
    return-object v0

    .line 83
    :cond_4
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 84
    .line 85
    if-nez p2, :cond_5

    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_5
    const-string p0, "data"

    .line 89
    .line 90
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    if-nez p0, :cond_6

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_6
    move-object p2, p0

    .line 98
    :goto_3
    const-string p0, "MusicTip"

    .line 99
    .line 100
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    if-nez p0, :cond_7

    .line 105
    .line 106
    const-string p0, "musictip"

    .line 107
    .line 108
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    if-nez p0, :cond_7

    .line 113
    .line 114
    const-string p0, "list"

    .line 115
    .line 116
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    if-nez p0, :cond_7

    .line 121
    .line 122
    const-string p0, "suggest"

    .line 123
    .line 124
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    if-nez p0, :cond_7

    .line 129
    .line 130
    :goto_4
    sget-object p0, Lby1;->i:Lby1;

    .line 131
    .line 132
    return-object p0

    .line 133
    :cond_7
    const/4 p1, 0x0

    .line 134
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 135
    .line 136
    .line 137
    move-result p2

    .line 138
    invoke-static {p1, p2}, Lul2;->X0(II)La43;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    new-instance p2, Ljava/util/ArrayList;

    .line 143
    .line 144
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {p1}, Ly33;->iterator()Ljava/util/Iterator;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    :cond_8
    :goto_5
    move-object v0, p1

    .line 152
    check-cast v0, Lz33;

    .line 153
    .line 154
    iget-boolean v1, v0, Lz33;->k:Z

    .line 155
    .line 156
    if-eqz v1, :cond_a

    .line 157
    .line 158
    invoke-virtual {v0}, Lz33;->nextInt()I

    .line 159
    .line 160
    .line 161
    move-result v0

    .line 162
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    if-nez v0, :cond_9

    .line 167
    .line 168
    move-object v0, v7

    .line 169
    goto :goto_6

    .line 170
    :cond_9
    const-string v1, "songname"

    .line 171
    .line 172
    const-string v2, "hint"

    .line 173
    .line 174
    const-string v3, "keyword"

    .line 175
    .line 176
    const-string v4, "Keyword"

    .line 177
    .line 178
    const-string v5, "name"

    .line 179
    .line 180
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    invoke-static {v0, v1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    :goto_6
    if-eqz v0, :cond_8

    .line 189
    .line 190
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    .line 192
    .line 193
    goto :goto_5

    .line 194
    :cond_a
    invoke-static {p2}, Lwx0;->S0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    const/16 p1, 0x8

    .line 199
    .line 200
    invoke-static {p0, p1}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    return-object p0
.end method

.method public final m(Ljava/lang/String;IIZLn81;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p5, Lca3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Lca3;

    .line 7
    .line 8
    iget v1, v0, Lca3;->p:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lca3;->p:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lca3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p5}, Lca3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p5, v5, Lca3;->n:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lca3;->p:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    iget p3, v5, Lca3;->m:I

    .line 39
    .line 40
    iget p2, v5, Lca3;->l:I

    .line 41
    .line 42
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    move-object v1, p0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    return-object p0

    .line 54
    :cond_2
    invoke-static {p5}, Lul2;->O0(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 58
    .line 59
    .line 60
    move-result p5

    .line 61
    if-eqz p5, :cond_3

    .line 62
    .line 63
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :cond_3
    new-instance p5, Lm45;

    .line 69
    .line 70
    const-string v1, "rankid"

    .line 71
    .line 72
    invoke-direct {p5, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    new-instance v1, Lm45;

    .line 80
    .line 81
    const-string v3, "page"

    .line 82
    .line 83
    invoke-direct {v1, v3, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    new-instance v3, Lm45;

    .line 91
    .line 92
    const-string v4, "pagesize"

    .line 93
    .line 94
    invoke-direct {v3, v4, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    filled-new-array {p5, v1, v3}, [Lm45;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    iput p2, v5, Lca3;->l:I

    .line 106
    .line 107
    iput p3, v5, Lca3;->m:I

    .line 108
    .line 109
    iput v2, v5, Lca3;->p:I

    .line 110
    .line 111
    const-string v2, "/rank/audio"

    .line 112
    .line 113
    const/16 v6, 0x8

    .line 114
    .line 115
    move-object v1, p0

    .line 116
    move v4, p4

    .line 117
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p5

    .line 121
    if-ne p5, v0, :cond_4

    .line 122
    .line 123
    return-object v0

    .line 124
    :cond_4
    :goto_2
    check-cast p5, Lorg/json/JSONObject;

    .line 125
    .line 126
    if-nez p5, :cond_5

    .line 127
    .line 128
    invoke-static {p2, p3}, Lvb3;->v(II)Lvw0;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    return-object p0

    .line 133
    :cond_5
    invoke-virtual {v1, p5, p2, p3}, Lvb3;->o0(Lorg/json/JSONObject;II)Lvw0;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    return-object p0
.end method

.method public final m0(Ljava/lang/String;Ln81;)Ljava/io/Serializable;
    .locals 8

    .line 1
    instance-of v0, p2, Lnb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lnb3;

    .line 7
    .line 8
    iget v1, v0, Lnb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lnb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lnb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lnb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lnb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lnb3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v7, :cond_1

    .line 37
    .line 38
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_2

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 61
    .line 62
    .line 63
    move-result p2

    .line 64
    const/16 v1, 0xb

    .line 65
    .line 66
    if-eq p2, v1, :cond_3

    .line 67
    .line 68
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 69
    .line 70
    new-instance p1, Lm45;

    .line 71
    .line 72
    const-string p2, "\u8bf7\u8f93\u516511\u4f4d\u624b\u673a\u53f7"

    .line 73
    .line 74
    invoke-direct {p1, p0, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    return-object p1

    .line 78
    :cond_3
    const-string p2, "mobile"

    .line 79
    .line 80
    invoke-static {p2, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    iput v7, v5, Lnb3;->n:I

    .line 88
    .line 89
    const-string v2, "/captcha/sent"

    .line 90
    .line 91
    const/4 v4, 0x1

    .line 92
    const/16 v6, 0x8

    .line 93
    .line 94
    move-object v1, p0

    .line 95
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    if-ne p2, v0, :cond_4

    .line 100
    .line 101
    return-object v0

    .line 102
    :cond_4
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 103
    .line 104
    if-nez p2, :cond_5

    .line 105
    .line 106
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 107
    .line 108
    new-instance p1, Lm45;

    .line 109
    .line 110
    const-string p2, "\u53d1\u9001\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    .line 111
    .line 112
    invoke-direct {p1, p0, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    return-object p1

    .line 116
    :cond_5
    const-string p0, "status"

    .line 117
    .line 118
    const/4 p1, 0x0

    .line 119
    invoke-virtual {p2, p0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 120
    .line 121
    .line 122
    move-result p0

    .line 123
    if-ne p0, v7, :cond_6

    .line 124
    .line 125
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 126
    .line 127
    new-instance p1, Lm45;

    .line 128
    .line 129
    const-string p2, "\u9a8c\u8bc1\u7801\u5df2\u53d1\u9001"

    .line 130
    .line 131
    invoke-direct {p1, p0, p2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    return-object p1

    .line 135
    :cond_6
    const-string p0, "message"

    .line 136
    .line 137
    const-string p1, "msg"

    .line 138
    .line 139
    const-string v0, "error_msg"

    .line 140
    .line 141
    filled-new-array {v0, p0, p1}, [Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-static {p2, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    if-nez p0, :cond_7

    .line 150
    .line 151
    const-string p0, ""

    .line 152
    .line 153
    :cond_7
    invoke-static {p0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    if-eqz p1, :cond_8

    .line 158
    .line 159
    const-string p0, "\u53d1\u9001\u9a8c\u8bc1\u7801\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 160
    .line 161
    :cond_8
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 162
    .line 163
    new-instance p2, Lm45;

    .line 164
    .line 165
    invoke-direct {p2, p1, p0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    return-object p2
.end method

.method public final n(ZLn81;)Ljava/io/Serializable;
    .locals 20

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    instance-of v1, v0, Lda3;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lda3;

    .line 9
    .line 10
    iget v2, v1, Lda3;->n:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Lda3;->n:I

    .line 20
    .line 21
    move-object/from16 v2, p0

    .line 22
    .line 23
    :goto_0
    move-object v6, v1

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    new-instance v1, Lda3;

    .line 26
    .line 27
    move-object/from16 v2, p0

    .line 28
    .line 29
    invoke-direct {v1, v2, v0}, Lda3;-><init>(Lvb3;Ln81;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :goto_1
    iget-object v0, v6, Lda3;->l:Ljava/lang/Object;

    .line 34
    .line 35
    sget-object v1, Ly91;->i:Ly91;

    .line 36
    .line 37
    iget v3, v6, Lda3;->n:I

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    const/4 v4, 0x1

    .line 41
    if-eqz v3, :cond_2

    .line 42
    .line 43
    if-ne v3, v4, :cond_1

    .line 44
    .line 45
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v8

    .line 55
    :cond_2
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    const-string v0, "withsong"

    .line 59
    .line 60
    const-string v3, "1"

    .line 61
    .line 62
    invoke-static {v0, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    iput v4, v6, Lda3;->n:I

    .line 70
    .line 71
    const-string v3, "/rank/list"

    .line 72
    .line 73
    const/16 v7, 0x8

    .line 74
    .line 75
    move/from16 v5, p1

    .line 76
    .line 77
    move-object v4, v0

    .line 78
    invoke-static/range {v2 .. v7}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    if-ne v0, v1, :cond_3

    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_3
    :goto_2
    check-cast v0, Lorg/json/JSONObject;

    .line 86
    .line 87
    sget-object v1, Lby1;->i:Lby1;

    .line 88
    .line 89
    if-nez v0, :cond_4

    .line 90
    .line 91
    goto :goto_3

    .line 92
    :cond_4
    const-string v2, "info"

    .line 93
    .line 94
    const-string v3, "ranks"

    .line 95
    .line 96
    const-string v4, "list"

    .line 97
    .line 98
    filled-new-array {v2, v4, v3}, [Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    invoke-static {v0, v2}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    if-nez v0, :cond_5

    .line 107
    .line 108
    :goto_3
    return-object v1

    .line 109
    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    const/4 v3, 0x0

    .line 114
    invoke-static {v3, v2}, Lul2;->X0(II)La43;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    new-instance v5, Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v2}, Ly33;->iterator()Ljava/util/Iterator;

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    :goto_4
    move-object v6, v2

    .line 128
    check-cast v6, Lz33;

    .line 129
    .line 130
    iget-boolean v7, v6, Lz33;->k:Z

    .line 131
    .line 132
    if-eqz v7, :cond_15

    .line 133
    .line 134
    invoke-virtual {v6}, Lz33;->nextInt()I

    .line 135
    .line 136
    .line 137
    move-result v6

    .line 138
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    if-nez v6, :cond_6

    .line 143
    .line 144
    :goto_5
    move-object/from16 p1, v0

    .line 145
    .line 146
    move-object/from16 v16, v1

    .line 147
    .line 148
    move-object/from16 v17, v2

    .line 149
    .line 150
    move-object/from16 v18, v4

    .line 151
    .line 152
    move-object v9, v8

    .line 153
    goto/16 :goto_c

    .line 154
    .line 155
    :cond_6
    const-string v7, "rank_id"

    .line 156
    .line 157
    const-string v9, "classify"

    .line 158
    .line 159
    const-string v10, "rankid"

    .line 160
    .line 161
    const-string v11, "id"

    .line 162
    .line 163
    filled-new-array {v10, v11, v7, v9}, [Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v7

    .line 167
    invoke-static {v6, v7}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v11

    .line 171
    if-nez v11, :cond_7

    .line 172
    .line 173
    goto :goto_5

    .line 174
    :cond_7
    const-string v7, "rankname"

    .line 175
    .line 176
    const-string v9, "title"

    .line 177
    .line 178
    const-string v10, "name"

    .line 179
    .line 180
    filled-new-array {v7, v10, v9}, [Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v7

    .line 184
    invoke-static {v6, v7}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v7

    .line 188
    const-string v9, ""

    .line 189
    .line 190
    if-nez v7, :cond_8

    .line 191
    .line 192
    move-object v7, v9

    .line 193
    :cond_8
    invoke-static {v7}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v7

    .line 197
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 198
    .line 199
    .line 200
    move-result v12

    .line 201
    if-eqz v12, :cond_9

    .line 202
    .line 203
    const-string v7, "\u6392\u884c\u699c"

    .line 204
    .line 205
    :cond_9
    move-object v12, v7

    .line 206
    const-string v18, "ImgUrl"

    .line 207
    .line 208
    const-string v19, "icon"

    .line 209
    .line 210
    const-string v13, "imgurl"

    .line 211
    .line 212
    const-string v14, "img_9"

    .line 213
    .line 214
    const-string v15, "banner_9"

    .line 215
    .line 216
    const-string v16, "bannerurl"

    .line 217
    .line 218
    const-string v17, "cover_url"

    .line 219
    .line 220
    filled-new-array/range {v13 .. v19}, [Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v7

    .line 224
    invoke-static {v6, v7}, Ldm2;->O(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v13

    .line 228
    const-string v7, "songlist"

    .line 229
    .line 230
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 231
    .line 232
    .line 233
    move-result-object v7

    .line 234
    if-nez v7, :cond_a

    .line 235
    .line 236
    const-string v7, "songs"

    .line 237
    .line 238
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 239
    .line 240
    .line 241
    move-result-object v7

    .line 242
    if-nez v7, :cond_a

    .line 243
    .line 244
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 245
    .line 246
    .line 247
    move-result-object v7

    .line 248
    :cond_a
    if-eqz v7, :cond_11

    .line 249
    .line 250
    const/4 v14, 0x3

    .line 251
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    .line 252
    .line 253
    .line 254
    move-result v15

    .line 255
    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    .line 256
    .line 257
    .line 258
    move-result v14

    .line 259
    invoke-static {v3, v14}, Lul2;->X0(II)La43;

    .line 260
    .line 261
    .line 262
    move-result-object v14

    .line 263
    new-instance v15, Ljava/util/ArrayList;

    .line 264
    .line 265
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 266
    .line 267
    .line 268
    invoke-virtual {v14}, Ly33;->iterator()Ljava/util/Iterator;

    .line 269
    .line 270
    .line 271
    move-result-object v14

    .line 272
    :goto_6
    move-object v3, v14

    .line 273
    check-cast v3, Lz33;

    .line 274
    .line 275
    iget-boolean v8, v3, Lz33;->k:Z

    .line 276
    .line 277
    if-eqz v8, :cond_10

    .line 278
    .line 279
    invoke-virtual {v3}, Lz33;->nextInt()I

    .line 280
    .line 281
    .line 282
    move-result v3

    .line 283
    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 284
    .line 285
    .line 286
    move-result-object v3

    .line 287
    if-nez v3, :cond_b

    .line 288
    .line 289
    move-object/from16 p1, v0

    .line 290
    .line 291
    move-object/from16 v16, v1

    .line 292
    .line 293
    :goto_7
    move-object/from16 v17, v2

    .line 294
    .line 295
    move-object/from16 v18, v4

    .line 296
    .line 297
    const/4 v2, 0x0

    .line 298
    goto :goto_8

    .line 299
    :cond_b
    const-string v8, "SongName"

    .line 300
    .line 301
    move-object/from16 p1, v0

    .line 302
    .line 303
    const-string v0, "filename"

    .line 304
    .line 305
    move-object/from16 v16, v1

    .line 306
    .line 307
    const-string v1, "songname"

    .line 308
    .line 309
    filled-new-array {v1, v8, v0, v10}, [Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    invoke-static {v3, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v0

    .line 317
    if-nez v0, :cond_c

    .line 318
    .line 319
    move-object v0, v9

    .line 320
    :cond_c
    invoke-static {v0}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    move-result-object v0

    .line 324
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 325
    .line 326
    .line 327
    move-result v1

    .line 328
    if-eqz v1, :cond_d

    .line 329
    .line 330
    goto :goto_7

    .line 331
    :cond_d
    const-string v1, "SingerName"

    .line 332
    .line 333
    const-string v8, "artist_name"

    .line 334
    .line 335
    move-object/from16 v17, v2

    .line 336
    .line 337
    const-string v2, "singername"

    .line 338
    .line 339
    move-object/from16 v18, v4

    .line 340
    .line 341
    const-string v4, "author_name"

    .line 342
    .line 343
    filled-new-array {v2, v4, v1, v8}, [Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object v1

    .line 347
    invoke-static {v3, v1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object v1

    .line 351
    if-nez v1, :cond_e

    .line 352
    .line 353
    move-object v1, v9

    .line 354
    :cond_e
    invoke-static {v1}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    new-instance v2, Loq4;

    .line 359
    .line 360
    invoke-direct {v2, v0, v1}, Loq4;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    :goto_8
    if-eqz v2, :cond_f

    .line 364
    .line 365
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 366
    .line 367
    .line 368
    :cond_f
    move-object/from16 v0, p1

    .line 369
    .line 370
    move-object/from16 v1, v16

    .line 371
    .line 372
    move-object/from16 v2, v17

    .line 373
    .line 374
    move-object/from16 v4, v18

    .line 375
    .line 376
    const/4 v8, 0x0

    .line 377
    goto :goto_6

    .line 378
    :cond_10
    :goto_9
    move-object/from16 p1, v0

    .line 379
    .line 380
    move-object/from16 v16, v1

    .line 381
    .line 382
    move-object/from16 v17, v2

    .line 383
    .line 384
    move-object/from16 v18, v4

    .line 385
    .line 386
    goto :goto_a

    .line 387
    :cond_11
    const/4 v15, 0x0

    .line 388
    goto :goto_9

    .line 389
    :goto_a
    if-nez v15, :cond_12

    .line 390
    .line 391
    move-object/from16 v15, v16

    .line 392
    .line 393
    :cond_12
    move-object v0, v9

    .line 394
    new-instance v9, Lxb3;

    .line 395
    .line 396
    const-string v1, "song_count"

    .line 397
    .line 398
    const-string v2, "total"

    .line 399
    .line 400
    const-string v3, "songcount"

    .line 401
    .line 402
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v1

    .line 406
    invoke-static {v6, v1}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 407
    .line 408
    .line 409
    move-result-wide v1

    .line 410
    long-to-int v10, v1

    .line 411
    const-string v1, "update_frequency"

    .line 412
    .line 413
    const-string v2, "rank_cid"

    .line 414
    .line 415
    const-string v3, "update_tips"

    .line 416
    .line 417
    const-string v4, "updateTips"

    .line 418
    .line 419
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    invoke-static {v6, v1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object v1

    .line 427
    if-nez v1, :cond_13

    .line 428
    .line 429
    move-object v14, v0

    .line 430
    goto :goto_b

    .line 431
    :cond_13
    move-object v14, v1

    .line 432
    :goto_b
    invoke-direct/range {v9 .. v15}, Lxb3;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 433
    .line 434
    .line 435
    :goto_c
    if-eqz v9, :cond_14

    .line 436
    .line 437
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 438
    .line 439
    .line 440
    :cond_14
    move-object/from16 v0, p1

    .line 441
    .line 442
    move-object/from16 v1, v16

    .line 443
    .line 444
    move-object/from16 v2, v17

    .line 445
    .line 446
    move-object/from16 v4, v18

    .line 447
    .line 448
    const/4 v3, 0x0

    .line 449
    const/4 v8, 0x0

    .line 450
    goto/16 :goto_4

    .line 451
    .line 452
    :cond_15
    new-instance v0, Ljava/util/HashSet;

    .line 453
    .line 454
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 455
    .line 456
    .line 457
    new-instance v1, Ljava/util/ArrayList;

    .line 458
    .line 459
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 460
    .line 461
    .line 462
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 463
    .line 464
    .line 465
    move-result v2

    .line 466
    const/4 v3, 0x0

    .line 467
    :cond_16
    :goto_d
    if-ge v3, v2, :cond_17

    .line 468
    .line 469
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 470
    .line 471
    .line 472
    move-result-object v4

    .line 473
    add-int/lit8 v3, v3, 0x1

    .line 474
    .line 475
    move-object v6, v4

    .line 476
    check-cast v6, Lxb3;

    .line 477
    .line 478
    iget-object v6, v6, Lxb3;->a:Ljava/lang/String;

    .line 479
    .line 480
    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 481
    .line 482
    .line 483
    move-result v6

    .line 484
    if-eqz v6, :cond_16

    .line 485
    .line 486
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    goto :goto_d

    .line 490
    :cond_17
    return-object v1
.end method

.method public final n0(Ln81;)Ljava/io/Serializable;
    .locals 9

    .line 1
    instance-of v0, p1, Lob3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lob3;

    .line 7
    .line 8
    iget v1, v0, Lob3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lob3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lob3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p1}, Lob3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p1, v5, Lob3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lob3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 44
    .line 45
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-object v7

    .line 49
    :cond_2
    invoke-static {p1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iput v2, v5, Lob3;->n:I

    .line 53
    .line 54
    const-string v2, "/youth/month/vip/record"

    .line 55
    .line 56
    const/4 v3, 0x0

    .line 57
    const/4 v4, 0x0

    .line 58
    const/16 v6, 0xe

    .line 59
    .line 60
    move-object v1, p0

    .line 61
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    if-ne p1, v0, :cond_3

    .line 66
    .line 67
    return-object v0

    .line 68
    :cond_3
    :goto_2
    check-cast p1, Lorg/json/JSONObject;

    .line 69
    .line 70
    if-nez p1, :cond_4

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_4
    const-string p0, "data"

    .line 74
    .line 75
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    if-nez p0, :cond_5

    .line 80
    .line 81
    move-object p0, p1

    .line 82
    :cond_5
    const-string v0, "list"

    .line 83
    .line 84
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    if-nez v1, :cond_6

    .line 89
    .line 90
    const-string v1, "record_list"

    .line 91
    .line 92
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    if-nez v1, :cond_6

    .line 97
    .line 98
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    if-nez v1, :cond_6

    .line 103
    .line 104
    :goto_3
    sget-object p0, Lgy1;->i:Lgy1;

    .line 105
    .line 106
    return-object p0

    .line 107
    :cond_6
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    new-instance p1, Ljava/util/LinkedHashSet;

    .line 112
    .line 113
    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 117
    .line 118
    .line 119
    move-result v2

    .line 120
    const/4 v0, 0x0

    .line 121
    move v3, v0

    .line 122
    :goto_4
    if-ge v3, v2, :cond_d

    .line 123
    .line 124
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    if-nez v0, :cond_7

    .line 129
    .line 130
    goto :goto_6

    .line 131
    :cond_7
    const-string v4, "vip_type"

    .line 132
    .line 133
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v4

    .line 137
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    invoke-static {v4}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 141
    .line 142
    .line 143
    move-result v5

    .line 144
    if-nez v5, :cond_8

    .line 145
    .line 146
    const-string v5, "svip"

    .line 147
    .line 148
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result v4

    .line 152
    if-eqz v4, :cond_c

    .line 153
    .line 154
    :cond_8
    const-string v4, "date"

    .line 155
    .line 156
    const-string v5, "receive_time"

    .line 157
    .line 158
    const-string v6, "day"

    .line 159
    .line 160
    const-string v8, "receive_day"

    .line 161
    .line 162
    filled-new-array {v6, v8, v4, v5}, [Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v4

    .line 166
    invoke-static {v0, v4}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    if-nez v0, :cond_9

    .line 171
    .line 172
    const-string v0, ""

    .line 173
    .line 174
    :cond_9
    const/16 v4, 0xa

    .line 175
    .line 176
    :try_start_0
    invoke-static {v4, v0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    invoke-static {v0}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    .line 181
    .line 182
    .line 183
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    goto :goto_5

    .line 185
    :catchall_0
    move-exception v0

    .line 186
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 187
    .line 188
    .line 189
    move-result-object v0

    .line 190
    :goto_5
    instance-of v4, v0, Luy5;

    .line 191
    .line 192
    if-eqz v4, :cond_a

    .line 193
    .line 194
    move-object v0, v7

    .line 195
    :cond_a
    check-cast v0, Ljava/time/LocalDate;

    .line 196
    .line 197
    if-nez v0, :cond_b

    .line 198
    .line 199
    goto :goto_6

    .line 200
    :cond_b
    invoke-virtual {v0}, Ljava/time/LocalDate;->getYear()I

    .line 201
    .line 202
    .line 203
    move-result v4

    .line 204
    invoke-virtual {p0}, Ljava/time/LocalDate;->getYear()I

    .line 205
    .line 206
    .line 207
    move-result v5

    .line 208
    if-ne v4, v5, :cond_c

    .line 209
    .line 210
    invoke-virtual {v0}, Ljava/time/LocalDate;->getMonth()Ljava/time/Month;

    .line 211
    .line 212
    .line 213
    move-result-object v4

    .line 214
    invoke-virtual {p0}, Ljava/time/LocalDate;->getMonth()Ljava/time/Month;

    .line 215
    .line 216
    .line 217
    move-result-object v5

    .line 218
    if-ne v4, v5, :cond_c

    .line 219
    .line 220
    invoke-virtual {v0}, Ljava/time/LocalDate;->getDayOfMonth()I

    .line 221
    .line 222
    .line 223
    move-result v0

    .line 224
    new-instance v4, Ljava/lang/Integer;

    .line 225
    .line 226
    invoke-direct {v4, v0}, Ljava/lang/Integer;-><init>(I)V

    .line 227
    .line 228
    .line 229
    invoke-interface {p1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    :cond_c
    :goto_6
    add-int/lit8 v3, v3, 0x1

    .line 233
    .line 234
    goto :goto_4

    .line 235
    :cond_d
    return-object p1
.end method

.method public final o0(Lorg/json/JSONObject;II)Lvw0;
    .locals 6

    .line 1
    const-string v4, "songlist"

    .line 2
    .line 3
    const-string v5, "song_list"

    .line 4
    .line 5
    const-string v0, "info"

    .line 6
    .line 7
    const-string v1, "songs"

    .line 8
    .line 9
    const-string v2, "list"

    .line 10
    .line 11
    const-string v3, "tracks"

    .line 12
    .line 13
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {p1, v0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {p0, v0}, Lvb3;->v0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string v0, "count"

    .line 26
    .line 27
    const-string v1, "total_song"

    .line 28
    .line 29
    const-string v2, "total"

    .line 30
    .line 31
    const-string v3, "totalnum"

    .line 32
    .line 33
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-static {p1, v0}, Lvb3;->w0(Lorg/json/JSONObject;[Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    const/4 v0, 0x1

    .line 42
    if-ge p2, v0, :cond_0

    .line 43
    .line 44
    move p2, v0

    .line 45
    :cond_0
    mul-int/2addr p2, p3

    .line 46
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-nez v1, :cond_2

    .line 51
    .line 52
    if-lez p1, :cond_1

    .line 53
    .line 54
    if-ge p2, p1, :cond_2

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-lt v1, p3, :cond_2

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    const/4 v0, 0x0

    .line 65
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object p3

    .line 69
    if-lez p1, :cond_3

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_3
    const/4 p3, 0x0

    .line 73
    :goto_1
    new-instance p1, Lvw0;

    .line 74
    .line 75
    invoke-direct {p1, p0, p2, v0, p3}, Lvw0;-><init>(Ljava/util/List;IZLjava/lang/Integer;)V

    .line 76
    .line 77
    .line 78
    return-object p1
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    instance-of v2, v1, Lea3;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lea3;

    .line 11
    .line 12
    iget v3, v2, Lea3;->n:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lea3;->n:I

    .line 22
    .line 23
    move-object/from16 v3, p0

    .line 24
    .line 25
    :goto_0
    move-object v7, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    new-instance v2, Lea3;

    .line 28
    .line 29
    move-object/from16 v3, p0

    .line 30
    .line 31
    invoke-direct {v2, v3, v1}, Lea3;-><init>(Lvb3;Ln81;)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :goto_1
    iget-object v1, v7, Lea3;->l:Ljava/lang/Object;

    .line 36
    .line 37
    sget-object v2, Ly91;->i:Ly91;

    .line 38
    .line 39
    iget v4, v7, Lea3;->n:I

    .line 40
    .line 41
    const/4 v5, 0x1

    .line 42
    const/4 v9, 0x0

    .line 43
    if-eqz v4, :cond_2

    .line 44
    .line 45
    if-ne v4, v5, :cond_1

    .line 46
    .line 47
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_2

    .line 51
    .line 52
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object v9

    .line 58
    :cond_2
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    invoke-static/range {p1 .. p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-nez v1, :cond_a

    .line 66
    .line 67
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_3

    .line 72
    .line 73
    goto/16 :goto_4

    .line 74
    .line 75
    :cond_3
    new-array v1, v5, [C

    .line 76
    .line 77
    const/16 v4, 0x5f

    .line 78
    .line 79
    const/4 v6, 0x0

    .line 80
    aput-char v4, v1, v6

    .line 81
    .line 82
    invoke-static {v0, v1}, Lyr6;->X0(Ljava/lang/CharSequence;[C)Ljava/util/List;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 87
    .line 88
    .line 89
    move-result v4

    .line 90
    const/4 v6, 0x4

    .line 91
    if-ge v4, v6, :cond_4

    .line 92
    .line 93
    goto/16 :goto_4

    .line 94
    .line 95
    :cond_4
    invoke-static/range {p1 .. p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    new-instance v10, Lm45;

    .line 104
    .line 105
    const-string v6, "name"

    .line 106
    .line 107
    invoke-direct {v10, v6, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    new-instance v11, Lm45;

    .line 111
    .line 112
    const-string v4, "type"

    .line 113
    .line 114
    const-string v6, "1"

    .line 115
    .line 116
    invoke-direct {v11, v4, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    new-instance v12, Lm45;

    .line 120
    .line 121
    const-string v4, "source"

    .line 122
    .line 123
    const-string v6, "0"

    .line 124
    .line 125
    invoke-direct {v12, v4, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    new-instance v13, Lm45;

    .line 129
    .line 130
    const-string v4, "is_pri"

    .line 131
    .line 132
    invoke-direct {v13, v4, v6}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    const/4 v4, 0x2

    .line 136
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    new-instance v14, Lm45;

    .line 141
    .line 142
    const-string v6, "list_create_userid"

    .line 143
    .line 144
    invoke-direct {v14, v6, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 145
    .line 146
    .line 147
    const/4 v4, 0x3

    .line 148
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    new-instance v15, Lm45;

    .line 153
    .line 154
    const-string v4, "list_create_listid"

    .line 155
    .line 156
    invoke-direct {v15, v4, v1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    new-instance v1, Lm45;

    .line 160
    .line 161
    const-string v4, "list_create_gid"

    .line 162
    .line 163
    invoke-direct {v1, v4, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 164
    .line 165
    .line 166
    move-object/from16 v16, v1

    .line 167
    .line 168
    filled-new-array/range {v10 .. v16}, [Lm45;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    invoke-static {v0}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    iput v5, v7, Lea3;->n:I

    .line 177
    .line 178
    const-string v4, "/playlist/add"

    .line 179
    .line 180
    const/4 v6, 0x1

    .line 181
    const/16 v8, 0x8

    .line 182
    .line 183
    move-object v5, v0

    .line 184
    invoke-static/range {v3 .. v8}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    if-ne v1, v2, :cond_5

    .line 189
    .line 190
    return-object v2

    .line 191
    :cond_5
    :goto_2
    check-cast v1, Lorg/json/JSONObject;

    .line 192
    .line 193
    if-nez v1, :cond_6

    .line 194
    .line 195
    goto :goto_4

    .line 196
    :cond_6
    invoke-static {v1}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 197
    .line 198
    .line 199
    move-result v0

    .line 200
    if-nez v0, :cond_7

    .line 201
    .line 202
    goto :goto_4

    .line 203
    :cond_7
    const-string v0, "data"

    .line 204
    .line 205
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    if-nez v0, :cond_8

    .line 210
    .line 211
    goto :goto_3

    .line 212
    :cond_8
    move-object v1, v0

    .line 213
    :goto_3
    const-string v0, "list_id"

    .line 214
    .line 215
    const-string v2, "global_collection_id"

    .line 216
    .line 217
    const-string v3, "listid"

    .line 218
    .line 219
    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-static {v1, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v0

    .line 227
    if-nez v0, :cond_9

    .line 228
    .line 229
    const-string v0, ""

    .line 230
    .line 231
    :cond_9
    return-object v0

    .line 232
    :cond_a
    :goto_4
    return-object v9
.end method

.method public final p0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p4

    .line 4
    .line 5
    instance-of v2, v1, Lpb3;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lpb3;

    .line 11
    .line 12
    iget v3, v2, Lpb3;->w:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lpb3;->w:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lpb3;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, Lpb3;-><init>(Lvb3;Ln81;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, Lpb3;->u:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v6, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v3, v2, Lpb3;->w:I

    .line 34
    .line 35
    const-string v7, "standard"

    .line 36
    .line 37
    const/4 v8, 0x3

    .line 38
    const/4 v9, 0x2

    .line 39
    const/4 v4, 0x1

    .line 40
    const-string v10, ", level="

    .line 41
    .line 42
    const-string v11, ""

    .line 43
    .line 44
    const-string v12, "AuraKugou"

    .line 45
    .line 46
    const/4 v13, 0x0

    .line 47
    if-eqz v3, :cond_4

    .line 48
    .line 49
    if-eq v3, v4, :cond_3

    .line 50
    .line 51
    if-eq v3, v9, :cond_2

    .line 52
    .line 53
    if-ne v3, v8, :cond_1

    .line 54
    .line 55
    iget-object v3, v2, Lpb3;->t:Ljava/lang/String;

    .line 56
    .line 57
    iget-object v4, v2, Lpb3;->s:Ljava/util/Iterator;

    .line 58
    .line 59
    iget-object v5, v2, Lpb3;->r:Ljava/lang/String;

    .line 60
    .line 61
    iget-object v11, v2, Lpb3;->q:Ljava/util/Iterator;

    .line 62
    .line 63
    iget-object v14, v2, Lpb3;->p:Llc3;

    .line 64
    .line 65
    iget-object v15, v2, Lpb3;->n:Ljava/lang/String;

    .line 66
    .line 67
    move/from16 p4, v8

    .line 68
    .line 69
    iget-object v8, v2, Lpb3;->m:Ljava/lang/String;

    .line 70
    .line 71
    iget-object v9, v2, Lpb3;->l:Ljava/lang/String;

    .line 72
    .line 73
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    move-object v0, v5

    .line 77
    move-object v5, v2

    .line 78
    move-object v2, v0

    .line 79
    move-object v0, v8

    .line 80
    move-object v8, v11

    .line 81
    move-object v13, v15

    .line 82
    const/16 v16, 0x2

    .line 83
    .line 84
    move/from16 v15, p4

    .line 85
    .line 86
    move-object v11, v4

    .line 87
    goto/16 :goto_b

    .line 88
    .line 89
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 90
    .line 91
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-object v13

    .line 95
    :cond_2
    move/from16 p4, v8

    .line 96
    .line 97
    iget-object v3, v2, Lpb3;->t:Ljava/lang/String;

    .line 98
    .line 99
    iget-object v4, v2, Lpb3;->s:Ljava/util/Iterator;

    .line 100
    .line 101
    iget-object v5, v2, Lpb3;->r:Ljava/lang/String;

    .line 102
    .line 103
    iget-object v8, v2, Lpb3;->q:Ljava/util/Iterator;

    .line 104
    .line 105
    iget-object v9, v2, Lpb3;->p:Llc3;

    .line 106
    .line 107
    iget-object v14, v2, Lpb3;->o:Ljava/util/List;

    .line 108
    .line 109
    iget-object v15, v2, Lpb3;->n:Ljava/lang/String;

    .line 110
    .line 111
    iget-object v13, v2, Lpb3;->m:Ljava/lang/String;

    .line 112
    .line 113
    move-object/from16 v18, v1

    .line 114
    .line 115
    iget-object v1, v2, Lpb3;->l:Ljava/lang/String;

    .line 116
    .line 117
    invoke-static/range {v18 .. v18}, Lul2;->O0(Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    move-object v0, v4

    .line 121
    move-object v4, v2

    .line 122
    move-object v2, v9

    .line 123
    move-object v9, v15

    .line 124
    move-object v15, v8

    .line 125
    move-object v8, v13

    .line 126
    move-object v13, v14

    .line 127
    move-object v14, v0

    .line 128
    move-object v0, v1

    .line 129
    move-object/from16 v1, v18

    .line 130
    .line 131
    goto/16 :goto_6

    .line 132
    .line 133
    :cond_3
    move-object/from16 v18, v1

    .line 134
    .line 135
    move/from16 p4, v8

    .line 136
    .line 137
    iget-object v1, v2, Lpb3;->m:Ljava/lang/String;

    .line 138
    .line 139
    iget-object v3, v2, Lpb3;->l:Ljava/lang/String;

    .line 140
    .line 141
    invoke-static/range {v18 .. v18}, Lul2;->O0(Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    goto :goto_1

    .line 145
    :cond_4
    move-object/from16 v18, v1

    .line 146
    .line 147
    move/from16 p4, v8

    .line 148
    .line 149
    invoke-static/range {v18 .. v18}, Lul2;->O0(Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    invoke-static/range {p2 .. p2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    if-eqz v1, :cond_7

    .line 157
    .line 158
    invoke-static/range {p1 .. p1}, Lxx0;->S(Ljava/lang/Object;)Ljava/util/List;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    move-object/from16 v3, p1

    .line 163
    .line 164
    iput-object v3, v2, Lpb3;->l:Ljava/lang/String;

    .line 165
    .line 166
    move-object/from16 v5, p3

    .line 167
    .line 168
    iput-object v5, v2, Lpb3;->m:Ljava/lang/String;

    .line 169
    .line 170
    const/4 v8, 0x0

    .line 171
    iput-object v8, v2, Lpb3;->n:Ljava/lang/String;

    .line 172
    .line 173
    iput v4, v2, Lpb3;->w:I

    .line 174
    .line 175
    invoke-virtual {v0, v1, v2}, Lvb3;->r0(Ljava/util/List;Ln81;)Ljava/io/Serializable;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    if-ne v1, v6, :cond_5

    .line 180
    .line 181
    goto/16 :goto_a

    .line 182
    .line 183
    :cond_5
    move-object/from16 v18, v1

    .line 184
    .line 185
    move-object v1, v5

    .line 186
    :goto_1
    move-object/from16 v4, v18

    .line 187
    .line 188
    check-cast v4, Ljava/util/Map;

    .line 189
    .line 190
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v4

    .line 194
    check-cast v4, Lkc3;

    .line 195
    .line 196
    if-eqz v4, :cond_6

    .line 197
    .line 198
    iget-object v4, v4, Lkc3;->i:Ljava/lang/String;

    .line 199
    .line 200
    goto :goto_2

    .line 201
    :cond_6
    const/4 v4, 0x0

    .line 202
    :goto_2
    if-nez v4, :cond_8

    .line 203
    .line 204
    move-object v4, v11

    .line 205
    goto :goto_3

    .line 206
    :cond_7
    move-object/from16 v3, p1

    .line 207
    .line 208
    move-object/from16 v5, p3

    .line 209
    .line 210
    move-object/from16 v4, p2

    .line 211
    .line 212
    move-object v1, v5

    .line 213
    :cond_8
    :goto_3
    const-string v5, "higher"

    .line 214
    .line 215
    filled-new-array {v1, v5, v7}, [Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v5

    .line 219
    new-instance v8, Ljava/util/LinkedHashSet;

    .line 220
    .line 221
    invoke-static/range {p4 .. p4}, Lq34;->f0(I)I

    .line 222
    .line 223
    .line 224
    move-result v9

    .line 225
    invoke-direct {v8, v9}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 226
    .line 227
    .line 228
    invoke-static {v5, v8}, Lml;->N0([Ljava/lang/Object;Ljava/util/HashSet;)V

    .line 229
    .line 230
    .line 231
    invoke-static {v8}, Lwx0;->z1(Ljava/lang/Iterable;)Ljava/util/List;

    .line 232
    .line 233
    .line 234
    move-result-object v5

    .line 235
    filled-new-array {v4, v11}, [Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v8

    .line 239
    invoke-static {v8}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 240
    .line 241
    .line 242
    move-result-object v8

    .line 243
    invoke-static {v8}, Lwx0;->S0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 244
    .line 245
    .line 246
    move-result-object v8

    .line 247
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 248
    .line 249
    .line 250
    move-result-object v8

    .line 251
    const/4 v9, 0x0

    .line 252
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 253
    .line 254
    .line 255
    move-result v13

    .line 256
    if-eqz v13, :cond_f

    .line 257
    .line 258
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object v13

    .line 262
    check-cast v13, Ljava/lang/String;

    .line 263
    .line 264
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 265
    .line 266
    .line 267
    move-result-object v14

    .line 268
    move-object v15, v8

    .line 269
    move-object v8, v1

    .line 270
    move-object v1, v3

    .line 271
    move-object v3, v13

    .line 272
    move-object v13, v5

    .line 273
    move-object v5, v2

    .line 274
    move-object v2, v9

    .line 275
    move-object v9, v4

    .line 276
    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 277
    .line 278
    .line 279
    move-result v4

    .line 280
    if-eqz v4, :cond_e

    .line 281
    .line 282
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v4

    .line 286
    check-cast v4, Ljava/lang/String;

    .line 287
    .line 288
    iput-object v1, v5, Lpb3;->l:Ljava/lang/String;

    .line 289
    .line 290
    iput-object v8, v5, Lpb3;->m:Ljava/lang/String;

    .line 291
    .line 292
    iput-object v9, v5, Lpb3;->n:Ljava/lang/String;

    .line 293
    .line 294
    iput-object v13, v5, Lpb3;->o:Ljava/util/List;

    .line 295
    .line 296
    iput-object v2, v5, Lpb3;->p:Llc3;

    .line 297
    .line 298
    iput-object v15, v5, Lpb3;->q:Ljava/util/Iterator;

    .line 299
    .line 300
    iput-object v3, v5, Lpb3;->r:Ljava/lang/String;

    .line 301
    .line 302
    iput-object v14, v5, Lpb3;->s:Ljava/util/Iterator;

    .line 303
    .line 304
    iput-object v4, v5, Lpb3;->t:Ljava/lang/String;

    .line 305
    .line 306
    const/4 v0, 0x2

    .line 307
    iput v0, v5, Lpb3;->w:I

    .line 308
    .line 309
    move-object v0, v2

    .line 310
    move-object v2, v3

    .line 311
    move-object v3, v4

    .line 312
    const-string v4, "/song/url"

    .line 313
    .line 314
    move-object/from16 v18, v0

    .line 315
    .line 316
    move-object/from16 v0, p0

    .line 317
    .line 318
    invoke-virtual/range {v0 .. v5}, Lvb3;->d0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/io/Serializable;

    .line 319
    .line 320
    .line 321
    move-result-object v4

    .line 322
    if-ne v4, v6, :cond_9

    .line 323
    .line 324
    goto/16 :goto_a

    .line 325
    .line 326
    :cond_9
    move-object v0, v1

    .line 327
    move-object v1, v4

    .line 328
    move-object v4, v5

    .line 329
    move-object v5, v2

    .line 330
    move-object/from16 v2, v18

    .line 331
    .line 332
    :goto_6
    check-cast v1, Lm45;

    .line 333
    .line 334
    move-object/from16 p1, v2

    .line 335
    .line 336
    iget-object v2, v1, Lm45;->i:Ljava/lang/Object;

    .line 337
    .line 338
    check-cast v2, Llc3;

    .line 339
    .line 340
    iget-object v1, v1, Lm45;->j:Ljava/lang/Object;

    .line 341
    .line 342
    check-cast v1, Ljava/lang/Boolean;

    .line 343
    .line 344
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 345
    .line 346
    .line 347
    move-result v1

    .line 348
    if-eqz v1, :cond_a

    .line 349
    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    .line 351
    .line 352
    const-string v2, "\u9177\u72d7\u53d6\u6e90\u8bf7\u6c42\u4e0d\u901a\uff0c\u4e2d\u6b62\u540e\u7eed\u6863\u4f4d\u63a2\u6d4b: hash="

    .line 353
    .line 354
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    .line 359
    .line 360
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    .line 366
    .line 367
    return-object p1

    .line 368
    :cond_a
    if-eqz v2, :cond_d

    .line 369
    .line 370
    iget-boolean v1, v2, Llc3;->b:Z

    .line 371
    .line 372
    if-nez v1, :cond_c

    .line 373
    .line 374
    invoke-static {v3, v8}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 375
    .line 376
    .line 377
    move-result v1

    .line 378
    if-nez v1, :cond_b

    .line 379
    .line 380
    const-string v1, " -> "

    .line 381
    .line 382
    const-string v4, ", hash="

    .line 383
    .line 384
    const-string v5, "\u9177\u72d7\u964d\u6863\u53d6\u6e90: "

    .line 385
    .line 386
    invoke-static {v5, v8, v1, v3, v4}, Lj81;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    .line 392
    .line 393
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v0

    .line 397
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    .line 399
    .line 400
    :cond_b
    return-object v2

    .line 401
    :cond_c
    if-nez p1, :cond_d

    .line 402
    .line 403
    :goto_7
    move-object v1, v0

    .line 404
    move-object v3, v5

    .line 405
    move-object/from16 v0, p0

    .line 406
    .line 407
    move-object v5, v4

    .line 408
    goto/16 :goto_5

    .line 409
    .line 410
    :cond_d
    move-object/from16 v2, p1

    .line 411
    .line 412
    goto :goto_7

    .line 413
    :cond_e
    move-object/from16 v18, v2

    .line 414
    .line 415
    move-object/from16 v0, p0

    .line 416
    .line 417
    move-object v3, v1

    .line 418
    move-object v2, v5

    .line 419
    move-object v1, v8

    .line 420
    move-object v4, v9

    .line 421
    move-object v5, v13

    .line 422
    move-object v8, v15

    .line 423
    move-object/from16 v9, v18

    .line 424
    .line 425
    goto/16 :goto_4

    .line 426
    .line 427
    :cond_f
    filled-new-array {v4, v11}, [Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v0

    .line 431
    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;

    .line 432
    .line 433
    .line 434
    move-result-object v0

    .line 435
    invoke-static {v0}, Lwx0;->S0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 436
    .line 437
    .line 438
    move-result-object v0

    .line 439
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 440
    .line 441
    .line 442
    move-result-object v0

    .line 443
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 444
    .line 445
    .line 446
    move-result v5

    .line 447
    if-eqz v5, :cond_15

    .line 448
    .line 449
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v5

    .line 453
    check-cast v5, Ljava/lang/String;

    .line 454
    .line 455
    filled-new-array {v1, v7}, [Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v8

    .line 459
    new-instance v11, Ljava/util/LinkedHashSet;

    .line 460
    .line 461
    const/16 v16, 0x2

    .line 462
    .line 463
    invoke-static/range {v16 .. v16}, Lq34;->f0(I)I

    .line 464
    .line 465
    .line 466
    move-result v13

    .line 467
    invoke-direct {v11, v13}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 468
    .line 469
    .line 470
    invoke-static {v8, v11}, Lml;->N0([Ljava/lang/Object;Ljava/util/HashSet;)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v11}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 474
    .line 475
    .line 476
    move-result-object v8

    .line 477
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 478
    .line 479
    .line 480
    move-object v11, v5

    .line 481
    move-object v5, v2

    .line 482
    move-object v2, v11

    .line 483
    move-object v13, v4

    .line 484
    move-object v11, v8

    .line 485
    move-object v14, v9

    .line 486
    move-object v8, v0

    .line 487
    move-object v9, v1

    .line 488
    move-object v1, v3

    .line 489
    :goto_9
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 490
    .line 491
    .line 492
    move-result v0

    .line 493
    if-eqz v0, :cond_14

    .line 494
    .line 495
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 500
    .line 501
    .line 502
    move-object v3, v0

    .line 503
    check-cast v3, Ljava/lang/String;

    .line 504
    .line 505
    iput-object v1, v5, Lpb3;->l:Ljava/lang/String;

    .line 506
    .line 507
    iput-object v9, v5, Lpb3;->m:Ljava/lang/String;

    .line 508
    .line 509
    iput-object v13, v5, Lpb3;->n:Ljava/lang/String;

    .line 510
    .line 511
    const/4 v0, 0x0

    .line 512
    iput-object v0, v5, Lpb3;->o:Ljava/util/List;

    .line 513
    .line 514
    iput-object v14, v5, Lpb3;->p:Llc3;

    .line 515
    .line 516
    iput-object v8, v5, Lpb3;->q:Ljava/util/Iterator;

    .line 517
    .line 518
    iput-object v2, v5, Lpb3;->r:Ljava/lang/String;

    .line 519
    .line 520
    iput-object v11, v5, Lpb3;->s:Ljava/util/Iterator;

    .line 521
    .line 522
    iput-object v3, v5, Lpb3;->t:Ljava/lang/String;

    .line 523
    .line 524
    move/from16 v15, p4

    .line 525
    .line 526
    iput v15, v5, Lpb3;->w:I

    .line 527
    .line 528
    const-string v4, "/song/url/new"

    .line 529
    .line 530
    move-object/from16 v0, p0

    .line 531
    .line 532
    invoke-virtual/range {v0 .. v5}, Lvb3;->d0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ln81;)Ljava/io/Serializable;

    .line 533
    .line 534
    .line 535
    move-result-object v4

    .line 536
    if-ne v4, v6, :cond_10

    .line 537
    .line 538
    :goto_a
    return-object v6

    .line 539
    :cond_10
    move-object v0, v9

    .line 540
    move-object v9, v1

    .line 541
    move-object v1, v4

    .line 542
    :goto_b
    check-cast v1, Lm45;

    .line 543
    .line 544
    iget-object v4, v1, Lm45;->i:Ljava/lang/Object;

    .line 545
    .line 546
    check-cast v4, Llc3;

    .line 547
    .line 548
    iget-object v1, v1, Lm45;->j:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast v1, Ljava/lang/Boolean;

    .line 551
    .line 552
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 553
    .line 554
    .line 555
    move-result v1

    .line 556
    if-eqz v1, :cond_11

    .line 557
    .line 558
    return-object v14

    .line 559
    :cond_11
    if-eqz v4, :cond_13

    .line 560
    .line 561
    iget-boolean v1, v4, Llc3;->b:Z

    .line 562
    .line 563
    if-nez v1, :cond_12

    .line 564
    .line 565
    new-instance v0, Ljava/lang/StringBuilder;

    .line 566
    .line 567
    const-string v1, "\u9177\u72d7 /song/url/new \u515c\u5e95\u6210\u529f: hash="

    .line 568
    .line 569
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 570
    .line 571
    .line 572
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 573
    .line 574
    .line 575
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    .line 577
    .line 578
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 579
    .line 580
    .line 581
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 582
    .line 583
    .line 584
    move-result-object v0

    .line 585
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    .line 587
    .line 588
    return-object v4

    .line 589
    :cond_12
    if-nez v14, :cond_13

    .line 590
    .line 591
    move-object v14, v4

    .line 592
    :cond_13
    move-object v1, v9

    .line 593
    move/from16 p4, v15

    .line 594
    .line 595
    move-object v9, v0

    .line 596
    goto :goto_9

    .line 597
    :cond_14
    move-object v3, v1

    .line 598
    move-object v2, v5

    .line 599
    move-object v0, v8

    .line 600
    move-object v1, v9

    .line 601
    move-object v4, v13

    .line 602
    move-object v9, v14

    .line 603
    goto/16 :goto_8

    .line 604
    .line 605
    :cond_15
    if-eqz v9, :cond_16

    .line 606
    .line 607
    new-instance v0, Ljava/lang/StringBuilder;

    .line 608
    .line 609
    const-string v2, "\u9177\u72d7\u4ec5\u8fd4\u56de\u8bd5\u542c\u7247\u6bb5: hash="

    .line 610
    .line 611
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 612
    .line 613
    .line 614
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    .line 616
    .line 617
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    .line 619
    .line 620
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 621
    .line 622
    .line 623
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 624
    .line 625
    .line 626
    move-result-object v0

    .line 627
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    .line 629
    .line 630
    return-object v9

    .line 631
    :cond_16
    const-string v0, "\u9177\u72d7\u6240\u6709\u6863\u4f4d\u5747\u65e0\u97f3\u6e90: hash="

    .line 632
    .line 633
    const-string v2, ", aid="

    .line 634
    .line 635
    invoke-static {v0, v3, v2, v4, v10}, Lj81;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    .line 637
    .line 638
    move-result-object v0

    .line 639
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 640
    .line 641
    .line 642
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 643
    .line 644
    .line 645
    move-result-object v0

    .line 646
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    .line 648
    .line 649
    const/16 v17, 0x0

    .line 650
    .line 651
    return-object v17
.end method

.method public final q0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Llc3;
    .locals 7

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance v0, Lc2;

    .line 11
    .line 12
    const/4 v5, 0x0

    .line 13
    const/16 v6, 0x1c

    .line 14
    .line 15
    move-object v1, p0

    .line 16
    move-object v2, p1

    .line 17
    move-object v3, p2

    .line 18
    move-object v4, p3

    .line 19
    invoke-direct/range {v0 .. v6}, Lc2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lm81;I)V

    .line 20
    .line 21
    .line 22
    sget-object p0, Lyx1;->i:Lyx1;

    .line 23
    .line 24
    invoke-static {p0, v0}, Lle0;->o0(Lo91;Lbd2;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Llc3;

    .line 29
    .line 30
    return-object p0
.end method

.method public final r(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 15

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    instance-of v1, v0, Lfa3;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lfa3;

    .line 9
    .line 10
    iget v2, v1, Lfa3;->n:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Lfa3;->n:I

    .line 20
    .line 21
    :goto_0
    move-object v6, v1

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    new-instance v1, Lfa3;

    .line 24
    .line 25
    invoke-direct {v1, p0, v0}, Lfa3;-><init>(Lvb3;Ln81;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :goto_1
    iget-object v0, v6, Lfa3;->l:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v1, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v2, v6, Lfa3;->n:I

    .line 34
    .line 35
    const/4 v3, 0x1

    .line 36
    const/4 v8, 0x0

    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    if-ne v2, v3, :cond_1

    .line 40
    .line 41
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto/16 :goto_6

    .line 45
    .line 46
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-object v8

    .line 52
    :cond_2
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    invoke-static/range {p1 .. p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_3

    .line 60
    .line 61
    goto/16 :goto_7

    .line 62
    .line 63
    :cond_3
    invoke-virtual {p0}, Lvb3;->u()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    new-array v2, v3, [C

    .line 68
    .line 69
    const/16 v4, 0x3b

    .line 70
    .line 71
    const/4 v5, 0x0

    .line 72
    aput-char v4, v2, v5

    .line 73
    .line 74
    invoke-static {v0, v2}, Lyr6;->X0(Ljava/lang/CharSequence;[C)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    new-instance v2, Ljava/util/ArrayList;

    .line 79
    .line 80
    const/16 v4, 0xa

    .line 81
    .line 82
    invoke-static {v0, v4}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 87
    .line 88
    .line 89
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-eqz v4, :cond_4

    .line 98
    .line 99
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    check-cast v4, Ljava/lang/String;

    .line 104
    .line 105
    invoke-static {v4}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 106
    .line 107
    .line 108
    move-result-object v4

    .line 109
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 118
    .line 119
    .line 120
    move-result v0

    .line 121
    move v4, v5

    .line 122
    :cond_5
    if-ge v4, v0, :cond_6

    .line 123
    .line 124
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v7

    .line 128
    add-int/lit8 v4, v4, 0x1

    .line 129
    .line 130
    move-object v9, v7

    .line 131
    check-cast v9, Ljava/lang/String;

    .line 132
    .line 133
    const-string v10, "userid="

    .line 134
    .line 135
    invoke-static {v9, v10, v5}, Lfs6;->x0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 136
    .line 137
    .line 138
    move-result v9

    .line 139
    if-eqz v9, :cond_5

    .line 140
    .line 141
    goto :goto_3

    .line 142
    :cond_6
    move-object v7, v8

    .line 143
    :goto_3
    check-cast v7, Ljava/lang/String;

    .line 144
    .line 145
    const-string v0, "0"

    .line 146
    .line 147
    if-eqz v7, :cond_8

    .line 148
    .line 149
    const/16 v2, 0x3d

    .line 150
    .line 151
    invoke-static {v7, v2, v7}, Lyr6;->Z0(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 156
    .line 157
    .line 158
    move-result v4

    .line 159
    if-nez v4, :cond_7

    .line 160
    .line 161
    goto :goto_4

    .line 162
    :cond_7
    move-object v2, v8

    .line 163
    :goto_4
    if-eqz v2, :cond_8

    .line 164
    .line 165
    goto :goto_5

    .line 166
    :cond_8
    move-object v2, v0

    .line 167
    :goto_5
    invoke-static/range {p1 .. p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 168
    .line 169
    .line 170
    move-result-object v4

    .line 171
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v4

    .line 175
    new-instance v9, Lm45;

    .line 176
    .line 177
    const-string v5, "name"

    .line 178
    .line 179
    invoke-direct {v9, v5, v4}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 180
    .line 181
    .line 182
    new-instance v10, Lm45;

    .line 183
    .line 184
    const-string v4, "type"

    .line 185
    .line 186
    invoke-direct {v10, v4, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    new-instance v11, Lm45;

    .line 190
    .line 191
    const-string v4, "source"

    .line 192
    .line 193
    const-string v5, "1"

    .line 194
    .line 195
    invoke-direct {v11, v4, v5}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 196
    .line 197
    .line 198
    new-instance v12, Lm45;

    .line 199
    .line 200
    const-string v4, "is_pri"

    .line 201
    .line 202
    invoke-direct {v12, v4, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    new-instance v13, Lm45;

    .line 206
    .line 207
    const-string v4, "list_create_userid"

    .line 208
    .line 209
    invoke-direct {v13, v4, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    new-instance v14, Lm45;

    .line 213
    .line 214
    const-string v2, "list_create_listid"

    .line 215
    .line 216
    invoke-direct {v14, v2, v0}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 217
    .line 218
    .line 219
    filled-new-array/range {v9 .. v14}, [Lm45;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-static {v0}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 224
    .line 225
    .line 226
    move-result-object v4

    .line 227
    iput v3, v6, Lfa3;->n:I

    .line 228
    .line 229
    const-string v3, "/playlist/add"

    .line 230
    .line 231
    const/4 v5, 0x1

    .line 232
    const/16 v7, 0x8

    .line 233
    .line 234
    move-object v2, p0

    .line 235
    invoke-static/range {v2 .. v7}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    if-ne v0, v1, :cond_9

    .line 240
    .line 241
    return-object v1

    .line 242
    :cond_9
    :goto_6
    check-cast v0, Lorg/json/JSONObject;

    .line 243
    .line 244
    if-nez v0, :cond_a

    .line 245
    .line 246
    goto :goto_7

    .line 247
    :cond_a
    const-string p0, "data"

    .line 248
    .line 249
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 250
    .line 251
    .line 252
    move-result-object p0

    .line 253
    if-nez p0, :cond_b

    .line 254
    .line 255
    move-object p0, v0

    .line 256
    :cond_b
    const-string v1, "specialid"

    .line 257
    .line 258
    const-string v2, "global_collection_id"

    .line 259
    .line 260
    const-string v3, "listid"

    .line 261
    .line 262
    const-string v4, "list_id"

    .line 263
    .line 264
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    invoke-static {p0, v1}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object p0

    .line 272
    if-nez p0, :cond_c

    .line 273
    .line 274
    filled-new-array {v3, v4}, [Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    invoke-static {v0, p0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object p0

    .line 282
    :cond_c
    if-nez p0, :cond_e

    .line 283
    .line 284
    invoke-static {v0}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 285
    .line 286
    .line 287
    move-result p0

    .line 288
    if-eqz p0, :cond_d

    .line 289
    .line 290
    const-string p0, ""

    .line 291
    .line 292
    return-object p0

    .line 293
    :cond_d
    :goto_7
    return-object v8

    .line 294
    :cond_e
    return-object p0
.end method

.method public final r0(Ljava/util/List;Ln81;)Ljava/io/Serializable;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    instance-of v2, v1, Lqb3;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lqb3;

    .line 11
    .line 12
    iget v3, v2, Lqb3;->p:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lqb3;->p:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lqb3;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, Lqb3;-><init>(Lvb3;Ln81;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, Lqb3;->n:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v6, Ly91;->i:Ly91;

    .line 32
    .line 33
    iget v3, v2, Lqb3;->p:I

    .line 34
    .line 35
    const/4 v7, 0x1

    .line 36
    if-eqz v3, :cond_2

    .line 37
    .line 38
    if-ne v3, v7, :cond_1

    .line 39
    .line 40
    iget-object v3, v2, Lqb3;->m:Ljava/util/Iterator;

    .line 41
    .line 42
    iget-object v4, v2, Lqb3;->l:Ljava/util/HashMap;

    .line 43
    .line 44
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    move-object v8, v3

    .line 48
    move-object v9, v4

    .line 49
    move-object v4, v2

    .line 50
    goto/16 :goto_3

    .line 51
    .line 52
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const/4 v0, 0x0

    .line 58
    return-object v0

    .line 59
    :cond_2
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    invoke-static/range {p1 .. p1}, Lwx0;->S0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    new-instance v3, Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 69
    .line 70
    .line 71
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    if-eqz v4, :cond_4

    .line 80
    .line 81
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    move-object v5, v4

    .line 86
    check-cast v5, Ljava/lang/String;

    .line 87
    .line 88
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    if-nez v5, :cond_3

    .line 93
    .line 94
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :cond_4
    const/16 v1, 0x32

    .line 99
    .line 100
    invoke-static {v3, v1}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    if-eqz v3, :cond_5

    .line 109
    .line 110
    sget-object v0, Lcy1;->i:Lcy1;

    .line 111
    .line 112
    return-object v0

    .line 113
    :cond_5
    new-instance v3, Ljava/util/HashMap;

    .line 114
    .line 115
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 116
    .line 117
    .line 118
    const/16 v4, 0x14

    .line 119
    .line 120
    invoke-static {v1, v4}, Lwx0;->Q0(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    move-object v8, v1

    .line 129
    move-object v4, v2

    .line 130
    move-object v9, v3

    .line 131
    :cond_6
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 132
    .line 133
    .line 134
    move-result v1

    .line 135
    if-eqz v1, :cond_b

    .line 136
    .line 137
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    move-object v10, v1

    .line 142
    check-cast v10, Ljava/util/List;

    .line 143
    .line 144
    const/4 v14, 0x0

    .line 145
    const/16 v15, 0x3e

    .line 146
    .line 147
    const-string v11, ","

    .line 148
    .line 149
    const/4 v12, 0x0

    .line 150
    const/4 v13, 0x0

    .line 151
    invoke-static/range {v10 .. v15}, Lwx0;->e1(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;Lnc2;I)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    const-string v2, "hash"

    .line 156
    .line 157
    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 162
    .line 163
    .line 164
    iput-object v9, v4, Lqb3;->l:Ljava/util/HashMap;

    .line 165
    .line 166
    iput-object v8, v4, Lqb3;->m:Ljava/util/Iterator;

    .line 167
    .line 168
    iput v7, v4, Lqb3;->p:I

    .line 169
    .line 170
    const-string v1, "/audio"

    .line 171
    .line 172
    const/4 v3, 0x0

    .line 173
    const/16 v5, 0xc

    .line 174
    .line 175
    invoke-static/range {v0 .. v5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    if-ne v1, v6, :cond_7

    .line 180
    .line 181
    return-object v6

    .line 182
    :cond_7
    :goto_3
    check-cast v1, Lorg/json/JSONObject;

    .line 183
    .line 184
    if-nez v1, :cond_8

    .line 185
    .line 186
    goto :goto_2

    .line 187
    :cond_8
    new-instance v2, Ljava/util/ArrayList;

    .line 188
    .line 189
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 190
    .line 191
    .line 192
    const/4 v3, 0x0

    .line 193
    invoke-static {v1, v2, v3}, Lvb3;->q(Ljava/lang/Object;Ljava/util/ArrayList;I)V

    .line 194
    .line 195
    .line 196
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 201
    .line 202
    .line 203
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 204
    .line 205
    .line 206
    move-result v2

    .line 207
    if-eqz v2, :cond_6

    .line 208
    .line 209
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    check-cast v2, Lorg/json/JSONObject;

    .line 217
    .line 218
    invoke-virtual {v0, v2}, Lvb3;->Q(Lorg/json/JSONObject;)Lkc3;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    if-nez v2, :cond_9

    .line 223
    .line 224
    goto :goto_4

    .line 225
    :cond_9
    iget-object v3, v2, Lkc3;->a:Ljava/lang/String;

    .line 226
    .line 227
    invoke-virtual {v9, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v5

    .line 231
    check-cast v5, Lkc3;

    .line 232
    .line 233
    if-nez v5, :cond_a

    .line 234
    .line 235
    goto :goto_5

    .line 236
    :cond_a
    invoke-virtual {v5, v2}, Lkc3;->b(Lkc3;)Lkc3;

    .line 237
    .line 238
    .line 239
    move-result-object v2

    .line 240
    :goto_5
    invoke-interface {v9, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    goto :goto_4

    .line 244
    :cond_b
    return-object v9
.end method

.method public final s(ZLn81;)Ljava/io/Serializable;
    .locals 8

    .line 1
    instance-of v0, p2, Lga3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lga3;

    .line 7
    .line 8
    iget v1, v0, Lga3;->o:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lga3;->o:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lga3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p2}, Lga3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p2, v5, Lga3;->m:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lga3;->o:I

    .line 32
    .line 33
    const/4 v7, 0x2

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_3

    .line 36
    .line 37
    if-eq v1, v2, :cond_2

    .line 38
    .line 39
    if-ne v1, v7, :cond_1

    .line 40
    .line 41
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    move-object v1, p0

    .line 45
    goto :goto_4

    .line 46
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    return-object p0

    .line 53
    :cond_2
    iget-boolean p1, v5, Lga3;->l:Z

    .line 54
    .line 55
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    move-object v1, p0

    .line 59
    move v4, p1

    .line 60
    goto :goto_2

    .line 61
    :cond_3
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    iput-boolean p1, v5, Lga3;->l:Z

    .line 65
    .line 66
    iput v2, v5, Lga3;->o:I

    .line 67
    .line 68
    const-string v2, "/everyday/recommend"

    .line 69
    .line 70
    const/4 v3, 0x0

    .line 71
    const/16 v6, 0xa

    .line 72
    .line 73
    move-object v1, p0

    .line 74
    move v4, p1

    .line 75
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    if-ne p2, v0, :cond_4

    .line 80
    .line 81
    goto :goto_3

    .line 82
    :cond_4
    :goto_2
    check-cast p2, Lorg/json/JSONObject;

    .line 83
    .line 84
    if-nez p2, :cond_6

    .line 85
    .line 86
    const-string p0, "platform"

    .line 87
    .line 88
    const-string p1, "android"

    .line 89
    .line 90
    invoke-static {p0, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iput-boolean v4, v5, Lga3;->l:Z

    .line 98
    .line 99
    iput v7, v5, Lga3;->o:I

    .line 100
    .line 101
    const-string v2, "/recommend/songs"

    .line 102
    .line 103
    const/16 v6, 0x8

    .line 104
    .line 105
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    if-ne p2, v0, :cond_5

    .line 110
    .line 111
    :goto_3
    return-object v0

    .line 112
    :cond_5
    :goto_4
    check-cast p2, Lorg/json/JSONObject;

    .line 113
    .line 114
    if-nez p2, :cond_6

    .line 115
    .line 116
    sget-object p0, Lby1;->i:Lby1;

    .line 117
    .line 118
    return-object p0

    .line 119
    :cond_6
    const-string p0, "list"

    .line 120
    .line 121
    const-string p1, "info"

    .line 122
    .line 123
    const-string v0, "song_list"

    .line 124
    .line 125
    const-string v2, "songs"

    .line 126
    .line 127
    filled-new-array {v0, v2, p0, p1}, [Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-static {p2, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-virtual {v1, p0}, Lvb3;->v0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    check-cast p0, Ljava/io/Serializable;

    .line 140
    .line 141
    return-object p0
.end method

.method public final t(Ljava/lang/String;ZLn81;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p3, Lha3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lha3;

    .line 7
    .line 8
    iget v1, v0, Lha3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lha3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lha3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p3}, Lha3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p3, v5, Lha3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lha3;->n:I

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    if-ne v1, v2, :cond_1

    .line 37
    .line 38
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lul2;->O0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result p3

    .line 56
    if-eqz p3, :cond_3

    .line 57
    .line 58
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3
    new-instance p3, Lm45;

    .line 62
    .line 63
    const-string v1, "listid"

    .line 64
    .line 65
    invoke-direct {p3, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    if-eqz p2, :cond_4

    .line 69
    .line 70
    const-string p1, "0"

    .line 71
    .line 72
    goto :goto_2

    .line 73
    :cond_4
    const-string p1, "1"

    .line 74
    .line 75
    :goto_2
    new-instance p2, Lm45;

    .line 76
    .line 77
    const-string v1, "type"

    .line 78
    .line 79
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    filled-new-array {p3, p2}, [Lm45;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    iput v2, v5, Lha3;->n:I

    .line 91
    .line 92
    const-string v2, "/playlist/del"

    .line 93
    .line 94
    const/4 v4, 0x1

    .line 95
    const/16 v6, 0x8

    .line 96
    .line 97
    move-object v1, p0

    .line 98
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p3

    .line 102
    if-ne p3, v0, :cond_5

    .line 103
    .line 104
    return-object v0

    .line 105
    :cond_5
    :goto_3
    check-cast p3, Lorg/json/JSONObject;

    .line 106
    .line 107
    if-nez p3, :cond_6

    .line 108
    .line 109
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 110
    .line 111
    return-object p0

    .line 112
    :cond_6
    invoke-static {p3}, Lvb3;->H(Lorg/json/JSONObject;)Z

    .line 113
    .line 114
    .line 115
    move-result p0

    .line 116
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    return-object p0
.end method

.method public final u()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lvb3;->b:Lpt;

    .line 2
    .line 3
    iget-object v0, v0, Lpt;->j:Lbtm/m/auraplayer/AuraApplication;

    .line 4
    .line 5
    iget-object v0, v0, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object p0, p0, Lvb3;->f:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {p0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-nez v1, :cond_0

    .line 30
    .line 31
    return-object v0

    .line 32
    :cond_0
    const/4 v1, 0x0

    .line 33
    const-string v2, "dfid="

    .line 34
    .line 35
    invoke-static {v0, v2, v1}, Lyr6;->B0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-eqz v1, :cond_1

    .line 40
    .line 41
    return-object v0

    .line 42
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-nez v1, :cond_2

    .line 47
    .line 48
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :cond_2
    const-string v1, "; dfid="

    .line 54
    .line 55
    invoke-static {v0, v1, p0}, Lj81;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    return-object p0
.end method

.method public final v0(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 3

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    sget-object p0, Lby1;->i:Lby1;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-static {v0, v1}, Lul2;->X0(II)La43;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    new-instance v1, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-eqz v2, :cond_3

    .line 29
    .line 30
    move-object v2, v0

    .line 31
    check-cast v2, Lz33;

    .line 32
    .line 33
    invoke-virtual {v2}, Lz33;->nextInt()I

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    if-eqz v2, :cond_2

    .line 42
    .line 43
    invoke-virtual {p0, v2}, Lvb3;->Q(Lorg/json/JSONObject;)Lkc3;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    goto :goto_1

    .line 48
    :cond_2
    const/4 v2, 0x0

    .line 49
    :goto_1
    if-eqz v2, :cond_1

    .line 50
    .line 51
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_3
    return-object v1
.end method

.method public final w(Ljava/util/List;Ln81;)Ljava/lang/Object;
    .locals 12

    .line 1
    instance-of v0, p2, Lia3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lia3;

    .line 7
    .line 8
    iget v1, v0, Lia3;->o:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lia3;->o:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lia3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lia3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lia3;->m:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Lia3;->o:I

    .line 30
    .line 31
    const/16 v3, 0xa

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v4, :cond_1

    .line 37
    .line 38
    iget-object p1, v0, Lia3;->l:Ljava/util/List;

    .line 39
    .line 40
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto/16 :goto_3

    .line 44
    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const/4 p0, 0x0

    .line 51
    return-object p0

    .line 52
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    new-instance p2, Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 58
    .line 59
    .line 60
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-eqz v5, :cond_5

    .line 69
    .line 70
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v5

    .line 74
    move-object v6, v5

    .line 75
    check-cast v6, Lkc3;

    .line 76
    .line 77
    iget-wide v7, v6, Lkc3;->g:J

    .line 78
    .line 79
    iget-object v9, v6, Lkc3;->b:Ljava/lang/String;

    .line 80
    .line 81
    const-wide/16 v10, 0x0

    .line 82
    .line 83
    cmp-long v7, v7, v10

    .line 84
    .line 85
    if-lez v7, :cond_4

    .line 86
    .line 87
    iget-object v7, v6, Lkc3;->i:Ljava/lang/String;

    .line 88
    .line 89
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 90
    .line 91
    .line 92
    move-result v7

    .line 93
    if-nez v7, :cond_4

    .line 94
    .line 95
    iget-object v7, v6, Lkc3;->h:Ljava/lang/String;

    .line 96
    .line 97
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 98
    .line 99
    .line 100
    move-result v7

    .line 101
    if-nez v7, :cond_4

    .line 102
    .line 103
    iget-object v7, v6, Lkc3;->k:Ljava/lang/String;

    .line 104
    .line 105
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 106
    .line 107
    .line 108
    move-result v7

    .line 109
    if-nez v7, :cond_4

    .line 110
    .line 111
    invoke-static {v9}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 112
    .line 113
    .line 114
    move-result v7

    .line 115
    if-nez v7, :cond_4

    .line 116
    .line 117
    const-string v7, "\u672a\u77e5\u6b4c\u66f2"

    .line 118
    .line 119
    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v7

    .line 123
    if-nez v7, :cond_4

    .line 124
    .line 125
    iget-object v7, v6, Lkc3;->c:Ljava/lang/String;

    .line 126
    .line 127
    const-string v8, "\u672a\u77e5\u6b4c\u624b"

    .line 128
    .line 129
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    move-result v7

    .line 133
    if-nez v7, :cond_4

    .line 134
    .line 135
    iget-boolean v6, v6, Lkc3;->m:Z

    .line 136
    .line 137
    if-eqz v6, :cond_3

    .line 138
    .line 139
    :cond_4
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_5
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 144
    .line 145
    .line 146
    move-result v2

    .line 147
    if-eqz v2, :cond_6

    .line 148
    .line 149
    return-object p1

    .line 150
    :cond_6
    new-instance v2, Ljava/util/ArrayList;

    .line 151
    .line 152
    invoke-static {p2, v3}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 153
    .line 154
    .line 155
    move-result v5

    .line 156
    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 160
    .line 161
    .line 162
    move-result v5

    .line 163
    const/4 v6, 0x0

    .line 164
    :goto_2
    if-ge v6, v5, :cond_7

    .line 165
    .line 166
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v7

    .line 170
    add-int/lit8 v6, v6, 0x1

    .line 171
    .line 172
    check-cast v7, Lkc3;

    .line 173
    .line 174
    iget-object v7, v7, Lkc3;->a:Ljava/lang/String;

    .line 175
    .line 176
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    .line 178
    .line 179
    goto :goto_2

    .line 180
    :cond_7
    iput-object p1, v0, Lia3;->l:Ljava/util/List;

    .line 181
    .line 182
    iput v4, v0, Lia3;->o:I

    .line 183
    .line 184
    invoke-virtual {p0, v2, v0}, Lvb3;->r0(Ljava/util/List;Ln81;)Ljava/io/Serializable;

    .line 185
    .line 186
    .line 187
    move-result-object p2

    .line 188
    if-ne p2, v1, :cond_8

    .line 189
    .line 190
    return-object v1

    .line 191
    :cond_8
    :goto_3
    check-cast p2, Ljava/util/Map;

    .line 192
    .line 193
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    .line 194
    .line 195
    .line 196
    move-result p0

    .line 197
    if-eqz p0, :cond_9

    .line 198
    .line 199
    return-object p1

    .line 200
    :cond_9
    new-instance p0, Ljava/util/ArrayList;

    .line 201
    .line 202
    invoke-static {p1, v3}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 203
    .line 204
    .line 205
    move-result v0

    .line 206
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 207
    .line 208
    .line 209
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 210
    .line 211
    .line 212
    move-result-object p1

    .line 213
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 214
    .line 215
    .line 216
    move-result v0

    .line 217
    if-eqz v0, :cond_b

    .line 218
    .line 219
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    check-cast v0, Lkc3;

    .line 224
    .line 225
    iget-object v1, v0, Lkc3;->a:Ljava/lang/String;

    .line 226
    .line 227
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    check-cast v1, Lkc3;

    .line 232
    .line 233
    if-eqz v1, :cond_a

    .line 234
    .line 235
    invoke-virtual {v0, v1}, Lkc3;->b(Lkc3;)Lkc3;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    :cond_a
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    goto :goto_4

    .line 243
    :cond_b
    return-object p0
.end method

.method public final x(Ljava/util/List;Ln81;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Lja3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lja3;

    .line 7
    .line 8
    iget v1, v0, Lja3;->q:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lja3;->q:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lja3;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lja3;-><init>(Lvb3;Ln81;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lja3;->o:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, Ly91;->i:Ly91;

    .line 28
    .line 29
    iget v2, v0, Lja3;->q:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    const/4 v4, 0x0

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    if-ne v2, v3, :cond_1

    .line 36
    .line 37
    iget-object p1, v0, Lja3;->n:Ljava/util/Iterator;

    .line 38
    .line 39
    iget-object v2, v0, Lja3;->m:Ljava/util/HashMap;

    .line 40
    .line 41
    iget-object v4, v0, Lja3;->l:Ljava/util/List;

    .line 42
    .line 43
    :try_start_0
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    .line 45
    .line 46
    goto/16 :goto_6

    .line 47
    .line 48
    :catchall_0
    move-exception p2

    .line 49
    goto/16 :goto_7

    .line 50
    .line 51
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v4

    .line 57
    :cond_2
    invoke-static {p2}, Lul2;->O0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-instance p2, Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 63
    .line 64
    .line 65
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-eqz v5, :cond_5

    .line 74
    .line 75
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    move-object v6, v5

    .line 80
    check-cast v6, Lkc3;

    .line 81
    .line 82
    iget-boolean v7, v6, Lkc3;->m:Z

    .line 83
    .line 84
    iget-object v6, v6, Lkc3;->b:Ljava/lang/String;

    .line 85
    .line 86
    if-nez v7, :cond_4

    .line 87
    .line 88
    invoke-static {v6}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 89
    .line 90
    .line 91
    move-result v7

    .line 92
    if-nez v7, :cond_4

    .line 93
    .line 94
    const-string v7, "\u672a\u77e5\u6b4c\u66f2"

    .line 95
    .line 96
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v6

    .line 100
    if-eqz v6, :cond_3

    .line 101
    .line 102
    :cond_4
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_5
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    if-eqz v2, :cond_6

    .line 111
    .line 112
    goto :goto_4

    .line 113
    :cond_6
    new-instance v2, Ljava/util/ArrayList;

    .line 114
    .line 115
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v5

    .line 122
    const/4 v6, 0x0

    .line 123
    :cond_7
    :goto_2
    if-ge v6, v5, :cond_9

    .line 124
    .line 125
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v7

    .line 129
    add-int/lit8 v6, v6, 0x1

    .line 130
    .line 131
    check-cast v7, Lkc3;

    .line 132
    .line 133
    iget-object v7, v7, Lkc3;->e:Ljava/lang/String;

    .line 134
    .line 135
    invoke-static {v7}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 136
    .line 137
    .line 138
    move-result v8

    .line 139
    if-nez v8, :cond_8

    .line 140
    .line 141
    const-string v8, "0"

    .line 142
    .line 143
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v8

    .line 147
    if-nez v8, :cond_8

    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_8
    move-object v7, v4

    .line 151
    :goto_3
    if-eqz v7, :cond_7

    .line 152
    .line 153
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    goto :goto_2

    .line 157
    :cond_9
    invoke-static {v2}, Lwx0;->S0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 158
    .line 159
    .line 160
    move-result-object p2

    .line 161
    const/4 v2, 0x6

    .line 162
    invoke-static {p2, v2}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 167
    .line 168
    .line 169
    move-result v2

    .line 170
    if-eqz v2, :cond_a

    .line 171
    .line 172
    :goto_4
    return-object p1

    .line 173
    :cond_a
    new-instance v2, Ljava/util/HashMap;

    .line 174
    .line 175
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 176
    .line 177
    .line 178
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 179
    .line 180
    .line 181
    move-result-object p2

    .line 182
    move-object v9, p2

    .line 183
    move-object p2, p1

    .line 184
    move-object p1, v9

    .line 185
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v4

    .line 189
    if-eqz v4, :cond_e

    .line 190
    .line 191
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v4

    .line 195
    check-cast v4, Ljava/lang/String;

    .line 196
    .line 197
    :try_start_1
    iput-object p2, v0, Lja3;->l:Ljava/util/List;

    .line 198
    .line 199
    iput-object v2, v0, Lja3;->m:Ljava/util/HashMap;

    .line 200
    .line 201
    iput-object p1, v0, Lja3;->n:Ljava/util/Iterator;

    .line 202
    .line 203
    iput v3, v0, Lja3;->q:I

    .line 204
    .line 205
    const/16 v5, 0xc8

    .line 206
    .line 207
    invoke-virtual {p0, v4, v3, v5, v0}, Lvb3;->f(Ljava/lang/String;IILn81;)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 211
    if-ne v4, v1, :cond_b

    .line 212
    .line 213
    return-object v1

    .line 214
    :cond_b
    move-object v9, v4

    .line 215
    move-object v4, p2

    .line 216
    move-object p2, v9

    .line 217
    :goto_6
    :try_start_2
    check-cast p2, Lvw0;

    .line 218
    .line 219
    iget-object p2, p2, Lvw0;->a:Ljava/util/List;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 220
    .line 221
    goto :goto_8

    .line 222
    :catchall_1
    move-exception v4

    .line 223
    move-object v9, v4

    .line 224
    move-object v4, p2

    .line 225
    move-object p2, v9

    .line 226
    :goto_7
    invoke-static {p2}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 227
    .line 228
    .line 229
    move-result-object p2

    .line 230
    :goto_8
    instance-of v5, p2, Luy5;

    .line 231
    .line 232
    if-eqz v5, :cond_c

    .line 233
    .line 234
    sget-object p2, Lby1;->i:Lby1;

    .line 235
    .line 236
    :cond_c
    check-cast p2, Ljava/lang/Iterable;

    .line 237
    .line 238
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 239
    .line 240
    .line 241
    move-result-object p2

    .line 242
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 243
    .line 244
    .line 245
    move-result v5

    .line 246
    if-eqz v5, :cond_d

    .line 247
    .line 248
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v5

    .line 252
    check-cast v5, Lkc3;

    .line 253
    .line 254
    iget-object v6, v5, Lkc3;->a:Ljava/lang/String;

    .line 255
    .line 256
    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    goto :goto_9

    .line 260
    :cond_d
    move-object p2, v4

    .line 261
    goto :goto_5

    .line 262
    :cond_e
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 263
    .line 264
    .line 265
    move-result p0

    .line 266
    if-eqz p0, :cond_f

    .line 267
    .line 268
    return-object p2

    .line 269
    :cond_f
    new-instance p0, Ljava/util/ArrayList;

    .line 270
    .line 271
    const/16 p1, 0xa

    .line 272
    .line 273
    invoke-static {p2, p1}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 274
    .line 275
    .line 276
    move-result p1

    .line 277
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    .line 278
    .line 279
    .line 280
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 281
    .line 282
    .line 283
    move-result-object p1

    .line 284
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 285
    .line 286
    .line 287
    move-result p2

    .line 288
    if-eqz p2, :cond_11

    .line 289
    .line 290
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object p2

    .line 294
    check-cast p2, Lkc3;

    .line 295
    .line 296
    iget-object v0, p2, Lkc3;->a:Ljava/lang/String;

    .line 297
    .line 298
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v0

    .line 302
    check-cast v0, Lkc3;

    .line 303
    .line 304
    if-eqz v0, :cond_10

    .line 305
    .line 306
    invoke-virtual {p2, v0}, Lkc3;->b(Lkc3;)Lkc3;

    .line 307
    .line 308
    .line 309
    move-result-object p2

    .line 310
    :cond_10
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 311
    .line 312
    .line 313
    goto :goto_a

    .line 314
    :cond_11
    return-object p0
.end method

.method public final x0(IIZLn81;)Ljava/io/Serializable;
    .locals 8

    .line 1
    instance-of v0, p4, Lrb3;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lrb3;

    .line 7
    .line 8
    iget v1, v0, Lrb3;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lrb3;->n:I

    .line 18
    .line 19
    :goto_0
    move-object v5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lrb3;

    .line 22
    .line 23
    invoke-direct {v0, p0, p4}, Lrb3;-><init>(Lvb3;Ln81;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p4, v5, Lrb3;->l:Ljava/lang/Object;

    .line 28
    .line 29
    sget-object v0, Ly91;->i:Ly91;

    .line 30
    .line 31
    iget v1, v5, Lrb3;->n:I

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-ne v1, v2, :cond_1

    .line 38
    .line 39
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    move-object v1, p0

    .line 43
    goto :goto_2

    .line 44
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {p0}, Lci0;->p(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    return-object v7

    .line 50
    :cond_2
    invoke-static {p4}, Lul2;->O0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    new-instance p4, Lm45;

    .line 58
    .line 59
    const-string v1, "page"

    .line 60
    .line 61
    invoke-direct {p4, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    new-instance p2, Lm45;

    .line 69
    .line 70
    const-string v1, "pagesize"

    .line 71
    .line 72
    invoke-direct {p2, v1, p1}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    filled-new-array {p4, p2}, [Lm45;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-static {p1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    iput v2, v5, Lrb3;->n:I

    .line 84
    .line 85
    const-string v2, "/user/playlist"

    .line 86
    .line 87
    const/16 v6, 0x8

    .line 88
    .line 89
    move-object v1, p0

    .line 90
    move v4, p3

    .line 91
    invoke-static/range {v1 .. v6}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p4

    .line 95
    if-ne p4, v0, :cond_3

    .line 96
    .line 97
    return-object v0

    .line 98
    :cond_3
    :goto_2
    check-cast p4, Lorg/json/JSONObject;

    .line 99
    .line 100
    if-nez p4, :cond_4

    .line 101
    .line 102
    sget-object p0, Lby1;->i:Lby1;

    .line 103
    .line 104
    return-object p0

    .line 105
    :cond_4
    const-string p0, "data"

    .line 106
    .line 107
    invoke-virtual {p4, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    const-string p1, "total_ver"

    .line 112
    .line 113
    const-wide/16 p2, 0x0

    .line 114
    .line 115
    if-eqz p0, :cond_6

    .line 116
    .line 117
    invoke-virtual {p0, p1, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 118
    .line 119
    .line 120
    move-result-wide v2

    .line 121
    new-instance p0, Ljava/lang/Long;

    .line 122
    .line 123
    invoke-direct {p0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    .line 127
    .line 128
    .line 129
    move-result-wide v2

    .line 130
    cmp-long v0, v2, p2

    .line 131
    .line 132
    if-lez v0, :cond_5

    .line 133
    .line 134
    move-object v7, p0

    .line 135
    :cond_5
    if-eqz v7, :cond_6

    .line 136
    .line 137
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 138
    .line 139
    .line 140
    move-result-wide p0

    .line 141
    goto :goto_3

    .line 142
    :cond_6
    invoke-virtual {p4, p1, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 143
    .line 144
    .line 145
    move-result-wide p0

    .line 146
    :goto_3
    cmp-long p2, p0, p2

    .line 147
    .line 148
    if-lez p2, :cond_7

    .line 149
    .line 150
    iput-wide p0, v1, Lvb3;->g:J

    .line 151
    .line 152
    :cond_7
    const-string p0, "list"

    .line 153
    .line 154
    const-string p1, "lists"

    .line 155
    .line 156
    const-string p2, "info"

    .line 157
    .line 158
    filled-new-array {p2, p0, p1}, [Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    invoke-static {p4, p0}, Lvb3;->f0(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    invoke-static {p0}, Lvb3;->u0(Lorg/json/JSONArray;)Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    check-cast p0, Ljava/io/Serializable;

    .line 171
    .line 172
    return-object p0
.end method

.method public final y0(Ln81;)Ljava/lang/Object;
    .locals 23

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    instance-of v1, v0, Lsb3;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lsb3;

    .line 9
    .line 10
    iget v2, v1, Lsb3;->n:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Lsb3;->n:I

    .line 20
    .line 21
    move-object/from16 v2, p0

    .line 22
    .line 23
    :goto_0
    move-object v6, v1

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    new-instance v1, Lsb3;

    .line 26
    .line 27
    move-object/from16 v2, p0

    .line 28
    .line 29
    invoke-direct {v1, v2, v0}, Lsb3;-><init>(Lvb3;Ln81;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :goto_1
    iget-object v0, v6, Lsb3;->l:Ljava/lang/Object;

    .line 34
    .line 35
    sget-object v1, Ly91;->i:Ly91;

    .line 36
    .line 37
    iget v3, v6, Lsb3;->n:I

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    const/4 v9, 0x1

    .line 41
    if-eqz v3, :cond_2

    .line 42
    .line 43
    if-ne v3, v9, :cond_1

    .line 44
    .line 45
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v8

    .line 55
    :cond_2
    invoke-static {v0}, Lul2;->O0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iput v9, v6, Lsb3;->n:I

    .line 59
    .line 60
    const-string v3, "/user/vip/detail"

    .line 61
    .line 62
    const/4 v4, 0x0

    .line 63
    const/4 v5, 0x0

    .line 64
    const/16 v7, 0xe

    .line 65
    .line 66
    invoke-static/range {v2 .. v7}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    if-ne v0, v1, :cond_3

    .line 71
    .line 72
    return-object v1

    .line 73
    :cond_3
    :goto_2
    check-cast v0, Lorg/json/JSONObject;

    .line 74
    .line 75
    if-nez v0, :cond_4

    .line 76
    .line 77
    new-instance v1, Lmx0;

    .line 78
    .line 79
    const/4 v5, 0x0

    .line 80
    const/16 v6, 0x1f

    .line 81
    .line 82
    const/4 v2, 0x0

    .line 83
    const/4 v3, 0x0

    .line 84
    const/4 v4, 0x0

    .line 85
    invoke-direct/range {v1 .. v6}, Lmx0;-><init>(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 86
    .line 87
    .line 88
    return-object v1

    .line 89
    :cond_4
    const-string v1, "data"

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    if-nez v1, :cond_5

    .line 96
    .line 97
    move-object v1, v0

    .line 98
    :cond_5
    const-string v2, "is_vip"

    .line 99
    .line 100
    const/4 v3, 0x0

    .line 101
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-ne v0, v9, :cond_6

    .line 106
    .line 107
    move v0, v9

    .line 108
    goto :goto_3

    .line 109
    :cond_6
    move v0, v3

    .line 110
    :goto_3
    const-string v4, "busi_vip"

    .line 111
    .line 112
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    const-string v5, ""

    .line 117
    .line 118
    if-eqz v4, :cond_13

    .line 119
    .line 120
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    move v7, v3

    .line 125
    move-object v10, v5

    .line 126
    move-object v11, v10

    .line 127
    move-object v12, v11

    .line 128
    move-object v13, v8

    .line 129
    :goto_4
    if-ge v7, v6, :cond_12

    .line 130
    .line 131
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 132
    .line 133
    .line 134
    move-result-object v14

    .line 135
    if-nez v14, :cond_7

    .line 136
    .line 137
    goto/16 :goto_7

    .line 138
    .line 139
    :cond_7
    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 140
    .line 141
    .line 142
    move-result v15

    .line 143
    if-ne v15, v9, :cond_11

    .line 144
    .line 145
    const-string v0, "product_type"

    .line 146
    .line 147
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 152
    .line 153
    .line 154
    move-result v15

    .line 155
    if-eqz v15, :cond_8

    .line 156
    .line 157
    const-string v0, "productType"

    .line 158
    .line 159
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    :cond_8
    move-object v15, v0

    .line 164
    const-string v0, "vip_end_time"

    .line 165
    .line 166
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 171
    .line 172
    .line 173
    move-result v16

    .line 174
    if-eqz v16, :cond_9

    .line 175
    .line 176
    const-string v0, "end_time"

    .line 177
    .line 178
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    :cond_9
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 183
    .line 184
    .line 185
    move-result v16

    .line 186
    if-eqz v16, :cond_a

    .line 187
    .line 188
    const-string v0, "vip_end_time_str"

    .line 189
    .line 190
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    :cond_a
    move-object v14, v0

    .line 195
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    invoke-static {v14}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    const/16 v3, 0x54

    .line 207
    .line 208
    const/16 v8, 0x20

    .line 209
    .line 210
    invoke-static {v0, v3, v8}, Lfs6;->t0(Ljava/lang/String;CC)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    const/16 v9, 0x13

    .line 215
    .line 216
    invoke-static {v9, v0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    :try_start_0
    invoke-virtual {v0, v8, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 225
    .line 226
    .line 227
    invoke-static {v0}, Ljava/time/LocalDateTime;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDateTime;

    .line 228
    .line 229
    .line 230
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 231
    goto :goto_5

    .line 232
    :catchall_0
    move-exception v0

    .line 233
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    :goto_5
    instance-of v3, v0, Luy5;

    .line 238
    .line 239
    if-eqz v3, :cond_b

    .line 240
    .line 241
    const/4 v0, 0x0

    .line 242
    :cond_b
    check-cast v0, Ljava/time/LocalDateTime;

    .line 243
    .line 244
    if-nez v0, :cond_d

    .line 245
    .line 246
    :try_start_1
    invoke-static {v14}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 247
    .line 248
    .line 249
    move-result-object v0

    .line 250
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object v0

    .line 254
    invoke-static {v0}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    invoke-virtual {v0}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    .line 259
    .line 260
    .line 261
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 262
    goto :goto_6

    .line 263
    :catchall_1
    move-exception v0

    .line 264
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    :goto_6
    instance-of v3, v0, Luy5;

    .line 269
    .line 270
    if-eqz v3, :cond_c

    .line 271
    .line 272
    const/4 v0, 0x0

    .line 273
    :cond_c
    check-cast v0, Ljava/time/LocalDateTime;

    .line 274
    .line 275
    :cond_d
    const-string v3, "svip"

    .line 276
    .line 277
    invoke-static {v15, v3}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v3

    .line 281
    if-eqz v3, :cond_e

    .line 282
    .line 283
    const-string v10, "\u6982\u5ff5\u7248VIP"

    .line 284
    .line 285
    move-object v11, v15

    .line 286
    :cond_e
    if-eqz v0, :cond_10

    .line 287
    .line 288
    if-eqz v13, :cond_f

    .line 289
    .line 290
    invoke-virtual {v0, v13}, Ljava/time/LocalDateTime;->isAfter(Ljava/time/chrono/ChronoLocalDateTime;)Z

    .line 291
    .line 292
    .line 293
    move-result v3

    .line 294
    if-eqz v3, :cond_10

    .line 295
    .line 296
    :cond_f
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->toLocalDate()Ljava/time/LocalDate;

    .line 297
    .line 298
    .line 299
    move-result-object v3

    .line 300
    invoke-virtual {v3}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v12

    .line 304
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 305
    .line 306
    .line 307
    move-object v13, v0

    .line 308
    :cond_10
    const/4 v0, 0x1

    .line 309
    :cond_11
    :goto_7
    add-int/lit8 v7, v7, 0x1

    .line 310
    .line 311
    const/4 v3, 0x0

    .line 312
    const/4 v8, 0x0

    .line 313
    const/4 v9, 0x1

    .line 314
    goto/16 :goto_4

    .line 315
    .line 316
    :cond_12
    move-object v14, v11

    .line 317
    move-object/from16 v16, v12

    .line 318
    .line 319
    goto :goto_8

    .line 320
    :cond_13
    move-object v10, v5

    .line 321
    move-object v14, v10

    .line 322
    move-object/from16 v16, v14

    .line 323
    .line 324
    :goto_8
    if-nez v0, :cond_14

    .line 325
    .line 326
    new-instance v17, Lmx0;

    .line 327
    .line 328
    const/16 v21, 0x0

    .line 329
    .line 330
    const/16 v22, 0x1f

    .line 331
    .line 332
    const/16 v18, 0x0

    .line 333
    .line 334
    const/16 v19, 0x0

    .line 335
    .line 336
    const/16 v20, 0x0

    .line 337
    .line 338
    invoke-direct/range {v17 .. v22}, Lmx0;-><init>(Ljava/lang/String;ILjava/lang/String;ZI)V

    .line 339
    .line 340
    .line 341
    return-object v17

    .line 342
    :cond_14
    invoke-static {v10}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 343
    .line 344
    .line 345
    move-result v0

    .line 346
    if-eqz v0, :cond_17

    .line 347
    .line 348
    const-string v0, "vip_name"

    .line 349
    .line 350
    const-string v2, "vip_label"

    .line 351
    .line 352
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    invoke-static {v1, v0}, Lvb3;->y(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    if-nez v0, :cond_15

    .line 361
    .line 362
    goto :goto_9

    .line 363
    :cond_15
    move-object v5, v0

    .line 364
    :goto_9
    invoke-static {v5}, Lvb3;->t0(Ljava/lang/String;)Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v0

    .line 368
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 369
    .line 370
    .line 371
    move-result v2

    .line 372
    if-eqz v2, :cond_16

    .line 373
    .line 374
    const-string v0, "VIP"

    .line 375
    .line 376
    :cond_16
    move-object v10, v0

    .line 377
    :cond_17
    move-object v12, v10

    .line 378
    const-string v0, "vip_level"

    .line 379
    .line 380
    const-string v2, "level"

    .line 381
    .line 382
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v0

    .line 386
    invoke-static {v1, v0}, Lvb3;->A(Lorg/json/JSONObject;[Ljava/lang/String;)J

    .line 387
    .line 388
    .line 389
    move-result-wide v0

    .line 390
    long-to-int v13, v0

    .line 391
    new-instance v11, Lmx0;

    .line 392
    .line 393
    const/4 v15, 0x1

    .line 394
    invoke-direct/range {v11 .. v16}, Lmx0;-><init>(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V

    .line 395
    .line 396
    .line 397
    return-object v11
.end method

.method public final z0(Ljava/lang/String;Ln81;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    instance-of v2, v1, Ltb3;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Ltb3;

    .line 11
    .line 12
    iget v3, v2, Ltb3;->n:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Ltb3;->n:I

    .line 22
    .line 23
    :goto_0
    move-object v4, v2

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    new-instance v2, Ltb3;

    .line 26
    .line 27
    invoke-direct {v2, v0, v1}, Ltb3;-><init>(Lvb3;Ln81;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :goto_1
    iget-object v1, v4, Ltb3;->l:Ljava/lang/Object;

    .line 32
    .line 33
    sget-object v6, Ly91;->i:Ly91;

    .line 34
    .line 35
    iget v2, v4, Ltb3;->n:I

    .line 36
    .line 37
    const-string v7, "timestamp"

    .line 38
    .line 39
    const/4 v8, 0x2

    .line 40
    const/4 v3, 0x1

    .line 41
    if-eqz v2, :cond_3

    .line 42
    .line 43
    if-eq v2, v3, :cond_2

    .line 44
    .line 45
    if-ne v2, v8, :cond_1

    .line 46
    .line 47
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_4

    .line 51
    .line 52
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {v0}, Lci0;->p(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const/4 v0, 0x0

    .line 58
    return-object v0

    .line 59
    :cond_2
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_3
    invoke-static {v1}, Lul2;->O0(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    new-instance v1, Lm45;

    .line 67
    .line 68
    const-string v2, "uuid"

    .line 69
    .line 70
    move-object/from16 v5, p1

    .line 71
    .line 72
    invoke-direct {v1, v2, v5}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 76
    .line 77
    .line 78
    move-result-wide v9

    .line 79
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    new-instance v5, Lm45;

    .line 84
    .line 85
    invoke-direct {v5, v7, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    filled-new-array {v1, v5}, [Lm45;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-static {v1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    iput v3, v4, Ltb3;->n:I

    .line 97
    .line 98
    const-string v1, "/login/wx/check"

    .line 99
    .line 100
    const/4 v3, 0x0

    .line 101
    const/16 v5, 0xc

    .line 102
    .line 103
    invoke-static/range {v0 .. v5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    if-ne v1, v6, :cond_4

    .line 108
    .line 109
    goto/16 :goto_3

    .line 110
    .line 111
    :cond_4
    :goto_2
    check-cast v1, Lorg/json/JSONObject;

    .line 112
    .line 113
    if-nez v1, :cond_5

    .line 114
    .line 115
    new-instance v9, Ldc3;

    .line 116
    .line 117
    const-string v14, ""

    .line 118
    .line 119
    const-wide/16 v12, 0x0

    .line 120
    .line 121
    const/4 v10, 0x0

    .line 122
    const-string v11, "\u7f51\u7edc\u9519\u8bef"

    .line 123
    .line 124
    move-object v15, v14

    .line 125
    move-object/from16 v16, v14

    .line 126
    .line 127
    invoke-direct/range {v9 .. v16}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    return-object v9

    .line 131
    :cond_5
    const-string v2, "errcode"

    .line 132
    .line 133
    const/4 v3, 0x0

    .line 134
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    const-string v3, "wx_errcode"

    .line 139
    .line 140
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    const/16 v3, 0x198

    .line 145
    .line 146
    if-eq v2, v3, :cond_b

    .line 147
    .line 148
    packed-switch v2, :pswitch_data_0

    .line 149
    .line 150
    .line 151
    const-string v2, "token"

    .line 152
    .line 153
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 161
    .line 162
    .line 163
    move-result v2

    .line 164
    if-nez v2, :cond_6

    .line 165
    .line 166
    invoke-virtual {v0, v1}, Lvb3;->P(Lorg/json/JSONObject;)Ldc3;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    return-object v0

    .line 171
    :cond_6
    new-instance v1, Ldc3;

    .line 172
    .line 173
    const-string v6, ""

    .line 174
    .line 175
    const-wide/16 v4, 0x0

    .line 176
    .line 177
    const/4 v2, 0x0

    .line 178
    const-string v3, "\u7b49\u5f85\u626b\u7801"

    .line 179
    .line 180
    move-object v7, v6

    .line 181
    move-object v8, v6

    .line 182
    invoke-direct/range {v1 .. v8}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    return-object v1

    .line 186
    :pswitch_0
    const-string v2, "wx_code"

    .line 187
    .line 188
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 193
    .line 194
    .line 195
    move-result v3

    .line 196
    const-string v5, "code"

    .line 197
    .line 198
    if-eqz v3, :cond_7

    .line 199
    .line 200
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    :cond_7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 205
    .line 206
    .line 207
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 208
    .line 209
    .line 210
    move-result v1

    .line 211
    if-eqz v1, :cond_8

    .line 212
    .line 213
    new-instance v9, Ldc3;

    .line 214
    .line 215
    const-string v14, ""

    .line 216
    .line 217
    const-wide/16 v12, 0x0

    .line 218
    .line 219
    const/4 v10, 0x0

    .line 220
    const-string v11, "\u767b\u5f55\u72b6\u6001\u5f02\u5e38"

    .line 221
    .line 222
    move-object v15, v14

    .line 223
    move-object/from16 v16, v14

    .line 224
    .line 225
    invoke-direct/range {v9 .. v16}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    return-object v9

    .line 229
    :cond_8
    new-instance v1, Lm45;

    .line 230
    .line 231
    invoke-direct {v1, v5, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 232
    .line 233
    .line 234
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 235
    .line 236
    .line 237
    move-result-wide v2

    .line 238
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    new-instance v3, Lm45;

    .line 243
    .line 244
    invoke-direct {v3, v7, v2}, Lm45;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 245
    .line 246
    .line 247
    filled-new-array {v1, v3}, [Lm45;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    invoke-static {v1}, Lq34;->g0([Lm45;)Ljava/util/Map;

    .line 252
    .line 253
    .line 254
    move-result-object v2

    .line 255
    iput v8, v4, Ltb3;->n:I

    .line 256
    .line 257
    const-string v1, "/login/openplat"

    .line 258
    .line 259
    const/4 v3, 0x0

    .line 260
    const/16 v5, 0xc

    .line 261
    .line 262
    invoke-static/range {v0 .. v5}, Lvb3;->D(Lvb3;Ljava/lang/String;Ljava/util/Map;ZLn81;I)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v1

    .line 266
    if-ne v1, v6, :cond_9

    .line 267
    .line 268
    :goto_3
    return-object v6

    .line 269
    :cond_9
    :goto_4
    check-cast v1, Lorg/json/JSONObject;

    .line 270
    .line 271
    if-nez v1, :cond_a

    .line 272
    .line 273
    new-instance v2, Ldc3;

    .line 274
    .line 275
    const-string v7, ""

    .line 276
    .line 277
    const-wide/16 v5, 0x0

    .line 278
    .line 279
    const/4 v3, 0x0

    .line 280
    const-string v4, "\u767b\u5f55\u7ed3\u679c\u4ea4\u6362\u5931\u8d25"

    .line 281
    .line 282
    move-object v8, v7

    .line 283
    move-object v9, v7

    .line 284
    invoke-direct/range {v2 .. v9}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    .line 286
    .line 287
    return-object v2

    .line 288
    :cond_a
    invoke-virtual {v0, v1}, Lvb3;->P(Lorg/json/JSONObject;)Ldc3;

    .line 289
    .line 290
    .line 291
    move-result-object v0

    .line 292
    return-object v0

    .line 293
    :pswitch_1
    new-instance v1, Ldc3;

    .line 294
    .line 295
    const-string v6, ""

    .line 296
    .line 297
    const-wide/16 v4, 0x0

    .line 298
    .line 299
    const/4 v2, 0x0

    .line 300
    const-string v3, "\u5df2\u626b\u7801\uff0c\u8bf7\u5728\u5fae\u4fe1\u786e\u8ba4"

    .line 301
    .line 302
    move-object v7, v6

    .line 303
    move-object v8, v6

    .line 304
    invoke-direct/range {v1 .. v8}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    return-object v1

    .line 308
    :pswitch_2
    new-instance v2, Ldc3;

    .line 309
    .line 310
    const-string v7, ""

    .line 311
    .line 312
    const-wide/16 v5, 0x0

    .line 313
    .line 314
    const/4 v3, 0x0

    .line 315
    const-string v4, "\u5df2\u62d2\u7edd\u6388\u6743"

    .line 316
    .line 317
    move-object v8, v7

    .line 318
    move-object v9, v7

    .line 319
    invoke-direct/range {v2 .. v9}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    return-object v2

    .line 323
    :pswitch_3
    new-instance v3, Ldc3;

    .line 324
    .line 325
    const-string v8, ""

    .line 326
    .line 327
    const-wide/16 v6, 0x0

    .line 328
    .line 329
    const/4 v4, 0x0

    .line 330
    const-string v5, "\u4e8c\u7ef4\u7801\u5df2\u8fc7\u671f"

    .line 331
    .line 332
    move-object v9, v8

    .line 333
    move-object v10, v8

    .line 334
    invoke-direct/range {v3 .. v10}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    .line 336
    .line 337
    return-object v3

    .line 338
    :cond_b
    new-instance v4, Ldc3;

    .line 339
    .line 340
    const-string v9, ""

    .line 341
    .line 342
    const-wide/16 v7, 0x0

    .line 343
    .line 344
    const/4 v5, 0x0

    .line 345
    const-string v6, "\u7b49\u5f85\u626b\u7801"

    .line 346
    .line 347
    move-object v10, v9

    .line 348
    move-object v11, v9

    .line 349
    invoke-direct/range {v4 .. v11}, Ldc3;-><init>(ZLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    return-object v4

    .line 353
    :pswitch_data_0
    .packed-switch 0x192
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
