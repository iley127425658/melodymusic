.class public final Laurabuyfix/ShareCardBuilder;
.super Ljava/lang/Object;
.source "ShareCardBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ShareCardBuilder$ShareGlyphView;
    }
.end annotation


# static fields
.field private static final KINDS:[Ljava/lang/String;

.field private static final KIND_TITLES:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG_MINI_BTN:I = 0x51f40001


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 45
    const-string v0, "songs"

    const-string v1, "artists"

    const-string v2, "duration"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ShareCardBuilder;->KINDS:[Ljava/lang/String;

    .line 46
    const-string v0, "\u6700\u7231\u5355\u66f2\u699c"

    const-string v1, "\u6700\u7231\u6b4c\u624b\u699c"

    const-string v2, "\u65f6\u957f\u4e0e\u65e5\u5747"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ShareCardBuilder;->KIND_TITLES:[Ljava/lang/String;

    .line 47
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ShareCardBuilder;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-static {p0, p1, p2}, Laurabuyfix/ShareCardBuilder;->buildCard(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-static {p0, p1}, Laurabuyfix/ShareCardBuilder;->saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/Throwable;)V
    .registers 1

    .line 43
    invoke-static {p0}, Laurabuyfix/ShareCardBuilder;->logErr(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;Ljava/lang/Object;)V
    .registers 5

    .line 43
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/ShareCardBuilder;->showInPosterDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 43
    sget-object v0, Laurabuyfix/ShareCardBuilder;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static activityOf(Ljava/lang/Object;)Landroid/app/Activity;
    .registers 4

    .line 420
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 421
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_15

    check-cast v0, Landroid/app/Activity;
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object v0

    :catchall_15
    :cond_15
    const/4 v0, 0x0

    .line 424
    :try_start_16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "ctx"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 425
    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :cond_2b

    check-cast p0, Landroid/content/Context;

    goto :goto_2c

    :cond_2b
    move-object p0, v0

    .line 426
    :goto_2c
    instance-of v1, p0, Landroid/view/ContextThemeWrapper;

    if-eqz v1, :cond_3e

    .line 427
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_37

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 428
    :cond_37
    check-cast p0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_2c

    .line 430
    :cond_3e
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_45

    check-cast p0, Landroid/app/Activity;
    :try_end_44
    .catchall {:try_start_16 .. :try_end_44} :catchall_45

    return-object p0

    :catchall_45
    :cond_45
    return-object v0
.end method

.method private static appContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 3

    .line 408
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "ctx"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 409
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_19

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object p0

    .line 412
    :catchall_19
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 413
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_32

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_31
    .catchall {:try_start_19 .. :try_end_31} :catchall_32

    return-object p0

    :catchall_32
    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method

.method public static attachButtons(Ljava/lang/Object;Landroid/view/ViewGroup;I)V
    .registers 5

    if-eqz p1, :cond_24

    if-nez p0, :cond_5

    goto :goto_24

    .line 55
    :cond_5
    :try_start_5
    const-string v0, "\u5e38\u542c\u6b4c\u624b"

    invoke-static {p1, v0}, Laurabuyfix/ShareCardBuilder;->findTextViewExact(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 56
    const-string v1, "artists"

    invoke-static {v0, p0, v1, p2}, Laurabuyfix/ShareCardBuilder;->placeMiniButton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;I)V

    .line 57
    :cond_12
    const-string v0, "\u65f6\u957f"

    invoke-static {p1, v0}, Laurabuyfix/ShareCardBuilder;->findTextViewContains(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_24

    .line 58
    const-string v0, "duration"

    invoke-static {p1, p0, v0, p2}, Laurabuyfix/ShareCardBuilder;->placeMiniButton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;I)V
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception p0

    .line 60
    invoke-static {p0}, Laurabuyfix/ShareCardBuilder;->logErr(Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    return-void
.end method

.method private static boolField(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 2

    .line 448
    invoke-static {p0, p1}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 449
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_12

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static buildCard(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    .line 183
    const-string v1, "topSongs"

    const-string v2, "songs"

    const/16 v3, 0x546

    .line 185
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0x438

    invoke-static {v5, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 186
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 187
    new-instance v11, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 188
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 189
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v4, v12}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v14

    .line 191
    invoke-static/range {p1 .. p1}, Laurabuyfix/ShareCardBuilder;->readStats(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-eqz v15, :cond_30

    .line 193
    const-string v4, "rangeMode"

    invoke-static {v15, v4}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_31

    :cond_30
    const/4 v4, 0x0

    .line 194
    :goto_31
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_3c

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    goto :goto_3d

    :cond_3c
    move v4, v12

    .line 195
    :goto_3d
    const-string v5, "dark"

    move-object/from16 v6, p1

    invoke-static {v6, v5}, Laurabuyfix/ShareCardBuilder;->boolField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v8

    .line 196
    invoke-static {v4, v8}, Laurabuyfix/ReportPatch;->mainForMode(IZ)I

    move-result v7

    if-eqz v8, :cond_4f

    const v5, -0xe4e4de

    goto :goto_52

    :cond_4f
    const v5, -0x80a10

    :goto_52
    if-eqz v8, :cond_58

    const v16, -0xd0d0c

    goto :goto_5b

    :cond_58
    const v16, -0xe8e8e9

    :goto_5b
    move/from16 v6, v16

    if-eqz v8, :cond_63

    const v16, -0x636358

    goto :goto_66

    :cond_63
    const v16, -0x999ba1

    :goto_66
    move/from16 v17, v16

    if-eqz v8, :cond_6e

    const v16, -0xd1d1c8

    goto :goto_71

    :cond_6e
    const v16, -0x232731

    :goto_71
    move/from16 v18, v16

    .line 202
    invoke-virtual {v10, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 204
    invoke-static/range {p1 .. p1}, Laurabuyfix/ListenStatEngine;->extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;

    move-result-object v5

    if-ne v4, v12, :cond_7f

    .line 205
    const-string v4, "\u4eca\u65e5"

    goto :goto_87

    :cond_7f
    const/4 v12, 0x2

    if-ne v4, v12, :cond_85

    const-string v4, "\u8fd1 7 \u5929"

    goto :goto_87

    :cond_85
    const-string v4, "\u4eca\u5e74"

    .line 207
    :goto_87
    const-string v16, "\u5206\u4eab\u5c0f\u56fe"

    move-object/from16 v19, v5

    move-object/from16 v12, v16

    const/4 v9, 0x0

    :goto_8e
    sget-object v5, Laurabuyfix/ShareCardBuilder;->KINDS:[Ljava/lang/String;

    move/from16 v20, v8

    array-length v8, v5

    if-ge v9, v8, :cond_a7

    aget-object v5, v5, v9

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a2

    sget-object v5, Laurabuyfix/ShareCardBuilder;->KIND_TITLES:[Ljava/lang/String;

    aget-object v5, v5, v9

    move-object v12, v5

    :cond_a2
    add-int/lit8 v9, v9, 0x1

    move/from16 v8, v20

    goto :goto_8e

    :cond_a7
    const/4 v9, 0x0

    .line 210
    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move/from16 v8, v17

    .line 211
    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x41accccc    # 21.599998f

    .line 212
    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 213
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 214
    const-string v5, "MelodyMusic \u00b7 \u542c\u6b4c\u62a5\u544a"

    const v9, 0x42accccc    # 86.399994f

    move/from16 v21, v8

    const/high16 v8, 0x42900000    # 72.0f

    invoke-virtual {v10, v5, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 216
    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v5, 0x4288cccd    # 68.4f

    .line 217
    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 218
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x43426666    # 194.4f

    .line 219
    invoke-virtual {v10, v12, v8, v5, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v5, 0xffffff

    and-int/2addr v5, v7

    const/high16 v9, 0x22000000

    or-int/2addr v5, v9

    .line 222
    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 223
    new-instance v5, Landroid/graphics/RectF;

    const v9, 0x43053333    # 133.2f

    const v12, 0x433b3333    # 187.2f

    const/high16 v8, 0x44610000    # 900.0f

    move/from16 v22, v6

    const/high16 v6, 0x447c0000    # 1008.0f

    invoke-direct {v5, v8, v9, v6, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v12, 0x41d80000    # 27.0f

    .line 224
    invoke-virtual {v10, v5, v12, v12, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 225
    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v8, 0x41bb3333    # 23.4f

    .line 226
    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 227
    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 228
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    const v8, 0x43293333    # 169.2f

    invoke-virtual {v10, v4, v5, v8, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 229
    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 231
    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v8, 0x432ccccc    # 172.79999f

    const v9, 0x43713333    # 241.2f

    const/high16 v5, 0x42900000    # 72.0f

    const/high16 v23, 0x436a0000    # 234.0f

    move-object v4, v10

    move-object/from16 v12, v19

    move/from16 v24, v22

    move/from16 v6, v23

    move/from16 v25, v7

    move v7, v8

    move/from16 v16, v20

    move/from16 v26, v21

    move v8, v9

    const/16 v17, 0x0

    move-object v9, v11

    .line 232
    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v9, v18

    .line 233
    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x447c0000    # 1008.0f

    const v8, 0x436bcccc    # 235.79999f

    const v5, 0x433b3333    # 187.2f

    const/high16 v6, 0x436a0000    # 234.0f

    move-object/from16 v18, v3

    move v3, v9

    move-object v9, v11

    .line 234
    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 236
    const-string v4, "duration"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v19, 0x3fe66666    # 1.8f

    if-eqz v4, :cond_2b3

    const-wide/16 v0, 0x0

    if-eqz v12, :cond_15e

    .line 237
    iget-wide v2, v12, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    goto :goto_15f

    :cond_15e
    move-wide v2, v0

    :goto_15f
    if-eqz v15, :cond_16b

    .line 238
    const-string v0, "totalSeconds"

    invoke-static {v15, v0}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v0

    :cond_16b
    if-eqz v15, :cond_179

    .line 239
    const-string v4, "totalPlays"

    invoke-static {v15, v4}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v4

    long-to-int v4, v4

    goto :goto_17a

    :cond_179
    const/4 v4, 0x0

    :goto_17a
    if-eqz v15, :cond_18a

    .line 240
    const-string v5, "uniqueSongs"

    invoke-static {v15, v5}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v5

    long-to-int v5, v5

    move/from16 v15, v26

    goto :goto_18d

    :cond_18a
    move/from16 v15, v26

    const/4 v5, 0x0

    .line 242
    :goto_18d
    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x41d80000    # 27.0f

    .line 243
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 244
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 245
    const-string v6, "\u65e5\u5747\u542c\u6b4c\u65f6\u957f"

    const v7, 0x43accccc    # 345.59998f

    const/high16 v9, 0x42900000    # 72.0f

    invoke-virtual {v10, v6, v9, v7, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v8, v25

    .line 246
    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v6, 0x430c6666    # 140.4f

    .line 248
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 249
    invoke-static {v2, v3}, Laurabuyfix/ShareCardBuilder;->durZh(J)Ljava/lang/String;

    move-result-object v2

    .line 250
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v6, 0x7

    if-le v3, v6, :cond_1c5

    const/16 v3, 0x36

    goto :goto_1c7

    :cond_1c5
    const/16 v3, 0x44

    :goto_1c7
    int-to-float v3, v3

    mul-float v3, v3, v19

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x4400b333    # 514.8f

    .line 251
    invoke-virtual {v10, v2, v9, v3, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 253
    const-string v2, "\u7d2f\u8ba1\u542c\u6b4c\u65f6\u957f"

    .line 254
    invoke-static {v0, v1}, Laurabuyfix/ShareCardBuilder;->durZh(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u6b21"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u64ad\u653e\u6b21\u6570"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u9996"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u6b4c\u66f2\u6570\u91cf"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v12, :cond_215

    .line 257
    iget v4, v12, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    goto :goto_216

    :cond_215
    const/4 v4, 0x0

    :goto_216
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u9996\u65b0\u6b4c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u672c\u671f\u65b0\u53d1\u73b0"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_22d
    const/4 v2, 0x4

    if-ge v1, v2, :cond_2ab

    .line 260
    rem-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_237

    const/16 v2, 0x28

    goto :goto_239

    :cond_237
    const/16 v2, 0x138

    :goto_239
    int-to-float v2, v2

    .line 261
    div-int/lit8 v3, v1, 0x2

    mul-int/lit16 v3, v3, 0xa0

    add-int/lit16 v3, v3, 0x150

    int-to-float v3, v3

    .line 262
    new-instance v4, Landroid/graphics/RectF;

    mul-float v5, v2, v19

    mul-float v6, v3, v19

    const/high16 v7, 0x43780000    # 248.0f

    add-float/2addr v7, v2

    mul-float v7, v7, v19

    const/high16 v8, 0x43040000    # 132.0f

    add-float/2addr v8, v3

    mul-float v8, v8, v19

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz v16, :cond_25a

    const v5, -0xdadad2

    goto :goto_25b

    :cond_25a
    const/4 v5, -0x1

    .line 263
    :goto_25b
    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x42019999    # 32.399998f

    .line 264
    invoke-virtual {v10, v4, v5, v5, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 265
    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v4, 0x41c99999    # 25.199999f

    .line 267
    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 268
    aget-object v4, v0, v1

    const/16 v20, 0x0

    aget-object v4, v4, v20

    const/high16 v5, 0x41a00000    # 20.0f

    add-float/2addr v2, v5

    mul-float v7, v2, v19

    const/high16 v2, 0x42300000    # 44.0f

    add-float/2addr v2, v3

    mul-float v2, v2, v19

    invoke-virtual {v10, v4, v7, v2, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v2, v24

    .line 269
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v4, 0x42340000    # 45.0f

    .line 271
    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 272
    aget-object v4, v0, v1

    const/4 v5, 0x1

    aget-object v6, v4, v5

    const/high16 v4, 0x42bc0000    # 94.0f

    add-float/2addr v3, v4

    mul-float v8, v3, v19

    const/high16 v3, 0x43bd0000    # 378.0f

    move-object v4, v10

    move-object v5, v11

    move-object/from16 p1, v12

    move v12, v9

    move v9, v3

    invoke-static/range {v4 .. v9}, Laurabuyfix/ShareCardBuilder;->drawFit(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    add-int/lit8 v1, v1, 0x1

    move v9, v12

    move-object/from16 v12, p1

    goto :goto_22d

    :cond_2ab
    move-object/from16 p1, v12

    move v3, v9

    move v2, v15

    move/from16 v12, v24

    goto/16 :goto_44f

    :cond_2b3
    move-object/from16 p1, v12

    move/from16 v9, v24

    move/from16 v8, v25

    move/from16 v7, v26

    const/high16 v12, 0x42900000    # 72.0f

    const/16 v20, 0x0

    .line 276
    :try_start_2bf
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c7

    move-object v4, v1

    goto :goto_2c9

    :cond_2c7
    const-string v4, "artists"

    :goto_2c9
    invoke-static {v15, v4}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;
    :try_end_2cf
    .catchall {:try_start_2bf .. :try_end_2cf} :catchall_2d1

    move-object/from16 v17, v4

    :catchall_2d1
    if-nez v17, :cond_2dc

    if-eqz v15, :cond_2dc

    .line 278
    :try_start_2d5
    invoke-static {v15, v1}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;
    :try_end_2db
    .catchall {:try_start_2d5 .. :try_end_2db} :catchall_2dc

    goto :goto_2de

    :catchall_2dc
    :cond_2dc
    move-object/from16 v1, v17

    .line 280
    :goto_2de
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v1, :cond_43c

    .line 282
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2ec

    goto/16 :goto_43c

    :cond_2ec
    const/4 v2, 0x5

    .line 287
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/high16 v4, 0x43440000    # 196.0f

    move v15, v4

    move/from16 v4, v20

    :goto_2fa
    if-ge v4, v2, :cond_437

    .line 289
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 291
    const-string v6, "seconds"

    const-string v12, "plays"

    if-eqz v0, :cond_34d

    move-object/from16 v16, v1

    .line 292
    const-string v1, "title"

    invoke-static {v5, v1}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 p2, v1

    .line 293
    const-string v1, "artist"

    invoke-static {v5, v1}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 295
    invoke-static {v5, v6}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v20

    .line 296
    invoke-static {v5, v12}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v5

    long-to-int v5, v5

    .line 297
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u6b21 \u00b7 "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v20 .. v21}, Laurabuyfix/ShareCardBuilder;->durZh(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p2

    move/from16 p2, v2

    move-object v2, v5

    goto :goto_386

    :cond_34d
    move-object/from16 v16, v1

    .line 299
    const-string v1, "name"

    invoke-static {v5, v1}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-static {v5, v12}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v17, v1

    move/from16 p2, v2

    invoke-static {v12}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v1

    long-to-int v1, v1

    .line 301
    invoke-static {v5, v6}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/ShareCardBuilder;->toL(Ljava/lang/Object;)J

    move-result-wide v5

    .line 302
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6b21\u64ad\u653e"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 303
    invoke-static {v5, v6}, Laurabuyfix/ShareCardBuilder;->durZh(J)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    move-object/from16 v6, v17

    .line 306
    :goto_386
    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 307
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-static {v5, v12}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v5, 0x423b3333    # 46.8f

    .line 308
    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 309
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    add-int/lit8 v17, v4, 0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v12, "%02d"

    invoke-static {v5, v12, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41d00000    # 26.0f

    add-float/2addr v5, v15

    mul-float v5, v5, v19

    const/high16 v12, 0x42900000    # 72.0f

    invoke-virtual {v10, v4, v12, v5, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 311
    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x42259999    # 41.399998f

    .line 312
    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v4, 0x41b00000    # 22.0f

    add-float/2addr v4, v15

    mul-float v12, v4, v19

    const v20, 0x444fe666    # 831.6f

    const v21, 0x43306666    # 176.4f

    move-object v4, v10

    move-object v5, v11

    move/from16 v27, v7

    move/from16 v7, v21

    move/from16 v21, v8

    move v8, v12

    move v12, v9

    move/from16 v9, v20

    .line 313
    invoke-static/range {v4 .. v9}, Laurabuyfix/ShareCardBuilder;->drawFit(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 314
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move/from16 v9, v27

    .line 315
    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41d80000    # 27.0f

    .line 316
    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    if-eqz v0, :cond_3e8

    goto :goto_3fc

    .line 317
    :cond_3e8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3fc
    move-object v6, v1

    const/high16 v1, 0x42500000    # 52.0f

    add-float/2addr v1, v15

    mul-float v8, v1, v19

    const v1, 0x444fe666    # 831.6f

    const v7, 0x43306666    # 176.4f

    move-object v4, v10

    move-object v5, v11

    move v2, v9

    move v9, v1

    .line 318
    invoke-static/range {v4 .. v9}, Laurabuyfix/ShareCardBuilder;->drawFit(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 320
    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42980000    # 76.0f

    add-float/2addr v1, v15

    mul-float v6, v1, v19

    const v1, 0x42996666    # 76.7f

    add-float/2addr v1, v15

    mul-float v8, v1, v19

    const v5, 0x43306666    # 176.4f

    const/high16 v7, 0x447c0000    # 1008.0f

    move-object v9, v11

    .line 321
    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42c40000    # 98.0f

    add-float/2addr v15, v1

    move v7, v2

    move v9, v12

    move-object/from16 v1, v16

    move/from16 v4, v17

    move/from16 v8, v21

    const/high16 v12, 0x42900000    # 72.0f

    move/from16 v2, p2

    goto/16 :goto_2fa

    :cond_437
    move v2, v7

    move v12, v9

    const/high16 v3, 0x42900000    # 72.0f

    goto :goto_44f

    :cond_43c
    :goto_43c
    move v2, v7

    move v12, v9

    .line 283
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x42100000    # 36.0f

    .line 284
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 285
    const-string v0, "\u672c\u671f\u6682\u65e0\u8db3\u591f\u8bb0\u5f55"

    const/high16 v1, 0x43fc0000    # 504.0f

    const/high16 v3, 0x42900000    # 72.0f

    invoke-virtual {v10, v0, v3, v1, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 328
    :goto_44f
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41d80000    # 27.0f

    .line 330
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 331
    const-string v0, "MelodyMusic"

    const v1, 0x44a03333    # 1281.6f

    invoke-virtual {v10, v0, v3, v1, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 332
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 333
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x41accccc    # 21.599998f

    .line 334
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 335
    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz p1, :cond_497

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5171 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v2, p1

    iget v3, v2, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4f4d\u6b4c\u624b \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Laurabuyfix/ListenStatEngine$StatExtra;->albumCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5f20\u4e13\u8f91"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_499

    :cond_497
    const-string v0, "\u672c\u673a\u542c\u6b4c\u8bb0\u5f55"

    :goto_499
    const/high16 v2, 0x447c0000    # 1008.0f

    .line 337
    invoke-virtual {v10, v0, v2, v1, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 338
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-object v18
.end method

.method private static drawFit(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V
    .registers 10

    if-nez p2, :cond_5

    .line 343
    const-string v0, ""

    goto :goto_6

    :cond_5
    move-object v0, p2

    .line 344
    :goto_6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_20

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p5

    if-lez v1, :cond_20

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 345
    :cond_20
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_44

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p5

    sub-int/2addr p5, v3

    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    invoke-virtual {v0, v2, p5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, "\u2026"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 346
    :cond_44
    invoke-virtual {p0, v0, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static durZh(J)Ljava/lang/String;
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    .line 455
    const-string p0, "0 \u5206\u949f"

    return-object p0

    :cond_9
    const-wide/16 v2, 0xe10

    .line 456
    div-long v4, p0, v2

    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    cmp-long v6, v4, v0

    if-lez v6, :cond_3f

    cmp-long p0, v2, v0

    if-lez p0, :cond_2d

    .line 457
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5c0f\u65f6 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5206"

    goto :goto_37

    :cond_2d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5c0f\u65f6"

    :goto_37
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3f
    cmp-long v0, v2, v0

    if-lez v0, :cond_55

    .line 458
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5206\u949f"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 459
    :cond_55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x1

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u79d2"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static exportCard(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 6

    .line 129
    invoke-static {p0}, Laurabuyfix/ShareCardBuilder;->appContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 131
    :cond_7
    invoke-static {p0}, Laurabuyfix/ShareCardBuilder;->activityOf(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v1

    .line 132
    const-string v2, "\u6b63\u5728\u751f\u6210\u5355\u56fe\u2026"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 133
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Laurabuyfix/ShareCardBuilder$2;

    invoke-direct {v3, v0, p0, p1, v1}, Laurabuyfix/ShareCardBuilder$2;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 159
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 442
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    return-object p0

    .line 443
    :catchall_11
    :try_start_11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_22

    return-object p0

    :catchall_22
    return-object v0
.end method

.method private static findTextViewContains(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 7

    const/4 v0, 0x0

    .line 475
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3b

    .line 476
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 477
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_2b

    .line 478
    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_2b

    .line 479
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0x8

    if-gt v3, v4, :cond_2b

    return-object v2

    .line 481
    :cond_2b
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_38

    .line 482
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Laurabuyfix/ShareCardBuilder;->findTextViewContains(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_38

    return-object v1

    :cond_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTextViewExact(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    const/4 v0, 0x0

    .line 463
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 464
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 465
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1d

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1d

    return-object v2

    .line 466
    :cond_1d
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2a

    .line 467
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Laurabuyfix/ShareCardBuilder;->findTextViewExact(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_2a

    return-object v1

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static logErr(Ljava/lang/Throwable;)V
    .registers 1

    .line 490
    :try_start_0
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private static placeMiniButton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;I)V
    .registers 11

    if-eqz p0, :cond_ad

    .line 66
    :try_start_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_c

    goto/16 :goto_ad

    .line 67
    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x51f40001

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1c

    return-void

    .line 69
    :cond_1c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 71
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 72
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v2

    .line 73
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, 0xffffff

    and-int/2addr v5, p3

    const/high16 v6, 0x18000000

    or-int/2addr v5, v6

    .line 74
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 75
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 76
    new-instance v4, Laurabuyfix/ShareCardBuilder$ShareGlyphView;

    invoke-direct {v4, p0, p3}, Laurabuyfix/ShareCardBuilder$ShareGlyphView;-><init>(Landroid/content/Context;I)V

    .line 77
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p3, 0x41800000    # 16.0f

    mul-float/2addr p3, v2

    float-to-int p3, p3

    const/16 v5, 0x11

    invoke-direct {p0, p3, p3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance p0, Laurabuyfix/ShareCardBuilder$1;

    invoke-direct {p0, p1, p2}, Laurabuyfix/ShareCardBuilder$1;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 82
    instance-of p0, v0, Landroid/widget/FrameLayout;

    if-eqz p0, :cond_80

    .line 83
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p1, 0x41e00000    # 28.0f

    mul-float/2addr p1, v2

    float-to-int p1, p1

    const/16 p2, 0x15

    invoke-direct {p0, p1, p1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr v2, p1

    float-to-int p1, v2

    .line 84
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 85
    invoke-virtual {v0, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_ad

    .line 86
    :cond_80
    instance-of p0, v0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_a4

    move-object p0, v0

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result p0

    if-nez p0, :cond_a4

    .line 87
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p1, 0x41d00000    # 26.0f

    mul-float/2addr p1, v2

    float-to-int p1, p1

    invoke-direct {p0, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr v2, p1

    float-to-int p1, v2

    .line 88
    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 p1, 0x10

    .line 89
    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 90
    invoke-virtual {v0, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_ad

    :cond_a4
    const/4 p0, 0x0

    .line 92
    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V
    :try_end_a8
    .catchall {:try_start_2 .. :try_end_a8} :catchall_a9

    goto :goto_ad

    :catchall_a9
    move-exception p0

    .line 95
    invoke-static {p0}, Laurabuyfix/ShareCardBuilder;->logErr(Ljava/lang/Throwable;)V

    :cond_ad
    :goto_ad
    return-void
.end method

.method private static readStats(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 436
    const-string v0, "lastStats"

    invoke-static {p0, v0}, Laurabuyfix/ShareCardBuilder;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 350
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 351
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MelodyMusic_Card_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd_HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 352
    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    const-string v2, "mime_type"

    const-string v3, "image/png"

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/16 v4, 0x64

    if-lt v2, v3, :cond_76

    .line 357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/AliveSmusic"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "relative_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_74

    .line 360
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0

    if-eqz p0, :cond_74

    .line 361
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v1, v4, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    :cond_74
    const/4 p0, 0x0

    goto :goto_b5

    .line 364
    :cond_76
    new-instance v0, Ljava/io/File;

    sget-object v2, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "AliveSmusic"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 365
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_8c

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 366
    :cond_8c
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 367
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 368
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v3, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 369
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 371
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MelodyMusic"

    invoke-static {p0, p1, v1, v0}, Landroid/provider/MediaStore$Images$Media;->insertImage(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    move-object p0, v2

    .line 373
    :goto_b5
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static shareTo(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 10

    .line 377
    const-string v0, "android.intent.extra.STREAM"

    const-string v1, "image/png"

    const-string v2, "android.intent.action.SEND"

    if-nez p0, :cond_9

    return-void

    :cond_9
    const/4 v3, 0x0

    if-nez p1, :cond_16

    .line 379
    const-string p1, "\u56fe\u7247\u5df2\u4fdd\u5b58\u5230\u76f8\u518c"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_16
    const/4 v4, 0x1

    .line 383
    :try_start_17
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 384
    invoke-virtual {v5, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 385
    invoke-virtual {v5, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 386
    invoke-virtual {v5, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p2, :cond_34

    .line 387
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_34

    .line 388
    invoke-virtual {v5, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 389
    invoke-virtual {p0, v5}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 392
    :cond_34
    const-string p2, "\u5206\u4eab\u6d77\u62a5"

    invoke-static {v5, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3d
    .catchall {:try_start_17 .. :try_end_3d} :catchall_3e

    goto :goto_5f

    .line 395
    :catchall_3e
    :try_start_3e
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p2, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 397
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 398
    invoke-virtual {p2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 399
    const-string p1, "\u5206\u4eab\u56fe\u7247"

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_55
    .catchall {:try_start_3e .. :try_end_55} :catchall_56

    goto :goto_5f

    .line 401
    :catchall_56
    const-string p1, "\u56fe\u7247\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff0c\u53ef\u4ece\u76f8\u518c\u5206\u4eab"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_5f
    return-void
.end method

.method private static showInPosterDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;Ljava/lang/Object;)V
    .registers 12

    const/4 v0, 0x0

    .line 164
    :try_start_1
    const-string v1, "aurabuyfix.AuraPoster"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 165
    const-string v2, "sLastCtrl"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 166
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 167
    invoke-virtual {v2, v0, p4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 168
    const-string p4, "showPreviewDialog"

    const-class v2, Landroid/app/Activity;

    const-class v4, Landroid/graphics/Bitmap;

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/File;

    filled-new-array {v2, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, p4, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p4

    .line 169
    invoke-virtual {p4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 170
    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p4, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    move-exception p1

    .line 173
    invoke-static {p1}, Laurabuyfix/ShareCardBuilder;->logErr(Ljava/lang/Throwable;)V

    if-eqz p2, :cond_38

    goto :goto_40

    :cond_38
    if-eqz p3, :cond_3f

    .line 177
    :try_start_3a
    invoke-static {p3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    goto :goto_40

    :cond_3f
    move-object p2, v0

    .line 178
    :goto_40
    const-string p1, "com.tencent.mobileqq"

    invoke-static {p0, p2, p1}, Laurabuyfix/ShareCardBuilder;->shareTo(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    :try_end_45
    .catchall {:try_start_3a .. :try_end_45} :catchall_45

    :catchall_45
    return-void
.end method

.method private static toL(Ljava/lang/Object;)J
    .registers 3

    .line 452
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x0

    :goto_d
    return-wide v0
.end method
