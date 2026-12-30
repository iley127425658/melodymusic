.class public final Laurabuyfix/ListenStatEngine;
.super Ljava/lang/Object;
.source "ListenStatEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ListenStatEngine$StatExtra;,
        Laurabuyfix/ListenStatEngine$Acc;,
        Laurabuyfix/ListenStatEngine$SlotMeta;
    }
.end annotation


# static fields
.field private static final sByMode:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Laurabuyfix/ListenStatEngine$StatExtra;",
            ">;"
        }
    .end annotation
.end field

.field private static final sByStats:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Laurabuyfix/ListenStatEngine$StatExtra;",
            ">;"
        }
    .end annotation
.end field

.field private static final sFieldCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHostMethods:[Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/ListenStatEngine;->sByStats:Ljava/util/WeakHashMap;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ListenStatEngine;->sByMode:Ljava/util/HashMap;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ListenStatEngine;->sFieldCache:Ljava/util/HashMap;

    const/16 v0, 0x8

    .line 45
    new-array v0, v0, [Ljava/lang/reflect/Method;

    sput-object v0, Laurabuyfix/ListenStatEngine;->sHostMethods:[Ljava/lang/reflect/Method;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static artistsFromJson(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 615
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_37

    .line 617
    :try_start_7
    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 618
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 619
    :goto_15
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_37

    .line 620
    const-string v2, ""

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 621
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_34

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_37

    :cond_34
    add-int/lit8 p0, p0, 0x1

    goto :goto_15

    .line 625
    :catchall_37
    :cond_37
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_42

    invoke-static {p1}, Laurabuyfix/StatDedupe;->splitArtists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_42
    return-object v0
.end method

.method private static bumpMin(Ljava/util/Map;Ljava/lang/String;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    if-eqz p1, :cond_26

    .line 603
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_26

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_f

    goto :goto_26

    .line 604
    :cond_f
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_1f

    .line 605
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-gez v0, :cond_26

    :cond_1f
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    :goto_26
    return-void
.end method

.method public static compute(Landroid/content/Context;I)Ljava/lang/Object;
    .registers 48

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    return-object v2

    .line 117
    :cond_8
    :try_start_8
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_934

    .line 118
    :try_start_c
    invoke-static {v3}, Laurabuyfix/ListenStatTracker;->start(Landroid/content/Context;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    .line 120
    :catchall_f
    :try_start_f
    invoke-static {v3}, Laurabuyfix/ListenStatTracker;->cutoffTs(Landroid/content/Context;)J

    move-result-wide v6
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_14

    goto :goto_16

    :catchall_14
    const-wide/16 v6, 0x0

    .line 121
    :goto_16
    :try_start_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 124
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    const-wide/32 v11, 0xdbba00

    sub-long v11, v8, v11

    .line 125
    invoke-virtual {v10, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v11, 0x4

    const/16 v12, 0xb

    .line 126
    invoke-virtual {v10, v12, v11}, Ljava/util/Calendar;->set(II)V

    const/16 v11, 0xc

    const/4 v13, 0x0

    .line 127
    invoke-virtual {v10, v11, v13}, Ljava/util/Calendar;->set(II)V

    const/16 v14, 0xd

    .line 128
    invoke-virtual {v10, v14, v13}, Ljava/util/Calendar;->set(II)V

    const/16 v15, 0xe

    .line 129
    invoke-virtual {v10, v15, v13}, Ljava/util/Calendar;->set(II)V

    .line 130
    invoke-virtual {v10}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v16

    const-wide/32 v18, 0x5265c00

    const-wide/32 v20, 0xea60

    const/4 v10, 0x2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4f

    add-long v18, v16, v18

    move-wide/from16 v4, v16

    goto :goto_7a

    :cond_4f
    if-ne v1, v10, :cond_5a

    const-wide/32 v11, 0x1ee62800

    sub-long v11, v16, v11

    add-long v18, v16, v18

    move-wide v4, v11

    goto :goto_7a

    .line 139
    :cond_5a
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 140
    invoke-virtual {v4, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 141
    invoke-virtual {v4, v10, v13}, Ljava/util/Calendar;->set(II)V

    const/4 v5, 0x5

    .line 142
    invoke-virtual {v4, v5, v2}, Ljava/util/Calendar;->set(II)V

    .line 143
    invoke-virtual {v4, v12, v13}, Ljava/util/Calendar;->set(II)V

    .line 144
    invoke-virtual {v4, v11, v13}, Ljava/util/Calendar;->set(II)V

    .line 145
    invoke-virtual {v4, v14, v13}, Ljava/util/Calendar;->set(II)V

    .line 146
    invoke-virtual {v4, v15, v13}, Ljava/util/Calendar;->set(II)V

    .line 147
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    add-long v18, v8, v20

    .line 152
    :goto_7a
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 153
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 154
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 157
    invoke-static/range {p0 .. p0}, Laurabuyfix/ListenStatEngine;->loadLegacyRecs(Landroid/content/Context;)Ljava/util/List;

    move-result-object v15

    .line 158
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    .line 159
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    .line 160
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    .line 161
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    .line 162
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V
    :try_end_a6
    .catchall {:try_start_16 .. :try_end_a6} :catchall_934

    .line 166
    :try_start_a6
    invoke-static {v3}, Laurabuyfix/ListenStatStore;->queryAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v23
    :try_end_aa
    .catchall {:try_start_a6 .. :try_end_aa} :catchall_ab

    goto :goto_b0

    :catchall_ab
    :try_start_ab
    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    .line 167
    :goto_b0
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_b4
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v25

    if-eqz v25, :cond_10a

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v13, v25

    check-cast v13, Laurabuyfix/ListenStatStore$Ev;
    :try_end_c2
    .catchall {:try_start_ab .. :try_end_c2} :catchall_934

    .line 169
    :try_start_c2
    iget-object v2, v13, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    iget-wide v0, v13, Laurabuyfix/ListenStatStore$Ev;->ts:J

    invoke-static {v11, v2, v0, v1}, Laurabuyfix/ListenStatEngine;->bumpMin(Ljava/util/Map;Ljava/lang/String;J)V

    .line 170
    iget-object v0, v13, Laurabuyfix/ListenStatStore$Ev;->artistsJson:Ljava/lang/String;

    iget-object v1, v13, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    invoke-static {v0, v1}, Laurabuyfix/ListenStatEngine;->artistsFromJson(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 171
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 172
    invoke-static {v1}, Laurabuyfix/StatDedupe;->normBasic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 173
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v26
    :try_end_e9
    .catchall {:try_start_c2 .. :try_end_e9} :catchall_ff

    if-nez v26, :cond_ec

    goto :goto_d5

    :cond_ec
    move-wide/from16 v26, v8

    .line 174
    :try_start_ee
    iget-wide v8, v13, Laurabuyfix/ListenStatStore$Ev;->ts:J

    invoke-static {v12, v2, v8, v9}, Laurabuyfix/ListenStatEngine;->bumpMin(Ljava/util/Map;Ljava/lang/String;J)V

    .line 175
    invoke-interface {v14, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_fc

    invoke-interface {v14, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_fc
    .catchall {:try_start_ee .. :try_end_fc} :catchall_101

    :cond_fc
    move-wide/from16 v8, v26

    goto :goto_d5

    :catchall_ff
    :cond_ff
    move-wide/from16 v26, v8

    :catchall_101
    const/4 v2, 0x1

    const/4 v13, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v8, v26

    goto :goto_b4

    :cond_10a
    move-wide/from16 v26, v8

    .line 181
    :try_start_10c
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 182
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 183
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 184
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    const/4 v9, 0x6

    .line 185
    new-array v13, v9, [J

    move-object/from16 v24, v3

    .line 186
    new-array v3, v9, [J

    move-object/from16 v28, v10

    if-eqz v15, :cond_352

    .line 192
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    :goto_133
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v32

    if-eqz v32, :cond_343

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9
    :try_end_13d
    .catchall {:try_start_10c .. :try_end_13d} :catchall_934

    .line 194
    :try_start_13d
    const-string v10, "ts"
    :try_end_13f
    .catchall {:try_start_13d .. :try_end_13f} :catchall_321

    move-object/from16 v34, v1

    move-object/from16 v35, v2

    :try_start_143
    invoke-static {v9, v10}, Laurabuyfix/ListenStatEngine;->getLongField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    .line 195
    const-string v10, "playedSec"

    invoke-static {v9, v10}, Laurabuyfix/ListenStatEngine;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v10
    :try_end_14d
    .catchall {:try_start_143 .. :try_end_14d} :catchall_30e

    move-object/from16 v36, v15

    .line 196
    :try_start_14f
    const-string v15, "durationSec"

    invoke-static {v9, v15}, Laurabuyfix/ListenStatEngine;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v15
    :try_end_155
    .catchall {:try_start_14f .. :try_end_155} :catchall_305

    move-object/from16 v37, v14

    .line 197
    :try_start_157
    const-string v14, "title"

    invoke-static {v9, v14}, Laurabuyfix/ListenStatEngine;->getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_15d
    .catchall {:try_start_157 .. :try_end_15d} :catchall_2f5

    move-object/from16 v38, v0

    .line 198
    :try_start_15f
    const-string v0, "artist"

    invoke-static {v9, v0}, Laurabuyfix/ListenStatEngine;->getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_165
    .catchall {:try_start_15f .. :try_end_165} :catchall_2f7

    move-object/from16 v39, v8

    .line 199
    :try_start_167
    const-string v8, "artwork"

    invoke-static {v9, v8}, Laurabuyfix/ListenStatEngine;->getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide/16 v16, 0x0

    cmp-long v9, v1, v16

    if-lez v9, :cond_2e0

    if-nez v14, :cond_177

    goto/16 :goto_2e0

    .line 201
    :cond_177
    invoke-static {v14, v0}, Laurabuyfix/StatDedupe;->songKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 202
    invoke-static {v11, v9, v1, v2}, Laurabuyfix/ListenStatEngine;->bumpMin(Ljava/util/Map;Ljava/lang/String;J)V

    .line 203
    invoke-static {v0}, Laurabuyfix/StatDedupe;->splitArtists(Ljava/lang/String;)Ljava/util/List;

    move-result-object v40

    .line 204
    invoke-interface/range {v40 .. v40}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v41

    :goto_186
    invoke-interface/range {v41 .. v41}, Ljava/util/Iterator;->hasNext()Z

    move-result v42
    :try_end_18a
    .catchall {:try_start_167 .. :try_end_18a} :catchall_2e6

    if-eqz v42, :cond_1aa

    :try_start_18c
    invoke-interface/range {v41 .. v41}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v42

    check-cast v42, Ljava/lang/String;
    :try_end_192
    .catchall {:try_start_18c .. :try_end_192} :catchall_1a4

    move-object/from16 v43, v11

    .line 205
    :try_start_194
    invoke-static/range {v42 .. v42}, Laurabuyfix/StatDedupe;->normBasic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 206
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v42

    if-lez v42, :cond_1a1

    invoke-static {v12, v11, v1, v2}, Laurabuyfix/ListenStatEngine;->bumpMin(Ljava/util/Map;Ljava/lang/String;J)V
    :try_end_1a1
    .catchall {:try_start_194 .. :try_end_1a1} :catchall_1a6

    :cond_1a1
    move-object/from16 v11, v43

    goto :goto_186

    :catchall_1a4
    move-object/from16 v43, v11

    :catchall_1a6
    move-wide/from16 v41, v6

    goto/16 :goto_2ea

    :cond_1aa
    move-object/from16 v43, v11

    cmp-long v11, v1, v4

    if-ltz v11, :cond_2dc

    cmp-long v11, v1, v18

    if-gez v11, :cond_2dc

    cmp-long v11, v1, v6

    if-gez v11, :cond_2dc

    add-long v41, v26, v20

    cmp-long v11, v1, v41

    if-lez v11, :cond_1c0

    goto/16 :goto_2dc

    :cond_1c0
    if-lez v10, :cond_1c6

    int-to-long v10, v10

    move-wide/from16 v41, v6

    goto :goto_1cf

    :cond_1c6
    int-to-long v10, v15

    move-wide/from16 v41, v6

    const-wide/16 v6, 0x258

    .line 209
    :try_start_1cb
    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    :goto_1cf
    const-wide/16 v6, 0x78

    cmp-long v6, v10, v6

    if-gez v6, :cond_1e1

    :goto_1d5
    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v0, v35

    move-object/from16 v9, v37

    move-object/from16 v2, v39

    goto/16 :goto_31e

    :cond_1e1
    add-int/lit8 v29, v29, 0x1

    add-long v30, v30, v10

    .line 213
    invoke-static {v1, v2}, Laurabuyfix/ListenStatEngine;->slotOf(J)I

    move-result v6

    if-ltz v6, :cond_1fc

    const/4 v7, 0x6

    if-ge v6, v7, :cond_1fc

    .line 214
    aget-wide v44, v13, v6

    const-wide/16 v32, 0x1

    add-long v44, v44, v32

    aput-wide v44, v13, v6

    aget-wide v44, v3, v6

    add-long v44, v44, v10

    aput-wide v44, v3, v6

    .line 215
    :cond_1fc
    invoke-static {v1, v2}, Laurabuyfix/ListenStatStore;->dateKeyOf(J)Ljava/lang/String;

    move-result-object v1
    :try_end_200
    .catchall {:try_start_1cb .. :try_end_200} :catchall_2ea

    move-object/from16 v2, v39

    :try_start_202
    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-static {v14}, Laurabuyfix/StatDedupe;->normAlbumKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_209
    .catchall {:try_start_202 .. :try_end_209} :catchall_2fc

    move-object/from16 v6, v38

    .line 217
    :try_start_20b
    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/ListenStatEngine$Acc;

    if-nez v7, :cond_224

    .line 218
    new-instance v7, Laurabuyfix/ListenStatEngine$Acc;

    const/4 v15, 0x0

    invoke-direct {v7, v15}, Laurabuyfix/ListenStatEngine$Acc;-><init>(Laurabuyfix/ListenStatEngine$1;)V

    iput-object v9, v7, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    iput-object v14, v7, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    iput-object v0, v7, Laurabuyfix/ListenStatEngine$Acc;->artist:Ljava/lang/String;

    iput-object v8, v7, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    invoke-interface {v6, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    :cond_224
    iget v0, v7, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    const/4 v9, 0x1

    add-int/2addr v0, v9

    iput v0, v7, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    iget-wide v14, v7, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    add-long/2addr v14, v10

    iput-wide v14, v7, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    .line 220
    iget-object v0, v7, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23b

    if-eqz v8, :cond_23b

    iput-object v8, v7, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    .line 221
    :cond_23b
    invoke-interface/range {v40 .. v40}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_243
    .catchall {:try_start_20b .. :try_end_243} :catchall_2d9

    if-eqz v7, :cond_2be

    :try_start_245
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 222
    invoke-static {v7}, Laurabuyfix/StatDedupe;->normBasic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 223
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9
    :try_end_253
    .catchall {:try_start_245 .. :try_end_253} :catchall_2b3

    if-nez v9, :cond_256

    goto :goto_23f

    :cond_256
    move-object/from16 v9, v37

    .line 224
    :try_start_258
    invoke-interface {v9, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14
    :try_end_25c
    .catchall {:try_start_258 .. :try_end_25c} :catchall_2ac

    if-nez v14, :cond_266

    :try_start_25e
    invoke-interface {v9, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_261
    .catchall {:try_start_25e .. :try_end_261} :catchall_262

    goto :goto_266

    :catchall_262
    move-object/from16 v38, v6

    goto/16 :goto_318

    :cond_266
    :goto_266
    move-object/from16 v14, v34

    .line 225
    :try_start_268
    invoke-interface {v14, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_26e
    .catchall {:try_start_268 .. :try_end_26e} :catchall_2a5

    if-nez v15, :cond_283

    .line 226
    :try_start_270
    new-instance v15, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_272
    .catchall {:try_start_270 .. :try_end_272} :catchall_280

    move-object/from16 v34, v12

    const/4 v12, 0x0

    :try_start_275
    invoke-direct {v15, v12}, Laurabuyfix/ListenStatEngine$Acc;-><init>(Laurabuyfix/ListenStatEngine$1;)V

    iput-object v8, v15, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    iput-object v7, v15, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    invoke-interface {v14, v8, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_285

    :catchall_280
    move-object/from16 v34, v12

    goto :goto_2a2

    :cond_283
    move-object/from16 v34, v12

    .line 227
    :goto_285
    iget v7, v15, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    const/4 v12, 0x1

    add-int/2addr v7, v12

    iput v7, v15, Laurabuyfix/ListenStatEngine$Acc;->plays:I
    :try_end_28b
    .catchall {:try_start_275 .. :try_end_28b} :catchall_2a2

    move-object/from16 v38, v6

    :try_start_28d
    iget-wide v6, v15, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    add-long/2addr v6, v10

    iput-wide v6, v15, Laurabuyfix/ListenStatEngine$Acc;->seconds:J
    :try_end_292
    .catchall {:try_start_28d .. :try_end_292} :catchall_2a9

    move-object/from16 v6, v28

    .line 228
    :try_start_294
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v28, v6

    move-object/from16 v37, v9

    move-object/from16 v12, v34

    move-object/from16 v6, v38

    move-object/from16 v34, v14

    goto :goto_23f

    :catchall_2a2
    :goto_2a2
    move-object/from16 v38, v6

    goto :goto_2a9

    :catchall_2a5
    move-object/from16 v38, v6

    move-object/from16 v34, v12

    :catchall_2a9
    :goto_2a9
    move-object/from16 v6, v28

    goto :goto_2d5

    :catchall_2ac
    move-object/from16 v38, v6

    move-object/from16 v6, v28

    move-object/from16 v14, v34

    goto :goto_2bb

    :catchall_2b3
    move-object/from16 v38, v6

    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v9, v37

    :goto_2bb
    move-object/from16 v34, v12

    goto :goto_2d5

    :cond_2be
    move-object/from16 v38, v6

    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v9, v37

    move-object/from16 v34, v12

    .line 230
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_2cc
    .catchall {:try_start_294 .. :try_end_2cc} :catchall_2d5

    if-lez v0, :cond_2d5

    move-object/from16 v0, v35

    :try_start_2d0
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2d3
    .catchall {:try_start_2d0 .. :try_end_2d3} :catchall_331

    goto/16 :goto_331

    :catchall_2d5
    :cond_2d5
    :goto_2d5
    move-object/from16 v0, v35

    goto/16 :goto_331

    :catchall_2d9
    move-object/from16 v38, v6

    goto :goto_2fc

    :cond_2dc
    :goto_2dc
    move-wide/from16 v41, v6

    goto/16 :goto_1d5

    :cond_2e0
    :goto_2e0
    move-wide/from16 v41, v6

    move-object/from16 v43, v11

    goto/16 :goto_1d5

    :catchall_2e6
    move-wide/from16 v41, v6

    move-object/from16 v43, v11

    :catchall_2ea
    :goto_2ea
    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v0, v35

    move-object/from16 v9, v37

    move-object/from16 v2, v39

    goto :goto_31e

    :catchall_2f5
    move-object/from16 v38, v0

    :catchall_2f7
    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    :catchall_2fc
    :goto_2fc
    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v0, v35

    move-object/from16 v9, v37

    goto :goto_31e

    :catchall_305
    move-object/from16 v38, v0

    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    move-object v9, v14

    goto :goto_318

    :catchall_30e
    move-object/from16 v38, v0

    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    move-object v9, v14

    move-object/from16 v36, v15

    :goto_318
    move-object/from16 v6, v28

    move-object/from16 v14, v34

    move-object/from16 v0, v35

    :goto_31e
    move-object/from16 v34, v12

    goto :goto_331

    :catchall_321
    move-object/from16 v38, v0

    move-object v0, v2

    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    move-object/from16 v34, v12

    move-object v9, v14

    move-object/from16 v36, v15

    move-object/from16 v6, v28

    move-object v14, v1

    :catchall_331
    :goto_331
    move-object v8, v2

    move-object/from16 v28, v6

    move-object v1, v14

    move-object/from16 v12, v34

    move-object/from16 v15, v36

    move-wide/from16 v6, v41

    move-object/from16 v11, v43

    move-object v2, v0

    move-object v14, v9

    move-object/from16 v0, v38

    goto/16 :goto_133

    :cond_343
    move-object/from16 v38, v0

    move-object v0, v2

    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    move-object/from16 v34, v12

    move-object v9, v14

    move-object/from16 v6, v28

    move-object v14, v1

    goto :goto_364

    :cond_352
    move-object/from16 v38, v0

    move-object v0, v2

    move-wide/from16 v41, v6

    move-object v2, v8

    move-object/from16 v43, v11

    move-object/from16 v34, v12

    move-object v9, v14

    move-object/from16 v6, v28

    move-object v14, v1

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    .line 237
    :goto_364
    :try_start_364
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move/from16 v7, v29

    move-wide/from16 v10, v30

    :goto_36c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_515

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Laurabuyfix/ListenStatStore$Ev;
    :try_end_378
    .catchall {:try_start_364 .. :try_end_378} :catchall_934

    move-object v12, v14

    .line 239
    :try_start_379
    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    cmp-long v14, v14, v4

    if-ltz v14, :cond_4f4

    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    cmp-long v14, v14, v18

    if-gez v14, :cond_4f4

    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    cmp-long v14, v14, v41

    if-ltz v14, :cond_4f4

    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    add-long v29, v26, v20

    cmp-long v14, v14, v29

    if-lez v14, :cond_395

    goto/16 :goto_4f4

    .line 240
    :cond_395
    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->listenedMs:J
    :try_end_397
    .catchall {:try_start_379 .. :try_end_397} :catchall_50a

    const-wide/16 v16, 0x0

    cmp-long v14, v14, v16

    if-lez v14, :cond_4e9

    :try_start_39d
    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->durMs:J

    cmp-long v14, v14, v16

    if-gtz v14, :cond_3a5

    goto/16 :goto_4e9

    .line 241
    :cond_3a5
    iget-wide v14, v8, Laurabuyfix/ListenStatStore$Ev;->listenedMs:J

    const-wide/16 v29, 0x3e8

    div-long v14, v14, v29
    :try_end_3ab
    .catchall {:try_start_39d .. :try_end_3ab} :catchall_4e0

    move-wide/from16 v29, v4

    const-wide/16 v4, 0x1

    :try_start_3af
    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14
    :try_end_3b3
    .catchall {:try_start_3af .. :try_end_3b3} :catchall_4d7

    add-int/lit8 v7, v7, 0x1

    add-long/2addr v10, v14

    .line 244
    :try_start_3b6
    iget-wide v4, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    invoke-static {v4, v5}, Laurabuyfix/ListenStatEngine;->slotOf(J)I

    move-result v4
    :try_end_3bc
    .catchall {:try_start_3b6 .. :try_end_3bc} :catchall_4d0

    if-ltz v4, :cond_3d8

    const/4 v5, 0x6

    if-ge v4, v5, :cond_3d8

    .line 245
    :try_start_3c1
    aget-wide v35, v13, v4
    :try_end_3c3
    .catchall {:try_start_3c1 .. :try_end_3c3} :catchall_3d0

    const-wide/16 v31, 0x1

    add-long v35, v35, v31

    :try_start_3c7
    aput-wide v35, v13, v4

    aget-wide v35, v3, v4

    add-long v35, v35, v14

    aput-wide v35, v3, v4
    :try_end_3cf
    .catchall {:try_start_3c7 .. :try_end_3cf} :catchall_3d2

    goto :goto_3da

    :catchall_3d0
    const-wide/16 v31, 0x1

    :catchall_3d2
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    goto/16 :goto_4dd

    :cond_3d8
    const-wide/16 v31, 0x1

    .line 246
    :goto_3da
    :try_start_3da
    iget-object v4, v8, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;
    :try_end_3dc
    .catchall {:try_start_3da .. :try_end_3dc} :catchall_4c9

    if-eqz v4, :cond_3ec

    :try_start_3de
    iget-object v4, v8, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3ec

    iget-object v4, v8, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3eb
    .catchall {:try_start_3de .. :try_end_3eb} :catchall_3d2

    goto :goto_3f5

    .line 247
    :cond_3ec
    :try_start_3ec
    iget-wide v4, v8, Laurabuyfix/ListenStatStore$Ev;->ts:J

    invoke-static {v4, v5}, Laurabuyfix/ListenStatStore;->dateKeyOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 248
    :goto_3f5
    iget-object v4, v8, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;
    :try_end_3f7
    .catchall {:try_start_3ec .. :try_end_3f7} :catchall_4c9

    move-object/from16 v5, v38

    :try_start_3f9
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_3ff
    .catchall {:try_start_3f9 .. :try_end_3ff} :catchall_4c2

    if-nez v4, :cond_419

    .line 249
    :try_start_401
    new-instance v4, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_403
    .catchall {:try_start_401 .. :try_end_403} :catchall_413

    move-object/from16 v23, v1

    const/4 v1, 0x0

    :try_start_406
    invoke-direct {v4, v1}, Laurabuyfix/ListenStatEngine$Acc;-><init>(Laurabuyfix/ListenStatEngine$1;)V

    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    iput-object v1, v4, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    invoke-interface {v5, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_412
    .catchall {:try_start_406 .. :try_end_412} :catchall_415

    goto :goto_41b

    :catchall_413
    move-object/from16 v23, v1

    :catchall_415
    move-object/from16 v28, v3

    goto/16 :goto_4ff

    :cond_419
    move-object/from16 v23, v1

    .line 250
    :goto_41b
    :try_start_41b
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->title:Ljava/lang/String;
    :try_end_41d
    .catchall {:try_start_41b .. :try_end_41d} :catchall_4c4

    if-eqz v1, :cond_42b

    :try_start_41f
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_42b

    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->title:Ljava/lang/String;

    iput-object v1, v4, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;
    :try_end_42b
    .catchall {:try_start_41f .. :try_end_42b} :catchall_415

    .line 251
    :cond_42b
    :try_start_42b
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;
    :try_end_42d
    .catchall {:try_start_42b .. :try_end_42d} :catchall_4c4

    if-eqz v1, :cond_43b

    :try_start_42f
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_43b

    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    iput-object v1, v4, Laurabuyfix/ListenStatEngine$Acc;->artist:Ljava/lang/String;
    :try_end_43b
    .catchall {:try_start_42f .. :try_end_43b} :catchall_415

    .line 252
    :cond_43b
    :try_start_43b
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artwork:Ljava/lang/String;
    :try_end_43d
    .catchall {:try_start_43b .. :try_end_43d} :catchall_4c4

    if-eqz v1, :cond_44b

    :try_start_43f
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artwork:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_44b

    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artwork:Ljava/lang/String;

    iput-object v1, v4, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;
    :try_end_44b
    .catchall {:try_start_43f .. :try_end_44b} :catchall_415

    .line 253
    :cond_44b
    :try_start_44b
    iget v1, v4, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    const/16 v25, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, v4, Laurabuyfix/ListenStatEngine$Acc;->plays:I
    :try_end_453
    .catchall {:try_start_44b .. :try_end_453} :catchall_4c4

    move-wide/from16 v35, v10

    :try_start_455
    iget-wide v10, v4, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    add-long/2addr v10, v14

    iput-wide v10, v4, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    .line 255
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->album:Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/StatDedupe;->normAlbumKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 256
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_469

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 257
    :cond_469
    iget-object v1, v8, Laurabuyfix/ListenStatStore$Ev;->artistsJson:Ljava/lang/String;

    iget-object v4, v8, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    invoke-static {v1, v4}, Laurabuyfix/ListenStatEngine;->artistsFromJson(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 258
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_475
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4bd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 259
    invoke-static {v4}, Laurabuyfix/StatDedupe;->normBasic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 260
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_48c

    goto :goto_475

    .line 261
    :cond_48c
    invoke-interface {v9, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_495

    invoke-interface {v9, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    :cond_495
    invoke-interface {v12, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/ListenStatEngine$Acc;

    if-nez v10, :cond_4aa

    .line 263
    new-instance v10, Laurabuyfix/ListenStatEngine$Acc;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Laurabuyfix/ListenStatEngine$Acc;-><init>(Laurabuyfix/ListenStatEngine$1;)V

    iput-object v8, v10, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    iput-object v4, v10, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    invoke-interface {v12, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    :cond_4aa
    iget v4, v10, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    const/4 v11, 0x1

    add-int/2addr v4, v11

    iput v4, v10, Laurabuyfix/ListenStatEngine$Acc;->plays:I
    :try_end_4b0
    .catchall {:try_start_455 .. :try_end_4b0} :catchall_4bd

    move-object/from16 v28, v3

    :try_start_4b2
    iget-wide v3, v10, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    add-long/2addr v3, v14

    iput-wide v3, v10, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    .line 265
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_4ba
    .catchall {:try_start_4b2 .. :try_end_4ba} :catchall_4bf

    move-object/from16 v3, v28

    goto :goto_475

    :catchall_4bd
    :cond_4bd
    move-object/from16 v28, v3

    :catchall_4bf
    move-wide/from16 v10, v35

    goto :goto_4ff

    :catchall_4c2
    move-object/from16 v23, v1

    :catchall_4c4
    move-object/from16 v28, v3

    move-wide/from16 v35, v10

    goto :goto_4ff

    :catchall_4c9
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v35, v10

    goto :goto_4dd

    :catchall_4d0
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v35, v10

    goto :goto_4e6

    :catchall_4d7
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v31, v4

    :goto_4dd
    move-object/from16 v5, v38

    goto :goto_4ff

    :catchall_4e0
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v29, v4

    :goto_4e6
    move-object/from16 v5, v38

    goto :goto_4f1

    :cond_4e9
    :goto_4e9
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v29, v4

    move-object/from16 v5, v38

    :goto_4f1
    const-wide/16 v31, 0x1

    goto :goto_4ff

    :cond_4f4
    :goto_4f4
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v29, v4

    move-object/from16 v5, v38

    const-wide/16 v16, 0x0

    goto :goto_4f1

    :goto_4ff
    move-object/from16 v38, v5

    move-object v14, v12

    move-object/from16 v1, v23

    move-object/from16 v3, v28

    move-wide/from16 v4, v29

    goto/16 :goto_36c

    :catchall_50a
    move-object/from16 v23, v1

    move-object/from16 v28, v3

    move-wide/from16 v29, v4

    move-object/from16 v5, v38

    const-wide/16 v16, 0x0

    goto :goto_4f1

    :cond_515
    move-object/from16 v28, v3

    move-wide/from16 v29, v4

    move-object v12, v14

    move-object/from16 v5, v38

    const-wide/16 v16, 0x0

    .line 272
    :try_start_51e
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_527
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_554

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/ListenStatEngine$Acc;

    .line 273
    iget-object v4, v4, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    move-object/from16 v8, v43

    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_551

    .line 274
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v9, v14, v29

    if-ltz v9, :cond_551

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v4, v14, v18

    if-gez v4, :cond_551

    add-int/lit8 v3, v3, 0x1

    :cond_551
    move-object/from16 v43, v8

    goto :goto_527

    .line 277
    :cond_554
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :goto_559
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_584

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object/from16 v8, v34

    .line 278
    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    if-eqz v6, :cond_581

    .line 279
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v9, v14, v29

    if-ltz v9, :cond_581

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v6, v14, v18

    if-gez v6, :cond_581

    add-int/lit8 v4, v4, 0x1

    :cond_581
    move-object/from16 v34, v8

    goto :goto_559

    .line 283
    :cond_584
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 284
    new-instance v5, Laurabuyfix/ListenStatEngine$1;

    invoke-direct {v5}, Laurabuyfix/ListenStatEngine$1;-><init>()V

    invoke-static {v1, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 290
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v12}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 291
    new-instance v6, Laurabuyfix/ListenStatEngine$2;

    invoke-direct {v6}, Laurabuyfix/ListenStatEngine$2;-><init>()V

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 298
    const-string v6, "aurabuyfix.ReportData$Stats"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x0

    .line 299
    invoke-virtual {v6, v8}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 300
    const-string v8, "aurabuyfix.ReportData$SongAgg"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 301
    const-string v9, "aurabuyfix.ReportData$ArtistAgg"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 303
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 304
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v15

    move/from16 v18, v4

    const/16 v4, 0x1e

    invoke-static {v4, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    move-object/from16 v39, v2

    move/from16 v20, v3

    const/4 v4, 0x0

    :goto_5d7
    if-ge v4, v15, :cond_65a

    .line 306
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v2, v21

    check-cast v2, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_5e1
    .catchall {:try_start_51e .. :try_end_5e1} :catchall_934

    move/from16 v21, v15

    const/4 v3, 0x0

    .line 308
    :try_start_5e4
    invoke-virtual {v8, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v15

    invoke-virtual {v15, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15
    :try_end_5ec
    .catchall {:try_start_5e4 .. :try_end_5ec} :catchall_646

    .line 309
    :try_start_5ec
    const-string v3, "title"

    move-object/from16 v23, v8

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    if-eqz v8, :cond_5f7

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    goto :goto_5f9

    :cond_5f7
    const-string v8, ""

    :goto_5f9
    invoke-static {v15, v3, v8}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 310
    const-string v3, "artist"

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->artist:Ljava/lang/String;

    if-eqz v8, :cond_605

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->artist:Ljava/lang/String;

    goto :goto_607

    :cond_605
    const-string v8, ""

    :goto_607
    invoke-static {v15, v3, v8}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 311
    const-string v3, "artwork"

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    if-eqz v8, :cond_613

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    goto :goto_615

    :cond_613
    const-string v8, ""

    :goto_615
    invoke-static {v15, v3, v8}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 312
    const-string v3, "songKey"

    iget-object v8, v2, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    invoke-static {v15, v3, v8}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 313
    const-string v3, "plays"

    iget v8, v2, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v15, v3, v8}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 314
    const-string v3, "seconds"

    move-object/from16 v35, v0

    move-object v8, v1

    iget-wide v0, v2, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    move-wide/from16 v31, v10

    const-wide/32 v10, 0x7fffffff

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v15, v3, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 315
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_64d

    :catchall_646
    move-object/from16 v35, v0

    move-object/from16 v23, v8

    move-wide/from16 v31, v10

    move-object v8, v1

    :goto_64d
    add-int/lit8 v4, v4, 0x1

    move-object v1, v8

    move/from16 v15, v21

    move-object/from16 v8, v23

    move-wide/from16 v10, v31

    move-object/from16 v0, v35

    goto/16 :goto_5d7

    :cond_65a
    move-object/from16 v35, v0

    move-object v8, v1

    move-wide/from16 v31, v10

    .line 318
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 319
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x1e

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 320
    const-string v2, "singerAvatarUrl"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Laurabuyfix/ListenStatEngine;->hostMethod(Ljava/lang/String;I[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_67b
    .catchall {:try_start_5ec .. :try_end_67b} :catchall_934

    .line 323
    :try_start_67b
    const-string v3, "aurabuyfix.ReportData"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "memArtistMid"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    .line 324
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 325
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 326
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_697

    check-cast v3, Ljava/util/Map;
    :try_end_696
    .catchall {:try_start_67b .. :try_end_696} :catchall_697

    goto :goto_698

    :catchall_697
    :cond_697
    const/4 v3, 0x0

    .line 329
    :goto_698
    :try_start_698
    const-string v4, "aurareport_artist_mid"
    :try_end_69a
    .catchall {:try_start_698 .. :try_end_69a} :catchall_6a2

    const/4 v11, 0x0

    move-object/from16 v10, p0

    :try_start_69d
    invoke-virtual {v10, v4, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4
    :try_end_6a1
    .catchall {:try_start_69d .. :try_end_6a1} :catchall_6a4

    goto :goto_6a5

    :catchall_6a2
    move-object/from16 v10, p0

    :catchall_6a4
    const/4 v4, 0x0

    .line 330
    :goto_6a5
    :try_start_6a5
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 331
    new-instance v15, Ljava/util/HashSet;

    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    const/4 v10, 0x0

    :goto_6b0
    if-ge v10, v1, :cond_7b0

    .line 334
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    move/from16 v21, v1

    move-object/from16 v1, v19

    check-cast v1, Laurabuyfix/ListenStatEngine$Acc;
    :try_end_6bc
    .catchall {:try_start_6a5 .. :try_end_6bc} :catchall_934

    move-object/from16 v19, v5

    move-object/from16 v34, v12

    const/4 v5, 0x0

    .line 336
    :try_start_6c1
    invoke-virtual {v9, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_6c9
    .catchall {:try_start_6c1 .. :try_end_6c9} :catchall_793

    .line 337
    :try_start_6c9
    iget-object v5, v1, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    if-eqz v5, :cond_6d0

    iget-object v5, v1, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    goto :goto_6d2

    :cond_6d0
    const-string v5, ""

    :goto_6d2
    move-object/from16 v23, v9

    .line 338
    const-string v9, "name"

    invoke-static {v12, v9, v5}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_6d9
    .catchall {:try_start_6c9 .. :try_end_6d9} :catchall_934

    if-eqz v3, :cond_6f3

    .line 341
    :try_start_6db
    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6f3

    .line 342
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_6e5
    .catchall {:try_start_6db .. :try_end_6e5} :catchall_6ef

    move-object/from16 v33, v3

    .line 343
    :try_start_6e7
    instance-of v3, v9, Ljava/lang/String;

    if-eqz v3, :cond_6f5

    move-object v3, v9

    check-cast v3, Ljava/lang/String;
    :try_end_6ee
    .catchall {:try_start_6e7 .. :try_end_6ee} :catchall_6f1

    goto :goto_6f6

    :catchall_6ef
    move-object/from16 v33, v3

    :catchall_6f1
    const/4 v3, 0x0

    goto :goto_705

    :cond_6f3
    move-object/from16 v33, v3

    :cond_6f5
    const/4 v3, 0x0

    :goto_6f6
    if-eqz v3, :cond_6fe

    .line 345
    :try_start_6f8
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_705

    :cond_6fe
    if-eqz v4, :cond_705

    const/4 v9, 0x0

    invoke-interface {v4, v5, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_705
    .catchall {:try_start_6f8 .. :try_end_705} :catchall_705

    :catchall_705
    :cond_705
    :goto_705
    if-eqz v3, :cond_739

    .line 347
    :try_start_707
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    move-object/from16 v36, v4

    const/16 v4, 0xa

    if-lt v9, v4, :cond_73b

    const-string v4, "?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_73b

    .line 348
    const-string v4, "mid"

    invoke-static {v12, v4, v3}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 349
    const-string v4, ""
    :try_end_720
    .catchall {:try_start_707 .. :try_end_720} :catchall_934

    if-eqz v2, :cond_72e

    .line 350
    :try_start_722
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_72d
    .catchall {:try_start_722 .. :try_end_72d} :catchall_72e

    move-object v4, v3

    .line 351
    :catchall_72e
    :cond_72e
    :try_start_72e
    const-string v3, "avatarUrl"

    if-eqz v4, :cond_733

    goto :goto_735

    :cond_733
    const-string v4, ""

    :goto_735
    invoke-static {v12, v3, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_75d

    :cond_739
    move-object/from16 v36, v4

    .line 353
    :cond_73b
    const-string v3, "mid"

    const-string v4, ""

    invoke-static {v12, v3, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 354
    const-string v3, "avatarUrl"

    const-string v4, ""

    invoke-static {v12, v3, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 355
    invoke-interface {v15, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_75d

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v4, 0x14

    if-ge v3, v4, :cond_75d

    .line 356
    invoke-interface {v15, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 357
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    :cond_75d
    :goto_75d
    const-string v3, "plays"

    iget v4, v1, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v12, v3, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 361
    const-string v3, "seconds"

    iget-wide v4, v1, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    move-object/from16 v37, v8

    const-wide/32 v8, 0x7fffffff

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v12, v3, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    if-lez v7, :cond_785

    .line 362
    iget v1, v1, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    int-to-float v1, v1

    int-to-float v3, v7

    div-float/2addr v1, v3

    goto :goto_786

    :cond_785
    const/4 v1, 0x0

    .line 363
    :goto_786
    const-string v3, "share"

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v12, v3, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 364
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_79e

    :catchall_793
    move-object/from16 v33, v3

    move-object/from16 v36, v4

    move-object/from16 v37, v8

    move-object/from16 v23, v9

    const-wide/32 v8, 0x7fffffff

    :goto_79e
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v5, v19

    move/from16 v1, v21

    move-object/from16 v9, v23

    move-object/from16 v3, v33

    move-object/from16 v12, v34

    move-object/from16 v4, v36

    move-object/from16 v8, v37

    goto/16 :goto_6b0

    :cond_7b0
    move-object/from16 v37, v8

    move-object/from16 v34, v12

    .line 368
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_7b8
    .catchall {:try_start_72e .. :try_end_7b8} :catchall_934

    if-nez v1, :cond_833

    .line 370
    :try_start_7ba
    const-string v1, "aurabuyfix.ReportData"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 371
    const-string v2, "startArtistFetch"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/util/List;

    const-class v5, Ljava/util/Map;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 372
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 373
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 374
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7dd
    :goto_7dd
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_81e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 376
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7ed
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_80a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 377
    const-string v9, "artist"

    invoke-static {v8, v9}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 378
    instance-of v10, v9, Ljava/lang/String;

    if-eqz v10, :cond_7ed

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7ed

    goto :goto_80b

    :cond_80a
    const/4 v8, 0x0

    :goto_80b
    if-nez v8, :cond_818

    .line 380
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_818

    const/4 v5, 0x0

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    :cond_818
    if-eqz v8, :cond_7dd

    .line 381
    invoke-virtual {v2, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7dd

    .line 383
    :cond_81e
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_829

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    goto :goto_82b

    :cond_829
    move-object/from16 v3, p0

    .line 384
    :goto_82b
    filled-new-array {v3, v11, v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_833
    .catchall {:try_start_7ba .. :try_end_833} :catchall_833

    :catchall_833
    :cond_833
    const/4 v1, -0x1

    move-wide/from16 v2, v16

    const/4 v4, 0x0

    :goto_837
    const/4 v5, 0x6

    if-ge v4, v5, :cond_845

    .line 391
    :try_start_83a
    aget-wide v8, v13, v4

    cmp-long v5, v8, v2

    if-lez v5, :cond_842

    move v1, v4

    move-wide v2, v8

    :cond_842
    add-int/lit8 v4, v4, 0x1

    goto :goto_837

    .line 394
    :cond_845
    const-string v2, "topSongs"

    invoke-static {v6, v2, v14}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 395
    const-string v2, "artists"

    invoke-static {v6, v2, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 396
    const-string v0, "words"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 397
    const-string v0, "genres"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 398
    const-string v0, "genrePct"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 399
    const-string v0, "slotCounts"

    invoke-static {v6, v0, v13}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 400
    const-string v0, "totalPlays"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 401
    const-string v0, "totalSeconds"

    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 402
    const-string v0, "uniqueSongs"

    invoke-virtual/range {v37 .. v37}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6, v0, v2}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 403
    const-string v0, "peakSlot"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 404
    const-string v0, "rangeMode"

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 405
    const-string v0, "rangeStartMs"

    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 406
    const-string v0, "topGenreLabel"

    const-string v1, ""

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 407
    const-string v0, "genreLoading"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 408
    const-string v0, "lyricLoading"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v0, v1}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 411
    new-instance v0, Laurabuyfix/ListenStatEngine$StatExtra;

    invoke-direct {v0}, Laurabuyfix/ListenStatEngine$StatExtra;-><init>()V

    move/from16 v1, p1

    .line 412
    iput v1, v0, Laurabuyfix/ListenStatEngine$StatExtra;->mode:I

    .line 413
    invoke-interface/range {v34 .. v34}, Ljava/util/Map;->size()I

    move-result v2

    iput v2, v0, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    .line 414
    invoke-interface/range {v35 .. v35}, Ljava/util/Set;->size()I

    move-result v2

    iput v2, v0, Laurabuyfix/ListenStatEngine$StatExtra;->albumCount:I

    .line 415
    invoke-interface/range {v39 .. v39}, Ljava/util/Set;->size()I

    move-result v2

    iput v2, v0, Laurabuyfix/ListenStatEngine$StatExtra;->activeDays:I

    .line 416
    iget v2, v0, Laurabuyfix/ListenStatEngine$StatExtra;->activeDays:I

    if-lez v2, :cond_8e6

    iget v2, v0, Laurabuyfix/ListenStatEngine$StatExtra;->activeDays:I

    int-to-long v2, v2

    div-long v4, v31, v2

    goto :goto_8e8

    :cond_8e6
    move-wide/from16 v4, v16

    :goto_8e8
    iput-wide v4, v0, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    move/from16 v3, v20

    .line 417
    iput v3, v0, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    move/from16 v4, v18

    .line 418
    iput v4, v0, Laurabuyfix/ListenStatEngine$StatExtra;->newArtists:I

    move-wide/from16 v10, v31

    .line 419
    iput-wide v10, v0, Laurabuyfix/ListenStatEngine$StatExtra;->totalSeconds:J

    .line 420
    iput v7, v0, Laurabuyfix/ListenStatEngine$StatExtra;->totalPlays:I

    const/4 v2, 0x6

    const/4 v4, 0x0

    :goto_8fa
    if-ge v4, v2, :cond_911

    .line 421
    iget-object v3, v0, Laurabuyfix/ListenStatEngine$StatExtra;->slotDetail:Ljava/util/ArrayList;

    aget-wide v7, v13, v4

    aget-wide v9, v28, v4

    const/4 v5, 0x2

    new-array v11, v5, [J

    const/4 v12, 0x0

    aput-wide v7, v11, v12

    const/4 v7, 0x1

    aput-wide v9, v11, v7

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_8fa

    .line 424
    :cond_911
    sget-object v2, Laurabuyfix/ListenStatEngine;->sByStats:Ljava/util/WeakHashMap;

    monitor-enter v2
    :try_end_914
    .catchall {:try_start_83a .. :try_end_914} :catchall_934

    .line 425
    :try_start_914
    invoke-virtual {v2, v6, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    monitor-exit v2
    :try_end_918
    .catchall {:try_start_914 .. :try_end_918} :catchall_931

    .line 427
    :try_start_918
    sget-object v2, Laurabuyfix/ListenStatEngine;->sByMode:Ljava/util/HashMap;

    monitor-enter v2
    :try_end_91b
    .catchall {:try_start_918 .. :try_end_91b} :catchall_934

    .line 428
    :try_start_91b
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    monitor-exit v2
    :try_end_923
    .catchall {:try_start_91b .. :try_end_923} :catchall_92e

    move-object/from16 v1, p0

    move-object/from16 v2, v24

    .line 431
    :try_start_927
    invoke-static {v1, v2, v6, v14, v0}, Laurabuyfix/ListenStatEngine;->populateGenresAndWords(Landroid/content/Context;Landroid/content/Context;Ljava/lang/Object;Ljava/util/ArrayList;Laurabuyfix/ListenStatEngine$StatExtra;)V
    :try_end_92a
    .catchall {:try_start_927 .. :try_end_92a} :catchall_934

    .line 434
    :try_start_92a
    invoke-static {v6}, Laurabuyfix/ReportPatch;->cleanStats(Ljava/lang/Object;)V
    :try_end_92d
    .catchall {:try_start_92a .. :try_end_92d} :catchall_92d

    :catchall_92d
    return-object v6

    :catchall_92e
    move-exception v0

    .line 429
    :try_start_92f
    monitor-exit v2
    :try_end_930
    .catchall {:try_start_92f .. :try_end_930} :catchall_92e

    :try_start_930
    throw v0
    :try_end_931
    .catchall {:try_start_930 .. :try_end_931} :catchall_934

    :catchall_931
    move-exception v0

    .line 426
    :try_start_932
    monitor-exit v2
    :try_end_933
    .catchall {:try_start_932 .. :try_end_933} :catchall_931

    :try_start_933
    throw v0
    :try_end_934
    .catchall {:try_start_933 .. :try_end_934} :catchall_934

    :catchall_934
    move-exception v0

    .line 437
    :try_start_935
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_938
    .catchall {:try_start_935 .. :try_end_938} :catchall_938

    :catchall_938
    const/4 v1, 0x0

    return-object v1
.end method

.method public static extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;
    .registers 15

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 54
    :try_start_2
    const-string v2, "lastStats"

    invoke-static {p0, v2}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1c

    .line 56
    sget-object v3, Laurabuyfix/ListenStatEngine;->sByStats:Ljava/util/WeakHashMap;

    monitor-enter v3
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_48

    .line 57
    :try_start_d
    invoke-virtual {v3, v2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ListenStatEngine$StatExtra;

    if-eqz v2, :cond_17

    .line 58
    monitor-exit v3

    return-object v2

    .line 59
    :cond_17
    monitor-exit v3

    goto :goto_1c

    :catchall_19
    move-exception v2

    monitor-exit v3
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_19

    :try_start_1b
    throw v2

    :cond_1c
    :goto_1c
    if-eqz p0, :cond_25

    .line 62
    const-string v2, "rangeMode"

    invoke-static {p0, v2}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_26

    :cond_25
    move-object v2, v0

    .line 63
    :goto_26
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_31

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_32

    :cond_31
    move v2, v1

    .line 64
    :goto_32
    sget-object v3, Laurabuyfix/ListenStatEngine;->sByMode:Ljava/util/HashMap;

    monitor-enter v3
    :try_end_35
    .catchall {:try_start_1b .. :try_end_35} :catchall_48

    .line 65
    :try_start_35
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ListenStatEngine$StatExtra;

    if-eqz v2, :cond_43

    .line 66
    monitor-exit v3

    return-object v2

    .line 67
    :cond_43
    monitor-exit v3

    goto :goto_48

    :catchall_45
    move-exception v2

    monitor-exit v3
    :try_end_47
    .catchall {:try_start_35 .. :try_end_47} :catchall_45

    :try_start_47
    throw v2
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_48

    :catchall_48
    :goto_48
    if-eqz p0, :cond_51

    .line 71
    :try_start_4a
    const-string v2, "lastStats"

    invoke-static {p0, v2}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_52

    :cond_51
    move-object v2, v0

    :goto_52
    if-eqz v2, :cond_103

    .line 73
    new-instance v3, Laurabuyfix/ListenStatEngine$StatExtra;

    invoke-direct {v3}, Laurabuyfix/ListenStatEngine$StatExtra;-><init>()V

    .line 75
    const-string v4, "rangeMode"

    invoke-static {p0, v4}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 76
    instance-of v4, p0, Ljava/lang/Number;

    if-eqz v4, :cond_6a

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_6b

    :cond_6a
    move p0, v1

    .line 77
    :goto_6b
    iput p0, v3, Laurabuyfix/ListenStatEngine$StatExtra;->mode:I

    .line 78
    const-string v4, "totalSeconds"

    invoke-static {v2, v4}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 79
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_7f

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    iput-wide v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->totalSeconds:J

    .line 80
    :cond_7f
    const-string v4, "totalPlays"

    invoke-static {v2, v4}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 81
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_91

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iput v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->totalPlays:I

    .line 82
    :cond_91
    const-string v4, "artists"

    invoke-static {v2, v4}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 83
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_a3

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I
    :try_end_a3
    .catchall {:try_start_4a .. :try_end_a3} :catchall_103

    :cond_a3
    const/4 v4, 0x7

    const/4 v5, 0x2

    if-ne p0, v1, :cond_a9

    move v6, v1

    goto :goto_af

    :cond_a9
    if-ne p0, v5, :cond_ad

    move v6, v4

    goto :goto_af

    :cond_ad
    const/16 v6, 0x1e

    .line 86
    :goto_af
    :try_start_af
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    const/4 v8, 0x3

    const/4 v9, 0x6

    if-eq p0, v8, :cond_d6

    .line 88
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/32 v12, 0xdbba00

    sub-long/2addr v10, v12

    invoke-virtual {v7, v10, v11}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 89
    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    if-ne p0, v5, :cond_d1

    .line 90
    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_df

    :cond_d1
    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_df

    .line 92
    :cond_d6
    invoke-virtual {v7, v9}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p0, v1

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_df
    .catchall {:try_start_af .. :try_end_df} :catchall_e0

    :goto_df
    move v6, p0

    .line 95
    :catchall_e0
    :try_start_e0
    iput v6, v3, Laurabuyfix/ListenStatEngine$StatExtra;->activeDays:I

    .line 96
    iget-wide v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->totalSeconds:J

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long v6, p0

    div-long/2addr v4, v6

    iput-wide v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    .line 97
    const-string p0, "topSongs"

    invoke-static {v2, p0}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 98
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_fe

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    iput p0, v3, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    .line 99
    :cond_fe
    iget p0, v3, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    iput p0, v3, Laurabuyfix/ListenStatEngine$StatExtra;->newArtists:I
    :try_end_102
    .catchall {:try_start_e0 .. :try_end_102} :catchall_103

    return-object v3

    :catchall_103
    :cond_103
    return-object v0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 681
    sget-object v1, Laurabuyfix/ListenStatEngine;->sFieldCache:Ljava/util/HashMap;

    monitor-enter v1

    .line 682
    :try_start_1b
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Field;

    monitor-exit v1

    return-object p0

    .line 683
    :cond_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_1b .. :try_end_2a} :catchall_46

    const/4 v1, 0x0

    :goto_2b
    if-eqz p0, :cond_3b

    .line 687
    :try_start_2d
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_35
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2d .. :try_end_35} :catch_36

    goto :goto_3b

    .line 688
    :catch_36
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_2b

    .line 690
    :cond_3b
    :goto_3b
    sget-object p0, Laurabuyfix/ListenStatEngine;->sFieldCache:Ljava/util/HashMap;

    monitor-enter p0

    :try_start_3e
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0

    return-object v1

    :catchall_43
    move-exception p1

    monitor-exit p0
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_43

    throw p1

    :catchall_46
    move-exception p0

    .line 683
    :try_start_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p0
.end method

.method public static forMode(I)Laurabuyfix/ListenStatEngine$StatExtra;
    .registers 2

    .line 107
    sget-object v0, Laurabuyfix/ListenStatEngine;->sByMode:Ljava/util/HashMap;

    monitor-enter v0

    .line 108
    :try_start_3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/ListenStatEngine$StatExtra;

    if-eqz p0, :cond_11

    .line 109
    monitor-exit v0

    return-object p0

    .line 110
    :cond_11
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p0
.end method

.method private static getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 641
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Laurabuyfix/ListenStatEngine;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 642
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_12

    :catchall_12
    :cond_12
    return-object v0
.end method

.method private static getIntField(Ljava/lang/Object;Ljava/lang/String;)I
    .registers 2

    .line 670
    invoke-static {p0, p1}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 671
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method private static getLongField(Ljava/lang/Object;Ljava/lang/String;)J
    .registers 2

    .line 665
    invoke-static {p0, p1}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 666
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    goto :goto_11

    :cond_f
    const-wide/16 p0, 0x0

    :goto_11
    return-wide p0
.end method

.method private static getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 675
    invoke-static {p0, p1}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 676
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_d

    :cond_b
    const-string p0, ""

    :goto_d
    return-object p0
.end method

.method private static varargs hostMethod(Ljava/lang/String;I[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 572
    :try_start_0
    sget-object v0, Laurabuyfix/ListenStatEngine;->sHostMethods:[Ljava/lang/reflect/Method;

    aget-object v0, v0, p1

    if-nez v0, :cond_1f

    .line 573
    const-string v0, "aurabuyfix.ReportData"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_24

    .line 575
    :try_start_c
    invoke-virtual {v0, p0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/NoSuchMethodException; {:try_start_c .. :try_end_10} :catch_11
    .catchall {:try_start_c .. :try_end_10} :catchall_24

    goto :goto_15

    :catch_11
    :try_start_11
    invoke-virtual {v0, p0, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    :goto_15
    if-eqz p0, :cond_1b

    const/4 p2, 0x1

    .line 576
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 577
    :cond_1b
    sget-object p2, Laurabuyfix/ListenStatEngine;->sHostMethods:[Ljava/lang/reflect/Method;

    aput-object p0, p2, p1

    .line 579
    :cond_1f
    sget-object p0, Laurabuyfix/ListenStatEngine;->sHostMethods:[Ljava/lang/reflect/Method;

    aget-object p0, p0, p1
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_24

    return-object p0

    :catchall_24
    const/4 p0, 0x0

    return-object p0
.end method

.method private static invokePrivate(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 562
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 p1, 0x1

    .line 563
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 p1, 0x0

    .line 564
    invoke-virtual {p0, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    goto :goto_11

    :catchall_d
    move-exception p0

    .line 566
    :try_start_e
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_11

    :catchall_11
    :goto_11
    return-void
.end method

.method private static loadLegacyRecs(Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 587
    :try_start_0
    const-string v0, "aurabuyfix.ReportData"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 588
    const-string v1, "loadRecords"

    const-class v2, Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 589
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 590
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_32

    .line 591
    check-cast p0, Ljava/util/List;

    .line 592
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 593
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    return-object v0

    :catchall_2e
    move-exception p0

    .line 597
    :try_start_2f
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_32

    .line 599
    :catchall_32
    :cond_32
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static populateGenresAndWords(Landroid/content/Context;Landroid/content/Context;Ljava/lang/Object;Ljava/util/ArrayList;Laurabuyfix/ListenStatEngine$StatExtra;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Context;",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;",
            "Laurabuyfix/ListenStatEngine$StatExtra;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 445
    const-string v4, "lyricLoading"

    const-string v5, "genreLoading"

    const-string v6, "words"

    const-string v7, "genrePct"

    const-string v8, "genres"

    :try_start_12
    const-string v9, "aurabuyfix.ReportData"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 446
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 447
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 448
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 449
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 452
    const-string v14, "readGenreCache"

    const-class v15, Landroid/content/Context;
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_3b0

    move-object/from16 v16, v4

    :try_start_32
    const-class v4, Ljava/util/List;

    filled-new-array {v15, v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v9, v14, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v14, 0x1

    .line 453
    invoke-virtual {v4, v14}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 454
    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v15

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 455
    instance-of v15, v4, Ljava/util/Map;

    if-eqz v15, :cond_50

    check-cast v4, Ljava/util/Map;

    goto :goto_54

    :cond_50
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v4

    .line 458
    :goto_54
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v17, 0x0

    :goto_5a
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v18
    :try_end_5e
    .catchall {:try_start_32 .. :try_end_5e} :catchall_3a7

    const-string v14, "plays"

    const-string v19, ""

    move-object/from16 v20, v6

    const-string v6, "key"

    if-eqz v18, :cond_109

    :try_start_68
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v15

    .line 459
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    move-object/from16 v21, v9

    const/4 v9, 0x0

    invoke-virtual {v15, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 460
    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_8b

    .line 461
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    :cond_8b
    move-object/from16 v6, v19

    .line 462
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 463
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    const-string v15, "seconds"

    invoke-virtual {v14, v15}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 464
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v14

    if-eqz v14, :cond_f7

    const-string v14, "Other"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_f7

    const-string v14, "\u5176\u4ed6"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ca

    goto :goto_f7

    .line 468
    :cond_ca
    invoke-interface {v12, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    if-eqz v14, :cond_d7

    .line 469
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_d8

    :cond_d7
    const/4 v14, 0x0

    :goto_d8
    add-int/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v12, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    invoke-interface {v13, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_ed

    .line 471
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_ee

    :cond_ed
    const/4 v9, 0x0

    :goto_ee
    add-int/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v13, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ff

    .line 465
    :cond_f7
    :goto_f7
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_ff

    add-int/lit8 v17, v17, 0x1

    :cond_ff
    :goto_ff
    move-object/from16 v0, p0

    move-object/from16 v15, v18

    move-object/from16 v6, v20

    move-object/from16 v9, v21

    goto/16 :goto_5a

    :cond_109
    move-object/from16 v21, v9

    .line 474
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v12}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 475
    new-instance v4, Laurabuyfix/ListenStatEngine$3;

    invoke-direct {v4}, Laurabuyfix/ListenStatEngine$3;-><init>()V

    invoke-static {v0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 480
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v9, 0x6

    invoke-static {v9, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 481
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_12d

    const/4 v9, 0x1

    goto :goto_143

    :cond_12d
    const/4 v9, 0x0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v12, 0x1

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_143
    const/4 v12, 0x0

    const/4 v15, 0x0

    :goto_145
    if-ge v12, v4, :cond_15c

    .line 483
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/util/Map$Entry;

    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v18

    add-int v15, v15, v18

    add-int/lit8 v12, v12, 0x1

    goto :goto_145

    :cond_15c
    const/4 v12, 0x1

    .line 484
    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/4 v12, 0x0

    :goto_162
    if-ge v12, v4, :cond_1da

    .line 486
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/util/Map$Entry;

    .line 487
    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Integer;

    move-object/from16 v23, v0

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move/from16 v22, v4

    int-to-float v4, v0

    const/high16 v24, 0x42c80000    # 100.0f

    mul-float v4, v4, v24

    move-object/from16 v24, v14

    int-to-float v14, v15

    div-float v14, v4, v14

    .line 488
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    move/from16 v25, v15

    int-to-float v15, v9

    div-float/2addr v4, v15

    .line 489
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 490
    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    move/from16 v26, v9

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v15, v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 491
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, p4

    .line 492
    iget-object v9, v4, Laurabuyfix/ListenStatEngine$StatExtra;->genreDetail:Ljava/util/ArrayList;

    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 493
    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v13, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    filled-new-array {v15, v0, v4, v14}, [Ljava/lang/String;

    move-result-object v0

    .line 492
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v22

    move-object/from16 v0, v23

    move-object/from16 v14, v24

    move/from16 v15, v25

    move/from16 v9, v26

    goto :goto_162

    :cond_1da
    move-object/from16 v24, v14

    .line 495
    invoke-static {v2, v8, v10}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 496
    invoke-static {v2, v7, v11}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 497
    const-string v0, "topGenreLabel"

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1ed

    :goto_1ea
    move-object/from16 v4, v19

    goto :goto_1f7

    :cond_1ed
    const/4 v4, 0x0

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    aget-object v19, v9, v4

    goto :goto_1ea

    :goto_1f7
    invoke-static {v2, v0, v4}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    if-lez v17, :cond_1fe

    const/4 v0, 0x1

    goto :goto_1ff

    :cond_1fe
    const/4 v0, 0x0

    .line 498
    :goto_1ff
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v2, v5, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    if-lez v17, :cond_21c

    .line 500
    const-string v0, "startGenreFetch"

    const-class v4, Landroid/content/Context;

    const-class v9, Ljava/util/List;

    filled-new-array {v4, v9}, [Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v10, v21

    invoke-static {v10, v0, v4, v9}, Laurabuyfix/ListenStatEngine;->invokePrivate(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    goto :goto_21e

    :cond_21c
    move-object/from16 v10, v21

    .line 505
    :goto_21e
    const-string v0, "memLyrics"

    invoke-virtual {v10, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v4, 0x1

    .line 506
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 507
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 508
    const-string v4, "aurareport_lyrics"

    move-object/from16 v11, p0

    const/4 v9, 0x0

    invoke-virtual {v11, v4, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 509
    const-string v12, "getDict"

    const-class v13, Landroid/content/Context;

    filled-new-array {v13}, [Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v10, v12, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    const/4 v13, 0x1

    .line 510
    invoke-virtual {v12, v13}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 511
    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v11

    const/4 v13, 0x0

    invoke-virtual {v12, v13, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Set;

    .line 512
    const-string v12, "getTokensForLyric"

    const-class v13, Ljava/util/Set;

    const-class v14, Ljava/lang/String;

    const-class v15, Ljava/lang/String;

    filled-new-array {v13, v14, v15}, [Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v10, v12, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    const/4 v13, 0x1

    .line 513
    invoke-virtual {v12, v13}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 514
    const-string v13, "buildTopWords"

    const-class v14, Ljava/util/Map;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15}, [Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    const/4 v14, 0x1

    .line 515
    invoke-virtual {v13, v14}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 517
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 518
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 519
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v9
    :try_end_287
    .catchall {:try_start_68 .. :try_end_287} :catchall_39d

    move-object/from16 v17, v5

    const/16 v5, 0x1e

    :try_start_28b
    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v9, 0x0

    :goto_290
    if-ge v9, v5, :cond_34d

    move/from16 p0, v5

    .line 521
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 522
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3
    :try_end_29c
    .catchall {:try_start_28b .. :try_end_29c} :catchall_39b

    move-object/from16 v18, v7

    const/4 v7, 0x0

    :try_start_29f
    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_2b2

    .line 523
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    goto :goto_2b3

    :cond_2b2
    const/4 v7, 0x0

    :goto_2b3
    if-eqz v7, :cond_2bc

    .line 524
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 p4, v0

    goto :goto_2c5

    :cond_2bc
    const/4 v7, 0x0

    invoke-interface {v4, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 p4, v0

    move-object/from16 v7, v19

    .line 525
    :goto_2c5
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object/from16 v19, v4

    move-object/from16 v4, v24

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eqz v7, :cond_33a

    .line 526
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v21

    if-lez v21, :cond_33a

    move-object/from16 v24, v4

    const-string v4, "?"

    invoke-virtual {v7, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_33c

    .line 527
    filled-new-array {v11, v3, v7}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v12, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 528
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_33f

    .line 529
    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_304
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 530
    check-cast v4, Ljava/util/Map$Entry;

    .line 531
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 532
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    mul-int/2addr v4, v0

    .line 533
    invoke-interface {v14, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_330

    .line 534
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_331

    :cond_330
    const/4 v7, 0x0

    :goto_331
    add-int/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v14, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_304

    :cond_33a
    move-object/from16 v24, v4

    .line 538
    :cond_33c
    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_33f
    add-int/lit8 v9, v9, 0x1

    move/from16 v5, p0

    move-object/from16 v3, p3

    move-object/from16 v0, p4

    move-object/from16 v7, v18

    move-object/from16 v4, v19

    goto/16 :goto_290

    :cond_34d
    move-object/from16 v18, v7

    const/16 v0, 0x32

    .line 541
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v14, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v13, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 542
    instance-of v3, v0, Ljava/util/ArrayList;

    if-eqz v3, :cond_365

    :goto_362
    move-object/from16 v3, v20

    goto :goto_36b

    :cond_365
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_36a
    .catchall {:try_start_29f .. :try_end_36a} :catchall_399

    goto :goto_362

    :goto_36b
    :try_start_36b
    invoke-static {v2, v3, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 543
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_378
    .catchall {:try_start_36b .. :try_end_378} :catchall_397

    move-object/from16 v4, v16

    :try_start_37a
    invoke-static {v2, v4, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 544
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f1

    .line 545
    const-string v0, "startLyricFetch"

    const-class v5, Landroid/content/Context;

    const-class v6, Ljava/util/List;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v1, v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v10, v0, v5, v1}, Laurabuyfix/ListenStatEngine;->invokePrivate(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    :try_end_394
    .catchall {:try_start_37a .. :try_end_394} :catchall_395

    goto :goto_3f1

    :catchall_395
    move-exception v0

    goto :goto_3b6

    :catchall_397
    move-exception v0

    goto :goto_3ad

    :catchall_399
    move-exception v0

    goto :goto_3a2

    :catchall_39b
    move-exception v0

    goto :goto_3a0

    :catchall_39d
    move-exception v0

    move-object/from16 v17, v5

    :goto_3a0
    move-object/from16 v18, v7

    :goto_3a2
    move-object/from16 v4, v16

    move-object/from16 v3, v20

    goto :goto_3b6

    :catchall_3a7
    move-exception v0

    move-object/from16 v17, v5

    move-object v3, v6

    move-object/from16 v18, v7

    :goto_3ad
    move-object/from16 v4, v16

    goto :goto_3b6

    :catchall_3b0
    move-exception v0

    move-object/from16 v17, v5

    move-object v3, v6

    move-object/from16 v18, v7

    .line 549
    :goto_3b6
    :try_start_3b6
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3b9
    .catchall {:try_start_3b6 .. :try_end_3b9} :catchall_3b9

    .line 551
    :catchall_3b9
    :try_start_3b9
    invoke-static {v2, v8}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3c7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2, v8, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3c7
    move-object/from16 v1, v18

    .line 552
    invoke-static {v2, v1}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3d7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2, v1, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 553
    :cond_3d7
    invoke-static {v2, v3}, Laurabuyfix/ListenStatEngine;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3e5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2, v3, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 554
    :cond_3e5
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v1, v17

    invoke-static {v2, v1, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 555
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, v4, v0}, Laurabuyfix/ListenStatEngine;->setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3f1
    .catchall {:try_start_3b9 .. :try_end_3f1} :catchall_3f1

    :catchall_3f1
    :cond_3f1
    :goto_3f1
    return-void
.end method

.method private static setFieldQuiet(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 651
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/ListenStatEngine;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_2f

    .line 653
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_27

    instance-of v0, p2, Ljava/lang/Long;

    if-eqz v0, :cond_27

    .line 654
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2f

    .line 656
    :cond_27
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception p0

    .line 660
    :try_start_2c
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_2f

    :catchall_2f
    :cond_2f
    :goto_2f
    return-void
.end method

.method private static slotOf(J)I
    .registers 3

    .line 609
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 610
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    .line 611
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    return p0
.end method
