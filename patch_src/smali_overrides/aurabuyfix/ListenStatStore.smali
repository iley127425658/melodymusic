.class public final Laurabuyfix/ListenStatStore;
.super Ljava/lang/Object;
.source "ListenStatStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ListenStatStore$Ev;
    }
.end annotation


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "aura_listen_stat.db"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dateKeyOf(J)Ljava/lang/String;
    .registers 6

    .line 42
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    const-wide/32 v2, 0xdbba00

    sub-long/2addr p0, v2

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "ALTER TABLE play_event ADD COLUMN "

    .line 70
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method

.method public static declared-synchronized insertEvent(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)Z
    .registers 24

    const-class v1, Laurabuyfix/ListenStatStore;

    monitor-enter v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 82
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ListenStatStore;->openDb(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_81

    .line 83
    :try_start_d
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 84
    const-string v5, "ts"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 85
    const-string v5, "date_key"

    invoke-static {p1, p2}, Laurabuyfix/ListenStatStore;->dateKeyOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string v5, "song_key"

    move-object v6, p3

    invoke-virtual {v0, v5, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    const-string v5, "title"

    move-object v6, p4

    invoke-virtual {v0, v5, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string v5, "artists_json"

    move-object v6, p6

    invoke-virtual {v0, v5, p6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v5, "album"

    move-object/from16 v6, p7

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v5, "source"

    move-object/from16 v6, p8

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v5, "mid"

    move-object/from16 v6, p9

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v5, "duration_ms"

    invoke-static/range {p11 .. p12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 93
    const-string v5, "listened_ms"

    invoke-static/range {p13 .. p14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 94
    const-string v5, "artist_text"

    move-object v6, p5

    invoke-virtual {v0, v5, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v5, "artwork"

    move-object/from16 v6, p10

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v5, "play_event"

    invoke-virtual {v4, v5, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v5
    :try_end_70
    .catchall {:try_start_d .. :try_end_70} :catchall_7e

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_77

    const/4 v2, 0x1

    :cond_77
    if-eqz v4, :cond_7c

    .line 102
    :try_start_79
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_7c

    .line 97
    :catchall_7c
    :cond_7c
    monitor-exit v1

    return v2

    :catchall_7e
    move-exception v0

    move-object v3, v4

    goto :goto_82

    :catchall_81
    move-exception v0

    .line 99
    :goto_82
    :try_start_82
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_85

    :catchall_85
    if-eqz v3, :cond_8a

    .line 102
    :try_start_87
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8a

    .line 100
    :catchall_8a
    :cond_8a
    monitor-exit v1

    return v2
.end method

.method private static openDb(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;
    .registers 3

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "aura_listen_stat.db"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 47
    invoke-static {v0, p0}, Landroid/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 48
    const-string v0, "CREATE TABLE IF NOT EXISTS play_event (id INTEGER PRIMARY KEY AUTOINCREMENT, ts INTEGER NOT NULL, date_key TEXT NOT NULL, song_key TEXT NOT NULL, title TEXT, artists_json TEXT, album TEXT, source TEXT, mid TEXT, duration_ms INTEGER NOT NULL, listened_ms INTEGER NOT NULL)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 60
    const-string v0, "artist_text"

    const-string v1, "TEXT"

    invoke-static {p0, v0, v1}, Laurabuyfix/ListenStatStore;->ensureColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "artwork"

    invoke-static {p0, v0, v1}, Laurabuyfix/ListenStatStore;->ensureColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_play_event_date_key ON play_event(date_key)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 63
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_play_event_song_key ON play_event(song_key)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 64
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_play_event_ts ON play_event(ts)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-object p0
.end method

.method public static queryAll(Landroid/content/Context;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/ListenStatStore$Ev;",
            ">;"
        }
    .end annotation

    const-wide v3, 0x7fffffffffffffffL

    const/4 v5, 0x0

    const-wide/16 v1, 0x0

    move-object v0, p0

    .line 111
    invoke-static/range {v0 .. v5}, Laurabuyfix/ListenStatStore;->queryWhere(Landroid/content/Context;JJZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static queryRange(Landroid/content/Context;JJ)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "JJ)",
            "Ljava/util/List<",
            "Laurabuyfix/ListenStatStore$Ev;",
            ">;"
        }
    .end annotation

    const/4 v5, 0x1

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    .line 107
    invoke-static/range {v0 .. v5}, Laurabuyfix/ListenStatStore;->queryWhere(Landroid/content/Context;JJZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static queryWhere(Landroid/content/Context;JJZ)Ljava/util/List;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "JJZ)",
            "Ljava/util/List<",
            "Laurabuyfix/ListenStatStore$Ev;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 119
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ListenStatStore;->openDb(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v11
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_dc

    if-eqz p5, :cond_17

    .line 120
    :try_start_10
    const-string v0, "ts >= ? AND ts < ?"

    move-object v6, v0

    goto :goto_18

    :catchall_14
    move-exception v0

    goto/16 :goto_de

    :cond_17
    move-object v6, v2

    :goto_18
    if-eqz p5, :cond_28

    .line 121
    invoke-static/range {p1 .. p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p3 .. p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    goto :goto_29

    :cond_28
    move-object v7, v2

    .line 122
    :goto_29
    const-string v4, "play_event"

    const-string v12, "id"

    const-string v13, "ts"

    const-string v14, "date_key"

    const-string v15, "song_key"

    const-string v16, "title"

    const-string v17, "artists_json"

    const-string v18, "album"

    const-string v19, "source"

    const-string v20, "mid"

    const-string v21, "duration_ms"

    const-string v22, "listened_ms"

    const-string v23, "artist_text"

    const-string v24, "artwork"

    filled-new-array/range {v12 .. v24}, [Ljava/lang/String;

    move-result-object v5

    const-string v10, "ts ASC"

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 126
    :goto_52
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 127
    new-instance v0, Laurabuyfix/ListenStatStore$Ev;

    invoke-direct {v0}, Laurabuyfix/ListenStatStore$Ev;-><init>()V

    const/4 v3, 0x0

    .line 128
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Laurabuyfix/ListenStatStore$Ev;->id:J

    const/4 v3, 0x1

    .line 129
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Laurabuyfix/ListenStatStore$Ev;->ts:J

    const/4 v3, 0x2

    .line 130
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    const/4 v3, 0x3

    .line 131
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    const/4 v3, 0x4

    .line 132
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->title:Ljava/lang/String;

    const/4 v3, 0x5

    .line 133
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->artistsJson:Ljava/lang/String;

    const/4 v3, 0x6

    .line 134
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->album:Ljava/lang/String;

    const/4 v3, 0x7

    .line 135
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->source:Ljava/lang/String;

    const/16 v3, 0x8

    .line 136
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;

    const/16 v3, 0x9

    .line 137
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Laurabuyfix/ListenStatStore$Ev;->durMs:J

    const/16 v3, 0xa

    .line 138
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Laurabuyfix/ListenStatStore$Ev;->listenedMs:J

    const/16 v3, 0xb

    .line 139
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    const/16 v3, 0xc

    .line 140
    invoke-static {v2, v3}, Laurabuyfix/ListenStatStore;->str(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->artwork:Ljava/lang/String;

    .line 141
    iget-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_cd

    iget-wide v3, v0, Laurabuyfix/ListenStatStore$Ev;->ts:J

    invoke-static {v3, v4}, Laurabuyfix/ListenStatStore;->dateKeyOf(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    .line 142
    :cond_cd
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_d0
    .catchall {:try_start_10 .. :try_end_d0} :catchall_14

    goto :goto_52

    :cond_d1
    if-eqz v2, :cond_d6

    .line 147
    :try_start_d3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_d6

    :catchall_d6
    :cond_d6
    if-eqz v11, :cond_e9

    .line 148
    :goto_d8
    :try_start_d8
    invoke-virtual {v11}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_e9

    goto :goto_e9

    :catchall_dc
    move-exception v0

    move-object v11, v2

    .line 145
    :goto_de
    :try_start_de
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_e1
    .catchall {:try_start_de .. :try_end_e1} :catchall_e1

    :catchall_e1
    if-eqz v2, :cond_e6

    .line 147
    :try_start_e3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e6

    :catchall_e6
    :cond_e6
    if-eqz v11, :cond_e9

    goto :goto_d8

    :catchall_e9
    :cond_e9
    :goto_e9
    return-object v1
.end method

.method private static str(Landroid/database/Cursor;I)Ljava/lang/String;
    .registers 2

    .line 154
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    .line 155
    const-string p0, ""

    :cond_8
    return-object p0
.end method
