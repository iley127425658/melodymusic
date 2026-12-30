.class public final Laurabuyfix/ReportPoster;
.super Ljava/lang/Object;
.source "ReportPoster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportPoster$PosterData;,
        Laurabuyfix/ReportPoster$TopArtist;,
        Laurabuyfix/ReportPoster$TopSong;
    }
.end annotation


# static fields
.field private static final BTN_LABEL:Ljava/lang/String; = "\u5bfc\u51fa\u542c\u6b4c\u6d77\u62a5"

.field private static final EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final IMG_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final PH:I

.field private static final PW:I

.field private static final S:F = 2.0f

.field private static final SLOT_NAMES:[Ljava/lang/String;

.field private static TF_BLACK:Landroid/graphics/Typeface;

.field private static TF_BOLD:Landroid/graphics/Typeface;

.field private static TF_REG:Landroid/graphics/Typeface;

.field private static final WEEK_CN:[Ljava/lang/String;

.field private static sDialog:Landroid/app/Dialog;

.field private static sLastSavedFile:Ljava/io/File;

.field private static sLastSavedUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ReportPoster;->MAIN:Landroid/os/Handler;

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/ReportPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 75
    const/high16 v0, 0x44980000    # 1216.0f

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Laurabuyfix/ReportPoster;->PW:I

    .line 76
    const/high16 v0, 0x45070000    # 2160.0f

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Laurabuyfix/ReportPoster;->PH:I

    .line 78
    const-string v2, "\u51cc\u6668"

    const-string v3, "\u6e05\u6668"

    const-string v4, "\u4e0a\u5348"

    const-string v5, "\u5348\u540e"

    const-string v6, "\u508d\u665a"

    const-string v7, "\u591c\u665a"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportPoster;->SLOT_NAMES:[Ljava/lang/String;

    .line 79
    const-string v2, "\u5468\u65e5"

    const-string v3, "\u5468\u4e00"

    const-string v4, "\u5468\u4e8c"

    const-string v5, "\u5468\u4e09"

    const-string v6, "\u5468\u56db"

    const-string v7, "\u5468\u4e94"

    const-string v8, "\u5468\u516d"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportPoster;->WEEK_CN:[Ljava/lang/String;

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ReportPoster;->IMG_CACHE:Ljava/util/HashMap;

    .line 623
    const-string v0, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    sput-object v3, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    .line 624
    const-string v3, "sans-serif-black"

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    sput-object v2, Laurabuyfix/ReportPoster;->TF_BLACK:Landroid/graphics/Typeface;

    .line 625
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    return-void
.end method

.method private static R(F)F
    .locals 1

    .line 627
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    return p0
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->buildPoster(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .locals 0

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/ReportPoster;->sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$200()Landroid/net/Uri;
    .locals 1

    .line 69
    sget-object v0, Laurabuyfix/ReportPoster;->sLastSavedUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$202(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 69
    sput-object p0, Laurabuyfix/ReportPoster;->sLastSavedUri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$302(Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 69
    sput-object p0, Laurabuyfix/ReportPoster;->sLastSavedFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$400()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 69
    sget-object v0, Laurabuyfix/ReportPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$500(Landroid/view/View;ZLjava/lang/String;)V
    .locals 0

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/ReportPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0

    .line 69
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/ReportPoster;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$800()Landroid/os/Handler;
    .locals 1

    .line 69
    sget-object v0, Laurabuyfix/ReportPoster;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static buildLabelsAndPersona(Laurabuyfix/ReportPoster$PosterData;)V
    .locals 16

    .line 395
    move-object/from16 v0, p0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 396
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 397
    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    add-int/2addr v5, v2

    .line 398
    const/4 v6, 0x5

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 399
    sget-object v7, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v2

    const-string v9, "%d.%02d"

    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 401
    iget v8, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    const/4 v9, 0x3

    if-ne v8, v2, :cond_0

    .line 402
    const-string v7, "\u4eca\u65e5"

    iput-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->pillText:Ljava/lang/String;

    .line 403
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->bigText:Ljava/lang/String;

    .line 404
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 DAILY REPORT"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 405
    sget-object v7, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    new-array v8, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v8, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v8, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v8, v4

    const-string v3, "%d.%02d.%02d \u4eca\u65e5\u542c\u6b4c\u62a5\u544a"

    invoke-static {v7, v3, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/ReportPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 406
    iget-object v3, v0, Laurabuyfix/ReportPoster$PosterData;->rangeLabel:Ljava/lang/String;

    iput-object v3, v0, Laurabuyfix/ReportPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 407
    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v7, v2

    const-string v1, "%02d.%02d"

    invoke-static {v3, v1, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->topListTag:Ljava/lang/String;

    goto/16 :goto_0

    .line 408
    :cond_0
    iget v1, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    if-ne v1, v4, :cond_1

    .line 409
    const-string v1, "\u5468\u5ea6"

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->pillText:Ljava/lang/String;

    .line 410
    const-string v1, "7"

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->bigText:Ljava/lang/String;

    .line 411
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 WEEKLY REPORT"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 412
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u8fd17\u5929\u542c\u6b4c\u62a5\u544a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 413
    const-string v1, "\u8fd1 7 \u5929"

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 414
    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->topListTag:Ljava/lang/String;

    goto :goto_0

    .line 416
    :cond_1
    const-string v1, "\u5e74\u5ea6"

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->pillText:Ljava/lang/String;

    .line 417
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->bigText:Ljava/lang/String;

    .line 418
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 YEARLY REPORT"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u5e74\u5ea6\u542c\u6b4c\u62a5\u544a"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 420
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 421
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->topListTag:Ljava/lang/String;

    .line 424
    :goto_0
    iget v1, v0, Laurabuyfix/ReportPoster$PosterData;->uniqueSongs:I

    int-to-double v7, v1

    iget v1, v0, Laurabuyfix/ReportPoster$PosterData;->totalPlays:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v11, v1

    div-double/2addr v7, v11

    .line 425
    const-wide/high16 v11, 0x4041000000000000L    # 34.0

    const-wide v13, 0x405cc00000000000L    # 115.0

    mul-double/2addr v7, v13

    add-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v1, v7

    .line 426
    const/16 v3, 0x26

    const/16 v5, 0x5f

    invoke-static {v1, v3, v5}, Laurabuyfix/ReportPoster;->clampInt(III)I

    move-result v1

    .line 427
    iget v3, v0, Laurabuyfix/ReportPoster$PosterData;->genreCount:I

    if-lez v3, :cond_2

    iget v3, v0, Laurabuyfix/ReportPoster$PosterData;->nonPopGenreCount:I

    int-to-float v3, v3

    const/high16 v5, 0x42200000    # 40.0f

    mul-float/2addr v3, v5

    iget v5, v0, Laurabuyfix/ReportPoster$PosterData;->genreCount:I

    int-to-float v5, v5

    div-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_1

    :cond_2
    const/16 v3, 0x14

    .line 428
    :goto_1
    const/16 v5, 0x2e

    add-int/2addr v3, v5

    iget v7, v0, Laurabuyfix/ReportPoster$PosterData;->wordsCount:I

    const/16 v8, 0xb

    rem-int/2addr v7, v8

    add-int/2addr v3, v7

    const/16 v7, 0x2d

    const/16 v11, 0x5e

    invoke-static {v3, v7, v11}, Laurabuyfix/ReportPoster;->clampInt(III)I

    move-result v3

    .line 429
    iget-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    if-eqz v7, :cond_4

    iget-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    .line 430
    const-string v11, "\u7eaf\u97f3\u4e50"

    invoke-virtual {v7, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v11, "\u53e4\u5178"

    invoke-virtual {v7, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v11, "\u5668\u4e50"

    invoke-virtual {v7, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    :cond_3
    move v7, v2

    goto :goto_2

    :cond_4
    move v7, v10

    .line 431
    :goto_2
    if-eqz v7, :cond_5

    goto :goto_3

    :cond_5
    const/16 v5, 0x3f

    :goto_3
    iget v7, v0, Laurabuyfix/ReportPoster$PosterData;->totalPlays:I

    rem-int/lit8 v7, v7, 0x15

    add-int/2addr v5, v7

    const/16 v7, 0x8

    sub-int/2addr v5, v7

    const/16 v11, 0x30

    const/16 v12, 0x5a

    invoke-static {v5, v11, v12}, Laurabuyfix/ReportPoster;->clampInt(III)I

    move-result v5

    .line 433
    const/16 v11, 0x3e

    if-lt v1, v11, :cond_6

    const/16 v11, 0x45

    goto :goto_4

    :cond_6
    const/16 v11, 0x49

    .line 434
    :goto_4
    iget-object v12, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    if-eqz v12, :cond_8

    iget-object v12, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v13, "\u6d41\u884c"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7

    iget-object v12, v0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v13, "\u8bf4\u5531"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_8

    :cond_7
    const/16 v12, 0x53

    goto :goto_5

    :cond_8
    const/16 v12, 0x4e

    .line 435
    :goto_5
    const/16 v13, 0x3a

    if-lt v5, v13, :cond_9

    const/16 v13, 0x46

    goto :goto_6

    :cond_9
    const/16 v13, 0x54

    .line 436
    :goto_6
    const/16 v14, 0x38

    if-lt v1, v14, :cond_a

    const/16 v14, 0x50

    goto :goto_7

    :cond_a
    const/16 v14, 0x4a

    .line 437
    :goto_7
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Laurabuyfix/ReportPoster$PosterData;->personaCode:Ljava/lang/String;

    .line 439
    const/16 v8, 0x10

    new-array v11, v8, [[Ljava/lang/String;

    const-string v12, "ENFP"

    const-string v13, "\u7075\u611f\u6f2b\u6e38\u8005"

    const-string v14, "\u4f60\u4ece\u591a\u5143\u7684\u58f0\u97f3\u91cc\u83b7\u5f97\u80fd\u91cf\uff0c\u4e5f\u613f\u610f\u628a\u597d\u6b4c\u5206\u4eab\u7ed9\u8eab\u8fb9\u7684\u4eba\u3002"

    filled-new-array {v12, v13, v14}, [Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v10

    const-string v12, "ENFJ"

    const-string v13, "\u6c1b\u56f4\u70b9\u4eae\u8005"

    const-string v14, "\u4f60\u603b\u80fd\u627e\u5230\u6070\u5230\u597d\u5904\u7684\u90a3\u9996\u6b4c\uff0c\u8ba9\u5e73\u51e1\u7684\u65f6\u523b\u4e5f\u6709\u4e86\u5149\u3002"

    filled-new-array {v12, v13, v14}, [Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v2

    const-string v12, "ENTP"

    const-string v13, "\u65cb\u5f8b\u5192\u9669\u5bb6"

    const-string v14, "\u4f60\u4e0d\u6ee1\u8db3\u4e8e\u5faa\u73af\u65e7\u65cb\u5f8b\uff0c\u603b\u5728\u4e0b\u4e00\u9996\u6b4c\u91cc\u5bfb\u627e\u65b0\u7684\u60ca\u559c\u3002"

    filled-new-array {v12, v13, v14}, [Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v4

    const-string v12, "ENTJ"

    const-string v13, "\u8282\u62cd\u6307\u6325\u5b98"

    const-string v14, "\u4f60\u7684\u6b4c\u5355\u50cf\u7cbe\u5fc3\u7f16\u6392\u7684\u65c5\u7a0b\uff0c\u8282\u594f\u5206\u660e\uff0c\u76f4\u5954\u5fc3\u4e2d\u7684\u76ee\u6807\u3002"

    filled-new-array {v12, v13, v14}, [Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v9

    const/4 v9, 0x4

    const-string v12, "ESFP"

    const-string v13, "\u73b0\u573a\u73a9\u5bb6"

    const-string v14, "\u97f3\u4e50\u5bf9\u4f60\u6765\u8bf4\u5c31\u662f\u5f53\u4e0b\u7684\u70ed\u6d6a\uff0c\u8d8a\u5f8b\u52a8\u8d8a\u80fd\u70b9\u71c3\u5fc3\u60c5\u3002"

    filled-new-array {v12, v13, v14}, [Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v9

    const-string v9, "ESFJ"

    const-string v12, "\u70ed\u5355\u6536\u85cf\u5bb6"

    const-string v13, "\u4f60\u8bb0\u5f97\u6bcf\u9996\u719f\u6089\u65cb\u5f8b\u7684\u6e29\u5ea6\uff0c\u4e5f\u559c\u6b22\u628a\u5feb\u4e50\u5206\u4eab\u7ed9\u540c\u9891\u7684\u4eba\u3002"

    filled-new-array {v9, v12, v13}, [Ljava/lang/String;

    move-result-object v9

    aput-object v9, v11, v6

    const/4 v6, 0x6

    const-string v9, "ESTP"

    const-string v12, "\u9f13\u70b9\u8ffd\u98ce\u8005"

    const-string v13, "\u76f4\u7ed9\u7684\u91cd\u62cd\u548c\u660e\u5feb\u7684\u65cb\u5f8b\uff0c\u662f\u4f60\u7ed9\u65e5\u5e38\u5145\u7535\u7684\u65b9\u5f0f\u3002"

    filled-new-array {v9, v12, v13}, [Ljava/lang/String;

    move-result-object v9

    aput-object v9, v11, v6

    const/4 v6, 0x7

    const-string v9, "ESTJ"

    const-string v12, "\u6b4c\u5355\u638c\u8235\u4eba"

    const-string v13, "\u4f60\u6709\u81ea\u5df1\u7684\u542c\u6b4c\u79e9\u5e8f\uff0c\u7ecf\u5178\u4e0e\u597d\u54c1\u5473\u5728\u4f60\u7684\u5217\u8868\u91cc\u4ece\u4e0d\u7f3a\u5e2d\u3002"

    filled-new-array {v9, v12, v13}, [Ljava/lang/String;

    move-result-object v9

    aput-object v9, v11, v6

    const-string v6, "INFP"

    const-string v9, "\u7075\u9b42\u7ec7\u68a6\u8005"

    const-string v12, "\u4f60\u5728\u65cb\u5f8b\u91cc\u5b89\u653e\u7ec6\u817b\u7684\u60c5\u7eea\uff0c\u4e00\u9996\u6b4c\u5c31\u662f\u4e00\u6bb5\u5c0f\u5c0f\u7684\u5b87\u5b99\u3002"

    filled-new-array {v6, v9, v12}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v11, v7

    const/16 v6, 0x9

    const-string v7, "INFJ"

    const-string v9, "\u6df1\u6d77\u5171\u9e23\u8005"

    const-string v12, "\u4f60\u504f\u7231\u6709\u6545\u4e8b\u548c\u4f59\u97f5\u7684\u58f0\u97f3\uff0c\u5728\u5b89\u9759\u5904\u542c\u89c1\u6700\u6df1\u7684\u5171\u9e23\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    const/16 v6, 0xa

    const-string v7, "INTP"

    const-string v9, "\u58f0\u573a\u89c2\u6d4b\u5458"

    const-string v12, "\u4f60\u4eab\u53d7\u89e3\u6784\u7f16\u66f2\u4e0e\u97f3\u8272\u7ec6\u8282\uff0c\u72ec\u5904\u65f6\u7684\u6b4c\u5355\u6700\u50cf\u5b9e\u9a8c\u5ba4\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    const-string v6, "INTJ"

    const-string v7, "\u8282\u594f\u5efa\u7b51\u5e08"

    const-string v9, "\u4f60\u5bf9\u97f3\u4e50\u6709\u72ec\u7279\u7684\u5ba1\u7f8e\u5750\u6807\uff0c\u53ea\u8ba9\u771f\u6b63\u6253\u52a8\u4f60\u7684\u4f5c\u54c1\u7559\u4e0b\u3002"

    filled-new-array {v6, v7, v9}, [Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xb

    aput-object v6, v11, v7

    const/16 v6, 0xc

    const-string v7, "ISFP"

    const-string v9, "\u611f\u5b98\u6f2b\u6e38\u5bb6"

    const-string v12, "\u4f60\u968f\u76f4\u89c9\u6311\u9009\u65cb\u5f8b\uff0c\u5728\u67d4\u8f6f\u7684\u58f0\u54cd\u91cc\u6162\u6162\u5ea6\u8fc7\u81ea\u5df1\u7684\u65f6\u5149\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    const/16 v6, 0xd

    const-string v7, "ISFJ"

    const-string v9, "\u65f6\u5149\u7559\u58f0\u673a"

    const-string v12, "\u719f\u6089\u7684\u65cb\u5f8b\u662f\u4f60\u7684\u5b89\u5fc3\u89d2\u843d\uff0c\u6bcf\u4e00\u9996\u8001\u6b4c\u90fd\u85cf\u7740\u4e00\u6bb5\u8bb0\u5fc6\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    const/16 v6, 0xe

    const-string v7, "ISTP"

    const-string v9, "\u51b7\u611f\u5f8b\u52a8\u8005"

    const-string v12, "\u4f60\u4e0d\u8ffd\u6c42\u55a7\u95f9\u7684\u6807\u7b7e\uff0c\u5e72\u51c0\u5229\u843d\u7684\u8282\u62cd\u6700\u80fd\u8bf4\u5230\u4f60\u5fc3\u91cc\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    const/16 v6, 0xf

    const-string v7, "ISTJ"

    const-string v9, "\u7ecf\u5178\u5b88\u62a4\u8005"

    const-string v12, "\u7ecf\u5f97\u8d77\u65f6\u95f4\u68c0\u9a8c\u7684\u65cb\u5f8b\u6700\u503c\u5f97\u53cd\u590d\u8046\u542c\uff0c\u957f\u60c5\u662f\u4f60\u7684\u5e95\u8272\u3002"

    filled-new-array {v7, v9, v12}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    .line 457
    const-string v6, "\u72ec\u7279\u542c\u53cb"

    iput-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->personaTitle:Ljava/lang/String;

    .line 458
    const-string v6, "\u6bcf\u4e00\u9996\u5355\u66f2\u5faa\u73af\u4e0e\u5076\u9047\uff0c\u90fd\u5728\u62fc\u51fa\u5c5e\u4e8e\u4f60\u7684\u97f3\u4e50\u6027\u683c\u3002"

    iput-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->personaDesc:Ljava/lang/String;

    .line 459
    move v6, v10

    :goto_8
    if-ge v6, v8, :cond_c

    .line 460
    aget-object v7, v11, v6

    aget-object v7, v7, v10

    iget-object v9, v0, Laurabuyfix/ReportPoster$PosterData;->personaCode:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 461
    aget-object v7, v11, v6

    aget-object v7, v7, v2

    iput-object v7, v0, Laurabuyfix/ReportPoster$PosterData;->personaTitle:Ljava/lang/String;

    .line 462
    aget-object v6, v11, v6

    aget-object v6, v6, v4

    iput-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->personaDesc:Ljava/lang/String;

    .line 463
    goto :goto_9

    .line 459
    :cond_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 467
    :cond_c
    :goto_9
    iget-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "% \u5f00\u653e\u63a2\u7d22"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v10

    .line 468
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "% \u60f3\u8c61\u6f2b\u6e38"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 469
    iget-object v0, v0, Laurabuyfix/ReportPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "% \u611f\u53d7\u5171\u9e23"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    .line 470
    return-void
.end method

.method private static buildPoster(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 27

    .line 769
    invoke-static/range {p0 .. p1}, Laurabuyfix/ReportPoster;->collectData(Landroid/content/Context;Ljava/lang/Object;)Laurabuyfix/ReportPoster$PosterData;

    move-result-object v0

    .line 770
    invoke-static/range {p0 .. p0}, Laurabuyfix/ReportPoster;->loadUserProfile(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 772
    iget-object v2, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    iget-object v2, v2, Laurabuyfix/ReportPoster$TopSong;->artwork:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/ReportPoster;->coverUrlOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 773
    :goto_0
    if-eqz v2, :cond_1

    invoke-static {v2}, Laurabuyfix/ReportPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v3

    .line 774
    :goto_1
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    if-eqz v4, :cond_2

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-static {v4}, Laurabuyfix/ReportPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    move-object v10, v4

    goto :goto_2

    :cond_2
    move-object v10, v3

    .line 775
    :goto_2
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 776
    const/4 v4, 0x0

    :goto_3
    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 777
    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/ReportPoster$TopArtist;

    iget-object v5, v5, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/ReportPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 776
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 779
    :cond_3
    const/4 v13, 0x1

    aget-object v4, v1, v13

    invoke-static {v4}, Laurabuyfix/ReportPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v16

    .line 781
    sget v4, Laurabuyfix/ReportPoster;->PW:I

    sget v5, Laurabuyfix/ReportPoster;->PH:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 782
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 783
    invoke-static {}, Laurabuyfix/ReportPoster;->newPaint()Landroid/graphics/Paint;

    move-result-object v7

    .line 786
    invoke-virtual {v7}, Landroid/graphics/Paint;->reset()V

    .line 787
    new-instance v6, Landroid/graphics/LinearGradient;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v14, 0x430c0000    # 140.0f

    invoke-static {v14}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v20

    int-to-float v14, v5

    const/4 v15, 0x4

    new-array v13, v15, [I

    fill-array-data v13, :array_0

    new-array v12, v15, [F

    fill-array-data v12, :array_1

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v17, v6

    move/from16 v21, v14

    move-object/from16 v22, v13

    move-object/from16 v23, v12

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 790
    int-to-float v4, v4

    int-to-float v5, v5

    move-object/from16 v17, v8

    move/from16 v20, v4

    move/from16 v21, v5

    move-object/from16 v22, v7

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 791
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 794
    new-instance v4, Landroid/graphics/RadialGradient;

    const/high16 v5, 0x44020000    # 520.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v21

    const/high16 v6, 0x42200000    # 40.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v22

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v23

    const v24, 0x5ebaf0ff

    const v25, 0xbaf0ff

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v20, v4

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 795
    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v8, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 796
    new-instance v4, Landroid/graphics/RadialGradient;

    const/high16 v5, 0x42a00000    # 80.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v18

    const/high16 v5, 0x43d20000    # 420.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v19

    const/high16 v5, 0x43be0000    # 380.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v20

    const v21, 0x3068d0ff

    const v22, 0x68d0ff

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v17, v4

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 797
    const/high16 v4, 0x42a00000    # 80.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x43d20000    # 420.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x43be0000    # 380.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-virtual {v8, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 798
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 801
    new-instance v4, Ljava/util/Random;

    const-wide/32 v5, 0x31774

    invoke-direct {v4, v5, v6}, Ljava/util/Random;-><init>(J)V

    .line 802
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 803
    const/4 v5, 0x0

    :goto_4
    const/16 v6, 0x37

    const/high16 v12, 0x40000000    # 2.0f

    const/high16 v13, 0x3f800000    # 1.0f

    if-ge v5, v6, :cond_4

    .line 804
    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v6

    const/high16 v14, 0x44180000    # 608.0f

    mul-float/2addr v6, v14

    .line 805
    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v14

    const/high16 v17, 0x447f0000    # 1020.0f

    mul-float v14, v14, v17

    .line 806
    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v17

    mul-float v17, v17, v12

    add-float v17, v17, v13

    .line 807
    const/16 v12, 0x50

    invoke-virtual {v4, v12}, Ljava/util/Random;->nextInt(I)I

    move-result v12

    add-int/lit8 v12, v12, 0x28

    shl-int/lit8 v12, v12, 0x18

    const v13, 0xffffff

    or-int/2addr v12, v13

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 808
    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-static {v14}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v12

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v13

    invoke-virtual {v8, v6, v12, v13, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 803
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 812
    :cond_4
    const/high16 v17, 0x42680000    # 58.0f

    const/high16 v18, 0x42480000    # 50.0f

    const/high16 v19, 0x41c00000    # 24.0f

    const/4 v4, 0x0

    aget-object v20, v1, v4

    move-object v14, v8

    move v6, v15

    move-object v15, v7

    invoke-static/range {v14 .. v20}, Laurabuyfix/ReportPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 813
    const/high16 v4, 0x41a80000    # 21.0f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v14, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/4 v15, -0x1

    invoke-static {v7, v4, v15, v5, v14}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 814
    const/high16 v4, 0x40200000    # 2.5f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    invoke-static {v13}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const v14, 0x330b2b52

    const/4 v3, 0x0

    invoke-virtual {v7, v4, v3, v5, v14}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 815
    const/4 v4, 0x0

    aget-object v19, v1, v4

    const/high16 v20, 0x42c00000    # 96.0f

    const/high16 v21, 0x423c0000    # 47.0f

    const/high16 v22, 0x43a00000    # 320.0f

    move-object/from16 v17, v8

    move-object/from16 v18, v7

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 816
    const/4 v1, 0x0

    invoke-virtual {v7, v3, v3, v3, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 817
    const v1, -0x47000001

    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v7, v14, v1, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 818
    const/high16 v21, 0x428c0000    # 70.0f

    const/high16 v22, 0x43aa0000    # 340.0f

    const-string v19, "MelodyMusic \u00b7 \u542c\u6b4c\u62a5\u544a"

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 820
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v4, 0x44000000    # 512.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x420c0000    # 35.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v17, 0x44100000    # 576.0f

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    const/high16 v17, 0x42860000    # 67.0f

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v13

    invoke-direct {v1, v4, v5, v6, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 821
    invoke-virtual {v7}, Landroid/graphics/Paint;->reset()V

    .line 822
    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 823
    const v4, 0x38ffffff

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 824
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v8, v1, v4, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 825
    sget-object v4, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v7, v13, v15, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 826
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v5, 0x424c0000    # 51.0f

    invoke-static {v7, v5}, Laurabuyfix/ReportPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v5

    invoke-virtual {v8, v4, v1, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 829
    const v1, -0x3d000001    # -127.99999f

    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v7, v14, v1, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 830
    const v1, 0x3e3851ec    # 0.18f

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 831
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->eyebrow:Ljava/lang/String;

    const/high16 v26, 0x42000000    # 32.0f

    invoke-static/range {v26 .. v26}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x42d60000    # 107.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v8, v1, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 832
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 834
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->bigText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v6, 0x2

    if-le v1, v6, :cond_5

    const/high16 v1, 0x42e80000    # 116.0f

    goto :goto_5

    :cond_5
    const/high16 v1, 0x431c0000    # 156.0f

    :goto_5
    const v4, -0x90401

    sget-object v5, Laurabuyfix/ReportPoster;->TF_BLACK:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v7, v1, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 835
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v1

    const/high16 v4, 0x40200000    # 2.5f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const v5, 0x2e0b2b52

    invoke-virtual {v7, v1, v3, v4, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 836
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->bigText:Ljava/lang/String;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x43800000    # 256.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v8, v1, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 837
    const/4 v1, 0x0

    invoke-virtual {v7, v3, v3, v3, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 839
    sget-object v1, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v7, v6, v15, v1, v4}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 840
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->subTitle:Ljava/lang/String;

    const/high16 v20, 0x42000000    # 32.0f

    const/high16 v21, 0x439e0000    # 316.0f

    const/high16 v22, 0x43be0000    # 380.0f

    move-object/from16 v17, v8

    move-object/from16 v18, v7

    move-object/from16 v19, v1

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 841
    const v1, -0x29000001

    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v7, v13, v1, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 842
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->dateRight:Ljava/lang/String;

    const/high16 v20, 0x44100000    # 576.0f

    const/high16 v22, 0x432a0000    # 170.0f

    move-object/from16 v19, v1

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 845
    const/high16 v19, 0x41f00000    # 30.0f

    const/high16 v20, 0x43a80000    # 336.0f

    const v21, 0x44108000    # 578.0f

    const v22, 0x44288000    # 674.0f

    const/high16 v23, 0x41d00000    # 26.0f

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 846
    const v1, -0x38000001

    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v7, v6, v1, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 847
    const v1, 0x3e19999a    # 0.15f

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 848
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MUSIC PERSONA \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const v18, 0x43b98000    # 371.0f

    invoke-static/range {v18 .. v18}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-virtual {v8, v1, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 849
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 851
    const/high16 v1, 0x42500000    # 52.0f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_BLACK:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v7, v1, v15, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 852
    iget-object v1, v0, Laurabuyfix/ReportPoster$PosterData;->personaCode:Ljava/lang/String;

    .line 853
    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x43d80000    # 432.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-virtual {v8, v1, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 854
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v12

    .line 856
    const/high16 v5, 0x41a80000    # 21.0f

    .line 857
    sget-object v6, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v7, v5, v15, v6, v3}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 858
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->personaTitle:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 859
    :goto_6
    add-float v6, v1, v13

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v18

    div-float v18, v18, v12

    add-float v6, v6, v18

    const/high16 v18, 0x43bd0000    # 378.0f

    cmpl-float v6, v6, v18

    if-lez v6, :cond_6

    const/high16 v6, 0x41700000    # 15.0f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_6

    .line 860
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    .line 861
    sget-object v6, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v7, v5, v15, v6, v12}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v12, 0x40000000    # 2.0f

    goto :goto_6

    .line 863
    :cond_6
    add-float/2addr v1, v4

    add-float/2addr v1, v14

    invoke-static {v1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v1

    const/high16 v4, 0x43d60000    # 428.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    invoke-virtual {v8, v3, v1, v4, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 866
    const v6, 0x43f88000    # 497.0f

    const/high16 v1, 0x43ce0000    # 412.0f

    const/high16 v3, 0x42780000    # 62.0f

    move-object v4, v8

    move-object v5, v7

    const/high16 v12, 0x41900000    # 18.0f

    const/4 v14, 0x2

    move-object v14, v7

    move v7, v1

    move-object v1, v8

    move v8, v3

    move-object v3, v9

    move-object v9, v2

    invoke-static/range {v4 .. v9}, Laurabuyfix/ReportPoster;->drawVinyl(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFLandroid/graphics/Bitmap;)V

    .line 868
    const v4, -0x23000001

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {v14, v7, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 869
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->personaDesc:Ljava/lang/String;

    const/high16 v20, 0x42400000    # 48.0f

    const/high16 v21, 0x43e80000    # 464.0f

    const/high16 v22, 0x43bd0000    # 378.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    move-object/from16 v19, v4

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 872
    const/4 v9, 0x3

    new-array v4, v9, [F

    fill-array-data v4, :array_2

    .line 873
    const v5, 0x4322999a    # 162.6f

    .line 874
    const/4 v6, 0x0

    :goto_7
    if-ge v6, v9, :cond_7

    .line 875
    new-instance v7, Landroid/graphics/RectF;

    aget v8, v4, v6

    invoke-static {v8}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v8

    const/high16 v17, 0x43f50000    # 490.0f

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v9

    aget v17, v4, v6

    add-float v17, v17, v5

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const v17, 0x44018000    # 518.0f

    invoke-static/range {v17 .. v17}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v12

    invoke-direct {v7, v8, v9, v5, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 876
    invoke-virtual {v14}, Landroid/graphics/Paint;->reset()V

    .line 877
    const/4 v5, 0x1

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 878
    const v5, 0x34ffffff

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 879
    invoke-static {v13}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-static {v13}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v8

    invoke-virtual {v1, v7, v5, v8, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 880
    const v5, 0x3f19999a    # 0.6f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 881
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 882
    const v5, 0x3dffffff    # 0.12499999f

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 883
    invoke-static {v13}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-static {v13}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v8

    invoke-virtual {v1, v7, v5, v8, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 884
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 885
    const/high16 v5, 0x41380000    # 11.5f

    sget-object v8, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {v14, v5, v15, v8, v9}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 886
    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->tags:[Ljava/lang/String;

    aget-object v5, v5, v6

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    const/high16 v8, 0x43fc0000    # 504.0f

    invoke-static {v14, v8}, Laurabuyfix/ReportPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v8

    invoke-virtual {v1, v5, v7, v8, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 874
    add-int/lit8 v6, v6, 0x1

    const v5, 0x4322999a    # 162.6f

    const/4 v9, 0x3

    const/high16 v12, 0x41900000    # 18.0f

    goto/16 :goto_7

    .line 890
    :cond_7
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v12, 0x42380000    # 46.0f

    invoke-static {v12}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x44050000    # 532.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    const v7, 0x440c8000    # 562.0f

    invoke-static {v7}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v7

    const/high16 v8, 0x44250000    # 660.0f

    invoke-static {v8}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 891
    invoke-virtual {v14}, Landroid/graphics/Paint;->reset()V

    .line 892
    const/4 v5, 0x1

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 893
    const v5, 0x22ffffff

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 894
    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v1, v4, v6, v5, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 896
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_8

    const-string v5, "\u4eca\u65e5"

    goto :goto_8

    :cond_8
    iget v5, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_9

    const-string v5, "\u8fd17\u5929"

    goto :goto_8

    :cond_9
    const-string v5, "\u5e74\u5ea6"

    :goto_8
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u6d3b\u8dc3\u65f6\u523b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 897
    const/4 v5, 0x4

    new-array v6, v5, [Ljava/lang/String;

    const-string v7, "\u542c\u6b4c\u65f6\u957f"

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const-string v7, "\u64ad\u653e\u6b21\u6570"

    const/4 v9, 0x1

    aput-object v7, v6, v9

    const-string v7, "\u6b4c\u66f2\u6570\u91cf"

    const/4 v9, 0x2

    aput-object v7, v6, v9

    const/4 v7, 0x3

    aput-object v4, v6, v7

    .line 898
    new-array v4, v5, [Ljava/lang/String;

    iget-wide v12, v0, Laurabuyfix/ReportPoster$PosterData;->totalSeconds:J

    .line 899
    invoke-static {v12, v13}, Laurabuyfix/ReportPoster;->durationZh(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v0, Laurabuyfix/ReportPoster$PosterData;->totalPlays:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u6b21"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v0, Laurabuyfix/ReportPoster$PosterData;->uniqueSongs:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u9996"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x2

    aput-object v5, v4, v7

    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->activeTime:Ljava/lang/String;

    const/4 v9, 0x3

    aput-object v5, v4, v9

    .line 904
    const/4 v5, 0x4

    new-array v7, v5, [[F

    new-array v5, v9, [F

    fill-array-data v5, :array_3

    const/4 v8, 0x0

    aput-object v5, v7, v8

    new-array v5, v9, [F

    fill-array-data v5, :array_4

    const/4 v8, 0x1

    aput-object v5, v7, v8

    new-array v5, v9, [F

    fill-array-data v5, :array_5

    const/4 v8, 0x2

    aput-object v5, v7, v8

    new-array v5, v9, [F

    fill-array-data v5, :array_6

    aput-object v5, v7, v9

    .line 907
    const/4 v5, 0x0

    :goto_9
    const/4 v8, 0x4

    if-ge v5, v8, :cond_a

    .line 908
    const v12, -0x40000001    # -1.9999999f

    sget-object v13, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v14, v9, v12, v13, v8}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 909
    aget-object v19, v6, v5

    aget-object v8, v7, v5

    const/4 v9, 0x0

    aget v20, v8, v9

    const/4 v9, 0x1

    aget v21, v8, v9

    const/high16 v22, 0x436b0000    # 235.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 910
    const/high16 v8, 0x41980000    # 19.0f

    sget-object v9, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v8, v15, v9, v12}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 911
    aget-object v19, v4, v5

    aget-object v8, v7, v5

    const/4 v12, 0x0

    aget v20, v8, v12

    const/4 v9, 0x2

    aget v21, v8, v9

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 907
    add-int/lit8 v5, v5, 0x1

    const/4 v9, 0x3

    goto :goto_9

    .line 915
    :cond_a
    const/4 v12, 0x0

    iget v4, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_b

    const-string v4, "\u4eca\u65e5"

    :goto_a
    move-object v13, v4

    goto :goto_b

    :cond_b
    iget v4, v0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_c

    const-string v4, "\u672c\u5468"

    goto :goto_a

    :cond_c
    const-string v4, "\u4eca\u5e74"

    goto :goto_a

    .line 916
    :goto_b
    const/high16 v19, 0x41f00000    # 30.0f

    const v20, 0x442c8000    # 690.0f

    const v21, 0x43978000    # 303.0f

    const/high16 v22, 0x444b0000    # 812.0f

    const/high16 v23, 0x41b00000    # 22.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 917
    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v9, -0x3b000001    # -2047.9999f

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v14, v6, v9, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 918
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u6700\u5e38\u542c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/high16 v20, 0x42380000    # 46.0f

    const v21, 0x4432c000    # 715.0f

    const/high16 v22, 0x43660000    # 230.0f

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 920
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const v4, 0x44358000    # 726.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v6, 0x42c80000    # 100.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    const/high16 v8, 0x44430000    # 780.0f

    invoke-static {v8}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v8

    invoke-direct {v7, v5, v4, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v8, 0x41400000    # 12.0f

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    if-eqz v4, :cond_d

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopSong;->title:Ljava/lang/String;

    goto :goto_c

    :cond_d
    const-string v4, "\u266a"

    :goto_c
    move-object/from16 v17, v4

    move-object v4, v1

    move-object v5, v14

    move-object v6, v2

    move v2, v9

    const/4 v12, 0x3

    move-object/from16 v9, v17

    invoke-static/range {v4 .. v9}, Laurabuyfix/ReportPoster;->drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V

    .line 922
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    if-eqz v4, :cond_e

    .line 923
    const/high16 v4, 0x41680000    # 14.5f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v4, v15, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 924
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopSong;->title:Ljava/lang/String;

    const/high16 v20, 0x42de0000    # 111.0f

    const v21, 0x443b8000    # 750.0f

    const/high16 v22, 0x43300000    # 176.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    move-object/from16 v19, v4

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 925
    const v4, -0x41000001    # -0.49999997f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v14, v7, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 926
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopSong;->artist:Ljava/lang/String;

    const/high16 v21, 0x44410000    # 772.0f

    move-object/from16 v19, v4

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_d

    .line 928
    :cond_e
    const v4, -0x33000001    # -1.3421772E8f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v14, v7, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 929
    const/high16 v20, 0x42de0000    # 111.0f

    const v21, 0x443d8000    # 758.0f

    const/high16 v22, 0x43300000    # 176.0f

    const-string v19, "\u6682\u65e0\u6b4c\u66f2\u8bb0\u5f55"

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 932
    :goto_d
    const v19, 0x439e8000    # 317.0f

    const v20, 0x442c8000    # 690.0f

    const v21, 0x44108000    # 578.0f

    const/high16 v22, 0x444b0000    # 812.0f

    const/high16 v23, 0x41b00000    # 22.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 933
    sget-object v4, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v14, v6, v2, v4, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 934
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u6b4c\u624b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/high16 v20, 0x43a70000    # 334.0f

    const v21, 0x4432c000    # 715.0f

    const/high16 v22, 0x43610000    # 225.0f

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 936
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v4, 0x43a70000    # 334.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const v5, 0x44358000    # 726.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x43c20000    # 388.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x44430000    # 780.0f

    invoke-static {v7}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v7

    invoke-direct {v8, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v9, 0x41400000    # 12.0f

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    if-eqz v4, :cond_f

    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    goto :goto_e

    :cond_f
    const-string v4, "\u97f3"

    :goto_e
    move-object v5, v1

    move-object v6, v14

    move-object v7, v10

    move-object v10, v4

    invoke-static/range {v5 .. v10}, Laurabuyfix/ReportPoster;->drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V

    .line 938
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    if-eqz v4, :cond_10

    .line 939
    const/high16 v4, 0x41680000    # 14.5f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v4, v15, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 940
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    iget-object v4, v4, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    const/high16 v20, 0x43c70000    # 398.0f

    const v21, 0x443b8000    # 750.0f

    const/high16 v22, 0x43240000    # 164.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    move-object/from16 v19, v4

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 941
    const/high16 v4, 0x41280000    # 10.5f

    const v5, -0x3d000001    # -127.99999f

    sget-object v6, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v4, v5, v6, v7}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 942
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    iget v5, v5, Laurabuyfix/ReportPoster$TopArtist;->plays:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u6b21\u64ad\u653e \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    iget v5, v5, Laurabuyfix/ReportPoster$TopArtist;->seconds:I

    invoke-static {v5}, Laurabuyfix/ReportPoster;->compactDur(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/high16 v21, 0x44410000    # 772.0f

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_f

    .line 944
    :cond_10
    const v4, -0x33000001    # -1.3421772E8f

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v14, v7, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 945
    const/high16 v20, 0x43c70000    # 398.0f

    const v21, 0x443d8000    # 758.0f

    const/high16 v22, 0x43240000    # 164.0f

    const-string v19, "\u6682\u65e0\u6b4c\u624b\u8bb0\u5f55"

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 949
    :goto_f
    const/high16 v19, 0x41f00000    # 30.0f

    const/high16 v20, 0x444f0000    # 828.0f

    const v21, 0x44108000    # 578.0f

    const v22, 0x447e8000    # 1018.0f

    const/high16 v23, 0x41c00000    # 24.0f

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 950
    const/high16 v4, 0x41580000    # 13.5f

    const v5, -0x19000001

    sget-object v6, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v4, v5, v6, v7}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 951
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Laurabuyfix/ReportPoster$PosterData;->topListTag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u6700\u7231\u6b4c\u624b\u699c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/high16 v20, 0x42380000    # 46.0f

    const/high16 v21, 0x44560000    # 856.0f

    const/high16 v22, 0x43c30000    # 390.0f

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 952
    const v4, -0x47000001

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v14, v7, v4, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 953
    const v4, 0x3df5c28f    # 0.12f

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 954
    const/high16 v4, 0x440c0000    # 560.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v4

    const/high16 v5, 0x44560000    # 856.0f

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const-string v6, "TOP 3"

    invoke-virtual {v1, v6, v4, v5, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 955
    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 957
    iget-object v4, v0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_11

    .line 958
    const v0, -0x4f000001

    sget-object v2, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v14, v5, v0, v2, v4}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 959
    const/high16 v0, 0x43980000    # 304.0f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    const v2, 0x44674000    # 925.0f

    invoke-static {v14, v2}, Laurabuyfix/ReportPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v2

    const-string v4, "\u591a\u64ad\u653e\u51e0\u9996\u6b4c\uff0c\u8fd9\u91cc\u4f1a\u51fa\u73b0\u4f60\u7684\u631a\u7231\u6b4c\u624b\u699c"

    invoke-virtual {v1, v4, v0, v2, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_16

    .line 961
    :cond_11
    const/4 v4, 0x0

    :goto_10
    if-ge v4, v12, :cond_17

    .line 962
    mul-int/lit8 v5, v4, 0x27

    add-int/lit16 v5, v5, 0x380

    int-to-float v5, v5

    .line 963
    iget-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_12

    iget-object v6, v0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/ReportPoster$TopArtist;

    goto :goto_11

    :cond_12
    const/4 v6, 0x0

    .line 964
    :goto_11
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_13

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    move-object/from16 v19, v7

    goto :goto_12

    :cond_13
    const/16 v19, 0x0

    .line 966
    :goto_12
    if-nez v4, :cond_14

    move v9, v15

    goto :goto_13

    :cond_14
    move v9, v2

    :goto_13
    sget-object v7, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v14, v10, v9, v7, v8}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 967
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "0"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v9, 0x42380000    # 46.0f

    invoke-static {v9}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v10

    const/high16 v9, 0x40a00000    # 5.0f

    add-float/2addr v9, v5

    invoke-static {v9}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v13

    invoke-virtual {v1, v7, v10, v13, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 969
    if-eqz v6, :cond_15

    .line 970
    const/high16 v20, 0x42ba0000    # 93.0f

    const/high16 v22, 0x41700000    # 15.0f

    iget-object v7, v6, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    move-object/from16 v17, v1

    move-object/from16 v18, v14

    move/from16 v21, v5

    move-object/from16 v23, v7

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 971
    const/high16 v7, 0x41580000    # 13.5f

    sget-object v10, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v13, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v14, v7, v15, v10, v13}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 972
    iget-object v7, v6, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    const/high16 v20, 0x42f00000    # 120.0f

    const v22, 0x43848000    # 265.0f

    move-object/from16 v19, v7

    move/from16 v21, v9

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 973
    const v7, -0x37000001

    sget-object v10, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v13, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v14, v2, v7, v10, v13}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 974
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v6, Laurabuyfix/ReportPoster$TopArtist;->plays:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u6b21 \u00b7 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v6, v6, Laurabuyfix/ReportPoster$TopArtist;->seconds:I

    invoke-static {v6}, Laurabuyfix/ReportPoster;->compactDur(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/high16 v20, 0x440c0000    # 560.0f

    const/high16 v22, 0x43340000    # 180.0f

    invoke-static/range {v17 .. v22}, Laurabuyfix/ReportPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v10, 0x41500000    # 13.0f

    goto :goto_14

    .line 976
    :cond_15
    const v2, -0x7f000001

    sget-object v6, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v14, v10, v2, v6, v7}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 977
    const/high16 v2, 0x42f00000    # 120.0f

    invoke-static {v2}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v2

    invoke-static {v9}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v6

    const-string v7, "\u2014"

    invoke-virtual {v1, v7, v2, v6, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 980
    :goto_14
    const/4 v2, 0x2

    if-ge v4, v2, :cond_16

    .line 981
    invoke-virtual {v14}, Landroid/graphics/Paint;->reset()V

    .line 982
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 983
    const v6, 0x20ffffff

    invoke-virtual {v14, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 984
    const/high16 v6, 0x42380000    # 46.0f

    invoke-static {v6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v18

    const/high16 v7, 0x41a00000    # 20.0f

    add-float/2addr v5, v7

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v19

    const/high16 v7, 0x440c0000    # 560.0f

    invoke-static {v7}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v20

    invoke-static {v5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v21, v5, v7

    move-object/from16 v17, v1

    move-object/from16 v22, v14

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_15

    .line 980
    :cond_16
    const/4 v4, 0x1

    const/high16 v6, 0x42380000    # 46.0f

    const/high16 v7, 0x3f800000    # 1.0f

    .line 961
    :goto_15
    move v4, v8

    const v2, -0x3b000001    # -2047.9999f

    goto/16 :goto_10

    .line 990
    :cond_17
    :goto_16
    const v0, -0x17000001

    sget-object v2, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v14, v5, v0, v2, v4}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 991
    const-string v0, "MelodyMusic"

    .line 992
    invoke-static/range {v26 .. v26}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v2

    const/high16 v4, 0x44830000    # 1048.0f

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v5

    invoke-virtual {v1, v0, v2, v5, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 993
    invoke-virtual {v14, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 994
    const v2, -0x55000001

    sget-object v5, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v14, v7, v2, v5, v6}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 995
    add-float v0, v0, v26

    const/high16 v2, 0x40c00000    # 6.0f

    add-float/2addr v0, v2

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v2

    const-string v5, "\u00b7 \u542c\u6b4c\u56de\u987e"

    invoke-virtual {v1, v5, v0, v2, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 996
    const v0, -0x57000001

    sget-object v2, Laurabuyfix/ReportPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v14, v6, v0, v2, v5}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 997
    const/high16 v0, 0x44100000    # 576.0f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-static {v4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v2

    const-string v4, "\u672c\u673a\u542c\u6b4c\u8bb0\u5f55 \u00b7 \u5168\u97f3\u6e90\u805a\u5408"

    invoke-virtual {v1, v4, v0, v2, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 999
    return-object v3

    :array_0
    .array-data 4
        -0x913a0d
        -0xc26a2a
        -0xe39c57
        -0xf5dbbb
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f28f5c3    # 0.66f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x42400000    # 48.0f
        0x435eb333    # 222.7f
        0x43c6b333    # 397.4f
    .end array-data

    :array_3
    .array-data 4
        0x42800000    # 64.0f
        0x440b4000    # 557.0f
        0x44118000    # 582.0f
    .end array-data

    :array_4
    .array-data 4
        0x43980000    # 304.0f
        0x440b4000    # 557.0f
        0x44118000    # 582.0f
    .end array-data

    :array_5
    .array-data 4
        0x42800000    # 64.0f
        0x44194000    # 613.0f
        0x441fc000    # 639.0f
    .end array-data

    :array_6
    .array-data 4
        0x43980000    # 304.0f
        0x44194000    # 613.0f
        0x441fc000    # 639.0f
    .end array-data
.end method

.method private static centerBaseline(Landroid/graphics/Paint;F)F
    .locals 1

    .line 684
    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    .line 685
    invoke-static {p1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p1

    iget v0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v0, p0

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr v0, p0

    sub-float/2addr p1, v0

    return p1
.end method

.method private static centerCropSrc(Landroid/graphics/Bitmap;FF)Landroid/graphics/Rect;
    .locals 3

    .line 743
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    .line 744
    if-lez v0, :cond_1

    if-lez p0, :cond_1

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-lez v2, :cond_1

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 745
    :cond_0
    int-to-float v1, v0

    div-float v1, p1, v1

    int-to-float v2, p0

    div-float v2, p2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 746
    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 747
    div-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 748
    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p0, p2

    div-int/lit8 p0, p0, 0x2

    .line 749
    new-instance v1, Landroid/graphics/Rect;

    add-int/2addr p1, v0

    add-int/2addr p2, p0

    invoke-direct {v1, v0, p0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1

    .line 744
    :cond_1
    :goto_0
    new-instance p1, Landroid/graphics/Rect;

    const/4 p2, 0x1

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method private static clampInt(III)I
    .locals 0

    .line 1279
    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static collectData(Landroid/content/Context;Ljava/lang/Object;)Laurabuyfix/ReportPoster$PosterData;
    .locals 16

    .line 234
    move-object/from16 v1, p1

    const-string v2, "seconds"

    const-string v3, "plays"

    const-string v4, "rangeMode"

    new-instance v5, Laurabuyfix/ReportPoster$PosterData;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Laurabuyfix/ReportPoster$PosterData;-><init>(Laurabuyfix/ReportPoster$1;)V

    .line 235
    nop

    .line 237
    :try_start_0
    invoke-static {v1, v4}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 238
    instance-of v8, v0, Ljava/lang/Number;

    if-eqz v8, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 239
    :goto_0
    move v8, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    const/4 v8, 0x3

    .line 240
    :goto_1
    iput v8, v5, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    .line 242
    nop

    .line 243
    :try_start_1
    const-string v0, "lastStats"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v1, v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v1, v6

    .line 244
    :goto_2
    nop

    .line 246
    :try_start_2
    const-string v0, "aurabuyfix.ReportData"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 247
    move-object v9, v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v9, v6

    .line 249
    :goto_3
    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v1, :cond_1

    if-eqz v9, :cond_1

    .line 251
    :try_start_3
    const-string v0, "compute"

    const/4 v12, 0x2

    new-array v13, v12, [Ljava/lang/Class;

    const-class v14, Landroid/content/Context;

    aput-object v14, v13, v11

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v14, v13, v10

    invoke-virtual {v9, v0, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 252
    new-array v12, v12, [Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    aput-object v13, v12, v11

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v10

    invoke-virtual {v0, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 253
    :goto_4
    goto :goto_5

    :catchall_3
    move-exception v0

    goto :goto_4

    .line 256
    :cond_1
    :goto_5
    const/4 v12, -0x1

    const-wide/16 v13, 0x0

    if-eqz v1, :cond_a

    .line 257
    const-string v0, "totalPlays"

    invoke-static {v1, v0, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->totalPlays:I

    .line 258
    const-string v0, "totalSeconds"

    invoke-static {v1, v0, v13, v14}, Laurabuyfix/ReportPoster;->longField(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v5, Laurabuyfix/ReportPoster$PosterData;->totalSeconds:J

    .line 259
    const-string v0, "uniqueSongs"

    invoke-static {v1, v0, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->uniqueSongs:I

    .line 260
    const-string v0, "peakSlot"

    invoke-static {v1, v0, v12}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->peakSlot:I

    .line 261
    const-string v0, "topGenreLabel"

    const-string v6, ""

    invoke-static {v1, v0, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    .line 263
    invoke-static {v1, v4, v8}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 264
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    .line 267
    :try_start_4
    const-string v0, "genres"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 268
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_4

    .line 269
    check-cast v0, Ljava/util/List;

    .line 270
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 271
    instance-of v8, v7, [Ljava/lang/String;

    if-eqz v8, :cond_2

    .line 272
    check-cast v7, [Ljava/lang/String;

    check-cast v7, [Ljava/lang/String;

    .line 273
    array-length v8, v7

    if-lez v8, :cond_2

    aget-object v8, v7, v11

    if-eqz v8, :cond_2

    invoke-static {v8}, Laurabuyfix/ReportPoster;->isOther(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 274
    aget-object v7, v7, v11

    const-string v8, "\u6d41\u884c"

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_2

    iget v7, v5, Laurabuyfix/ReportPoster$PosterData;->nonPopGenreCount:I

    add-int/2addr v7, v10

    iput v7, v5, Laurabuyfix/ReportPoster$PosterData;->nonPopGenreCount:I

    .line 277
    :cond_2
    goto :goto_6

    .line 278
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->genreCount:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_7

    .line 280
    :catchall_4
    move-exception v0

    :cond_4
    :goto_7
    nop

    .line 283
    :try_start_5
    const-string v0, "words"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 284
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_5

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v5, Laurabuyfix/ReportPoster$PosterData;->wordsCount:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_8

    .line 285
    :catchall_5
    move-exception v0

    :cond_5
    :goto_8
    nop

    .line 288
    :try_start_6
    const-string v0, "topSongs"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 289
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_6

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 290
    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 291
    new-instance v4, Laurabuyfix/ReportPoster$TopSong;

    const/4 v7, 0x0

    invoke-direct {v4, v7}, Laurabuyfix/ReportPoster$TopSong;-><init>(Laurabuyfix/ReportPoster$1;)V

    .line 292
    const-string v7, "title"

    invoke-static {v0, v7, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Laurabuyfix/ReportPoster$TopSong;->title:Ljava/lang/String;

    .line 293
    const-string v7, "artist"

    invoke-static {v0, v7, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Laurabuyfix/ReportPoster$TopSong;->artist:Ljava/lang/String;

    .line 294
    const-string v7, "artwork"

    invoke-static {v0, v7, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Laurabuyfix/ReportPoster$TopSong;->artwork:Ljava/lang/String;

    .line 295
    invoke-static {v0, v3, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v7

    iput v7, v4, Laurabuyfix/ReportPoster$TopSong;->plays:I

    .line 296
    invoke-static {v0, v2, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    iput v0, v4, Laurabuyfix/ReportPoster$TopSong;->seconds:I

    .line 297
    iput-object v4, v5, Laurabuyfix/ReportPoster$PosterData;->topSong:Laurabuyfix/ReportPoster$TopSong;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_9

    .line 299
    :catchall_6
    move-exception v0

    :cond_6
    :goto_9
    nop

    .line 302
    :try_start_7
    const-string v0, "artists"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 303
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_a

    .line 304
    check-cast v0, Ljava/util/List;

    .line 305
    move v4, v11

    :goto_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_a

    const/4 v7, 0x3

    if-ge v4, v7, :cond_a

    .line 306
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    .line 307
    new-instance v7, Laurabuyfix/ReportPoster$TopArtist;

    const/4 v15, 0x0

    invoke-direct {v7, v15}, Laurabuyfix/ReportPoster$TopArtist;-><init>(Laurabuyfix/ReportPoster$1;)V

    .line 308
    const-string v12, "name"

    invoke-static {v8, v12, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    .line 309
    const-string v12, "avatarUrl"

    invoke-static {v8, v12, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    .line 310
    const-string v12, "mid"

    invoke-static {v8, v12, v6}, Laurabuyfix/ReportPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Laurabuyfix/ReportPoster$TopArtist;->mid:Ljava/lang/String;

    .line 311
    invoke-static {v8, v3, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v12

    iput v12, v7, Laurabuyfix/ReportPoster$TopArtist;->plays:I

    .line 312
    invoke-static {v8, v2, v11}, Laurabuyfix/ReportPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v8

    iput v8, v7, Laurabuyfix/ReportPoster$TopArtist;->seconds:I

    .line 313
    iget-object v8, v7, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    if-eqz v8, :cond_7

    iget-object v8, v7, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_8

    .line 314
    :cond_7
    iget-object v8, v7, Laurabuyfix/ReportPoster$TopArtist;->mid:Ljava/lang/String;

    if-eqz v8, :cond_8

    iget-object v8, v7, Laurabuyfix/ReportPoster$TopArtist;->mid:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_8

    .line 315
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://y.qq.com/music/photo_new/T001R300x300M000"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v12, v7, Laurabuyfix/ReportPoster$TopArtist;->mid:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, ".jpg"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    .line 318
    :cond_8
    if-nez v4, :cond_9

    iput-object v7, v5, Laurabuyfix/ReportPoster$PosterData;->topArtist:Laurabuyfix/ReportPoster$TopArtist;

    .line 319
    :cond_9
    iget-object v8, v5, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 305
    add-int/lit8 v4, v4, 0x1

    const/4 v12, -0x1

    goto :goto_a

    .line 322
    :catchall_7
    move-exception v0

    .line 325
    :cond_a
    if-eqz v9, :cond_b

    .line 327
    :try_start_8
    const-string v0, "rangeLabel"

    new-array v2, v10, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v11

    invoke-virtual {v9, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 328
    new-array v2, v10, [Ljava/lang/Object;

    iget v3, v5, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v11

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 329
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Laurabuyfix/ReportPoster$PosterData;->rangeLabel:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_b

    .line 330
    :catchall_8
    move-exception v0

    .line 334
    :cond_b
    :goto_b
    if-eqz v1, :cond_e

    .line 336
    :try_start_9
    const-string v0, "slotCounts"

    invoke-static {v1, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 337
    instance-of v1, v0, [J

    if-eqz v1, :cond_e

    .line 338
    check-cast v0, [J

    check-cast v0, [J

    .line 339
    nop

    .line 340
    nop

    .line 341
    const/4 v12, -0x1

    :goto_c
    array-length v1, v0

    if-ge v11, v1, :cond_d

    const/4 v1, 0x6

    if-ge v11, v1, :cond_d

    .line 342
    aget-wide v1, v0, v11

    cmp-long v3, v1, v13

    if-lez v3, :cond_c

    move-wide v13, v1

    move v12, v11

    .line 341
    :cond_c
    add-int/lit8 v11, v11, 0x1

    goto :goto_c

    .line 344
    :cond_d
    if-ltz v12, :cond_e

    iput v12, v5, Laurabuyfix/ReportPoster$PosterData;->peakSlot:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_d

    .line 346
    :catchall_9
    move-exception v0

    .line 349
    :cond_e
    :goto_d
    iget v0, v5, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    iget v1, v5, Laurabuyfix/ReportPoster$PosterData;->peakSlot:I

    move-object/from16 v2, p0

    invoke-static {v2, v9, v0, v1}, Laurabuyfix/ReportPoster;->computeActiveTime(Landroid/content/Context;Ljava/lang/Class;II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Laurabuyfix/ReportPoster$PosterData;->activeTime:Ljava/lang/String;

    .line 350
    invoke-static {v5}, Laurabuyfix/ReportPoster;->buildLabelsAndPersona(Laurabuyfix/ReportPoster$PosterData;)V

    .line 351
    return-object v5
.end method

.method private static compactDur(I)Ljava/lang/String;
    .locals 3

    .line 753
    if-gtz p0, :cond_0

    const-string p0, "0m"

    return-object p0

    .line 754
    :cond_0
    div-int/lit16 v0, p0, 0xe10

    .line 755
    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 756
    const-string v2, "m"

    if-lez v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    if-lez v1, :cond_1

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "h "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 757
    :cond_2
    if-lez v1, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 758
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "s"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static computeActiveTime(Landroid/content/Context;Ljava/lang/Class;II)Ljava/lang/String;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;II)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 361
    move-object/from16 v0, p1

    move/from16 v1, p3

    if-ltz v1, :cond_0

    sget-object v2, Laurabuyfix/ReportPoster;->SLOT_NAMES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v2, v2, v1

    goto :goto_0

    :cond_0
    const-string v2, "\u5348\u540e"

    .line 362
    :goto_0
    nop

    .line 363
    const/4 v3, 0x7

    new-array v4, v3, [J

    .line 364
    const/4 v5, -0x1

    if-eqz v0, :cond_8

    .line 366
    nop

    .line 367
    :try_start_0
    const-string v6, "cutoffFor"

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-virtual {v0, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 368
    new-array v8, v7, [Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v10

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 369
    instance-of v8, v6, Ljava/lang/Number;

    const-wide/16 v11, 0x0

    if-eqz v8, :cond_1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    goto :goto_1

    :cond_1
    move-wide v13, v11

    .line 370
    :goto_1
    const-string v6, "loadRecords"

    new-array v8, v7, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v8, v10

    invoke-virtual {v0, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 371
    new-array v6, v7, [Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    aput-object v8, v6, v10

    invoke-virtual {v0, v9, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 372
    instance-of v6, v0, Ljava/util/List;

    if-eqz v6, :cond_4

    .line 373
    check-cast v0, Ljava/util/List;

    .line 374
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 375
    const-string v8, "ts"

    invoke-static {v6, v8, v11, v12}, Laurabuyfix/ReportPoster;->longField(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v8

    .line 376
    cmp-long v6, v8, v13

    if-gez v6, :cond_2

    goto :goto_2

    .line 377
    :cond_2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 378
    invoke-virtual {v6, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 379
    invoke-virtual {v6, v3}, Ljava/util/Calendar;->get(I)I

    move-result v6

    sub-int/2addr v6, v7

    .line 380
    if-ltz v6, :cond_3

    if-ge v6, v3, :cond_3

    aget-wide v8, v4, v6

    const-wide/16 v15, 0x1

    add-long/2addr v8, v15

    aput-wide v8, v4, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 381
    :cond_3
    goto :goto_2

    .line 383
    :cond_4
    nop

    .line 384
    move v6, v5

    move v0, v10

    :goto_3
    if-ge v10, v3, :cond_6

    .line 385
    :try_start_1
    aget-wide v7, v4, v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v11, v0

    cmp-long v9, v7, v11

    if-lez v9, :cond_5

    long-to-int v0, v7

    move v6, v10

    .line 384
    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 388
    :catchall_0
    move-exception v0

    move v5, v6

    goto :goto_4

    .line 387
    :cond_6
    if-gez v6, :cond_7

    goto :goto_4

    :cond_7
    move v5, v6

    goto :goto_4

    .line 388
    :catchall_1
    move-exception v0

    .line 390
    :cond_8
    :goto_4
    if-ltz v5, :cond_9

    if-ltz v1, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Laurabuyfix/ReportPoster;->WEEK_CN:[Ljava/lang/String;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 391
    :cond_9
    return-object v2
.end method

.method private static coverUrlOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 612
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 613
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 614
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 615
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_2

    const-string v1, "[A-Za-z0-9]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://y.qq.com/music/photo_new/T002R300x300M000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 618
    :cond_2
    return-object v0

    .line 614
    :cond_3
    :goto_0
    return-object p0
.end method

.method private static ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;
    .locals 1

    .line 172
    :try_start_0
    const-string v0, "act"

    invoke-static {p0, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 173
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 174
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 175
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ctrlContext(Ljava/lang/Object;)Landroid/content/Context;
    .locals 2

    .line 163
    :try_start_0
    const-string v0, "ctx"

    invoke-static {p0, v0}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 164
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 165
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 166
    invoke-static {p0}, Laurabuyfix/ReportPoster;->ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    .line 167
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V
    .locals 8

    .line 689
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 690
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 691
    invoke-static {p4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v1

    invoke-static {p4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p4

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p3, v1, p4, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 692
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 693
    const/4 p4, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 694
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p5

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p2, p5, v0}, Laurabuyfix/ReportPoster;->centerCropSrc(Landroid/graphics/Bitmap;FF)Landroid/graphics/Rect;

    move-result-object p5

    .line 695
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 696
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 697
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 698
    invoke-virtual {p0, p2, p5, p3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 699
    goto :goto_0

    .line 700
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 701
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 702
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v1, p3, Landroid/graphics/RectF;->left:F

    iget v2, p3, Landroid/graphics/RectF;->top:F

    iget v3, p3, Landroid/graphics/RectF;->right:F

    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    const v5, -0x907028

    const v6, -0xcaa362

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 704
    invoke-virtual {p0, p3, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 705
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 706
    if-eqz p5, :cond_1

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_1

    .line 707
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr p2, v1

    const v1, -0x33000001    # -1.3421772E8f

    sget-object v2, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {p1, p2, v1, v2, v3}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 708
    const/4 p2, 0x0

    invoke-virtual {p5, p2, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 709
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    div-float/2addr p3, v0

    invoke-static {p1, p3}, Laurabuyfix/ReportPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result p3

    invoke-virtual {p0, p2, p4, p3, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 712
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 713
    return-void
.end method

.method private static drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V
    .locals 9

    .line 716
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p3, p5

    invoke-static {v1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v1

    sub-float v2, p4, p5

    invoke-static {v2}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v2

    add-float/2addr p3, p5

    invoke-static {p3}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p3

    add-float v3, p4, p5

    invoke-static {v3}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v3

    invoke-direct {v0, v1, v2, p3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 717
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 718
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    .line 719
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p3, v1, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 720
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 721
    const/4 p3, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 722
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result p4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p5

    invoke-static {p2, p4, p5}, Laurabuyfix/ReportPoster;->centerCropSrc(Landroid/graphics/Bitmap;FF)Landroid/graphics/Rect;

    move-result-object p4

    .line 723
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 724
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 725
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 726
    invoke-virtual {p0, p2, p4, v0, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 727
    goto :goto_0

    .line 728
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 729
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 730
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    const v6, -0x160a01

    const v7, -0x854710

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 732
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 733
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 734
    if-eqz p6, :cond_1

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_1

    .line 735
    const p2, 0x3f59999a    # 0.85f

    mul-float/2addr p5, p2

    const p2, -0xe4a162

    sget-object v1, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {p1, p5, p2, v1, v2}, Laurabuyfix/ReportPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 736
    const/4 p2, 0x0

    invoke-virtual {p6, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    invoke-static {p1, p4}, Laurabuyfix/ReportPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result p4

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 739
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 740
    return-void
.end method

.method private static drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V
    .locals 2

    .line 677
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextAlign()Landroid/graphics/Paint$Align;

    move-result-object v0

    .line 678
    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 679
    invoke-static/range {p0 .. p5}, Laurabuyfix/ReportPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 680
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 681
    return-void
.end method

.method private static drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V
    .locals 7

    .line 661
    if-nez p2, :cond_0

    const-string p2, ""

    .line 662
    :cond_0
    invoke-static {p5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p5

    .line 663
    nop

    .line 664
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p5

    if-lez v0, :cond_3

    const/4 v0, 0x0

    cmpl-float v0, p5, v0

    if-lez v0, :cond_3

    .line 665
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 666
    :goto_0
    const-string v3, "\u2026"

    if-ge v2, v0, :cond_2

    .line 667
    add-int v4, v2, v0

    add-int/lit8 v4, v4, 0x1

    div-int/lit8 v4, v4, 0x2

    .line 668
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpg-float v3, v3, p5

    if-gtz v3, :cond_1

    move v2, v4

    goto :goto_1

    .line 669
    :cond_1
    add-int/lit8 v4, v4, -0x1

    move v0, v4

    .line 670
    :goto_1
    goto :goto_0

    .line 671
    :cond_2
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 673
    :cond_3
    invoke-static {p3}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p3

    invoke-static {p4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p4

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 674
    return-void
.end method

.method private static drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V
    .locals 9

    .line 645
    new-instance v0, Landroid/graphics/RectF;

    invoke-static {p2}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p2

    invoke-static {p3}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p3

    invoke-static {p4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p4

    invoke-static {p5}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p5

    invoke-direct {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 646
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 647
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 648
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 649
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v6, 0x38ffffff

    const v7, 0x1effffff

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 651
    invoke-static {p6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p2

    invoke-static {p6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p3

    invoke-virtual {p0, v0, p2, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 652
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 653
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 654
    const p2, 0x3f4ccccd    # 0.8f

    invoke-static {p2}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 655
    const p2, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 656
    invoke-static {p6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p2

    invoke-static {p6}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p3

    invoke-virtual {p0, v0, p2, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 657
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 658
    return-void
.end method

.method private static drawVinyl(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFLandroid/graphics/Bitmap;)V
    .locals 20

    .line 1003
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-static/range {p2 .. p2}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v9

    invoke-static/range {p3 .. p3}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v10

    invoke-static/range {p4 .. p4}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v11

    .line 1005
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Paint;->reset()V

    .line 1006
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1007
    const v0, 0x55051022

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1008
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    add-float/2addr v0, v10

    const v1, 0x3f83d70a    # 1.03f

    mul-float/2addr v1, v11

    invoke-virtual {v7, v9, v0, v1, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1011
    new-instance v0, Landroid/graphics/LinearGradient;

    sub-float v13, v9, v11

    sub-float v14, v10, v11

    add-float v15, v9, v11

    add-float v16, v10, v11

    const/4 v1, 0x4

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v1

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1014
    invoke-virtual {v7, v9, v10, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1015
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1018
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1019
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xb

    if-ge v0, v1, :cond_1

    .line 1020
    const v1, 0x3edc28f6    # 0.43f

    int-to-float v2, v0

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    mul-float/2addr v2, v11

    .line 1021
    const v1, 0x3f0ccccd    # 0.55f

    invoke-static {v1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1022
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_0

    const v1, 0x2effffff

    goto :goto_1

    :cond_0
    const v1, 0x1affffff

    :goto_1
    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1023
    invoke-virtual {v7, v9, v10, v2, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1019
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1025
    :cond_1
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1028
    const v0, 0x3ec7ae14    # 0.39f

    mul-float v5, p4, v0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v0 .. v6}, Laurabuyfix/ReportPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 1031
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1032
    const v0, 0x3fb33333    # 1.4f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1033
    const v0, -0xefebe3

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1034
    const v0, 0x3eca3d71    # 0.395f

    mul-float v0, v0, p4

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-virtual {v7, v9, v10, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1035
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1037
    const v0, -0x200e01

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1038
    const v0, 0x4059999a    # 3.4f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-virtual {v7, v9, v10, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1041
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1042
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Laurabuyfix/ReportPoster;->R(F)F

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1043
    const v0, 0x4affffff    # 8388607.5f

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1044
    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr v11, v0

    invoke-virtual {v7, v9, v10, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1045
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1046
    return-void

    :array_0
    .array-data 4
        -0xdcd5c8
        -0xefebe3
        -0xe4ddd0
        -0xf3efe8
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static durationZh(J)Ljava/lang/String;
    .locals 9

    .line 762
    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    const-wide/16 v3, 0x0

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u79d2"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 763
    :cond_0
    const-wide/16 v5, 0xe10

    div-long v7, p0, v5

    rem-long/2addr p0, v5

    div-long/2addr p0, v0

    .line 764
    cmp-long v0, v7, v3

    const-string v1, " \u5206"

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 765
    :cond_1
    cmp-long v0, p0, v3

    if-nez v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u5c0f\u65f6"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5c0f\u65f6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static export(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    .line 92
    sget-object v0, Laurabuyfix/ReportPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_0

    .line 93
    invoke-static {p0}, Laurabuyfix/ReportPoster;->ctrlContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u6b63\u5728\u751f\u6210\u6d77\u62a5\uff0c\u8bf7\u7a0d\u5019\u2026"

    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 94
    return-void

    .line 96
    :cond_0
    invoke-static {p0}, Laurabuyfix/ReportPoster;->ctrlContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v2

    .line 97
    invoke-static {p0}, Laurabuyfix/ReportPoster;->ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v3

    .line 98
    if-nez v2, :cond_1

    .line 99
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 100
    return-void

    .line 102
    :cond_1
    const-string v0, "\u6b63\u5728\u751f\u6210\u2026"

    invoke-static {p1, v1, v0}, Laurabuyfix/ReportPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V

    .line 103
    const-string v0, "\u6b63\u5728\u751f\u6210\u4f60\u7684\u542c\u6b4c\u6d77\u62a5\u2026"

    invoke-static {v2, v0}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 105
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/ReportPoster$1;

    invoke-direct {v1, v2, p0, p1, v3}, Laurabuyfix/ReportPoster$1;-><init>(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;Landroid/app/Activity;)V

    const-string p0, "AuraReportPoster"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 146
    return-void
.end method

.method private static f(F)F
    .locals 1

    .line 89
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    return p0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 1246
    nop

    .line 1247
    :goto_0
    if-eqz p0, :cond_0

    .line 1248
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 1249
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 1251
    :cond_0
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1240
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/ReportPoster;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1241
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1242
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static intField(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 0

    .line 1256
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1257
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1258
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 1259
    return p2
.end method

.method private static isOther(Ljava/lang/String;)Z
    .locals 2

    .line 355
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 356
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 357
    const-string v1, "other"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "others"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u5176\u4ed6"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static declared-synchronized loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 9

    const-class v0, Laurabuyfix/ReportPoster;

    monitor-enter v0

    .line 559
    const/4 v1, 0x0

    if-eqz p0, :cond_9

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 560
    :cond_0
    sget-object v2, Laurabuyfix/ReportPoster;->IMG_CACHE:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 561
    invoke-virtual {v2, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 562
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-nez v4, :cond_1

    monitor-exit v0

    return-object v3

    .line 566
    :cond_1
    const/4 v3, 0x1

    :try_start_1
    const-string v4, "aurabuyfix.ReportUi"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 567
    const-string v5, "COVER_CACHE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 568
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 569
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 570
    instance-of v5, v4, Landroid/util/LruCache;

    if-eqz v5, :cond_2

    .line 571
    check-cast v4, Landroid/util/LruCache;

    invoke-virtual {v4, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 572
    instance-of v5, v4, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_2

    move-object v5, v4

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_2

    .line 573
    move-object v5, v4

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v2, p0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    check-cast v4, Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v4

    .line 577
    :catchall_0
    move-exception v2

    :cond_2
    nop

    .line 579
    nop

    .line 580
    nop

    .line 582
    :try_start_2
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 583
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 584
    const/16 v4, 0xdac

    :try_start_3
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 585
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 586
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 587
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    const-string v4, "Referer"

    const-string v5, "https://y.qq.com/"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 590
    :try_start_4
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 591
    if-eqz v5, :cond_4

    .line 592
    sget-object v6, Laurabuyfix/ReportPoster;->IMG_CACHE:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v7

    const/16 v8, 0x28

    if-le v7, v8, :cond_3

    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    .line 593
    :cond_3
    invoke-virtual {v6, p0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 595
    :try_start_5
    const-string v6, "aurabuyfix.ReportUi"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 596
    const-string v7, "COVER_CACHE"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 597
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 598
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 599
    instance-of v3, v1, Landroid/util/LruCache;

    if-eqz v3, :cond_4

    check-cast v1, Landroid/util/LruCache;

    invoke-virtual {v1, p0, v5}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    .line 600
    :catchall_1
    move-exception p0

    .line 602
    :cond_4
    :goto_0
    nop

    .line 606
    if-eqz v4, :cond_5

    :try_start_6
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 607
    :cond_5
    :goto_1
    if-eqz v2, :cond_6

    :try_start_7
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 602
    :cond_6
    monitor-exit v0

    return-object v5

    .line 603
    :catchall_3
    move-exception p0

    goto :goto_2

    :catchall_4
    move-exception p0

    move-object v4, v1

    goto :goto_2

    :catchall_5
    move-exception p0

    move-object v2, v1

    move-object v4, v2

    .line 604
    :goto_2
    nop

    .line 606
    if-eqz v4, :cond_7

    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_3

    :catchall_6
    move-exception p0

    .line 607
    :cond_7
    :goto_3
    if-eqz v2, :cond_8

    :try_start_9
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 604
    :cond_8
    monitor-exit v0

    return-object v1

    .line 558
    :catchall_7
    move-exception p0

    monitor-exit v0

    throw p0

    .line 559
    :cond_9
    :goto_4
    monitor-exit v0

    return-object v1
.end method

.method private static loadUserProfile(Landroid/content/Context;)[Ljava/lang/String;
    .locals 20

    .line 475
    const-string v0, "nick"

    .line 476
    nop

    .line 477
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    const-string v3, "shared_prefs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v5, 0x1

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 480
    if-eqz v1, :cond_13

    .line 481
    new-instance v6, Laurabuyfix/ReportPoster$4;

    invoke-direct {v6}, Laurabuyfix/ReportPoster$4;-><init>()V

    invoke-static {v1, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 486
    const-string v6, "<string name=\"([^\"]+)\">([^<]*)</string>"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    .line 487
    nop

    .line 488
    array-length v7, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object v8, v3

    move-object v9, v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v10, v7, :cond_14

    :try_start_1
    aget-object v13, v1, v10

    .line 489
    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_12

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v15, ".xml"

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_12

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v14

    const-wide/32 v16, 0x927c0

    cmp-long v14, v14, v16

    if-lez v14, :cond_0

    move-object/from16 v18, v1

    move-object/from16 v19, v6

    goto/16 :goto_7

    .line 490
    :cond_0
    add-int/lit8 v11, v11, 0x1

    const/16 v14, 0x37

    if-le v11, v14, :cond_1

    goto/16 :goto_8

    .line 491
    :cond_1
    invoke-static {v13}, Laurabuyfix/ReportPoster;->readSmallFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    .line 492
    if-eqz v13, :cond_11

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_2

    move-object/from16 v18, v1

    move-object/from16 v19, v6

    goto/16 :goto_7

    .line 493
    :cond_2
    invoke-virtual {v6, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 494
    :goto_1
    :try_start_2
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_10

    .line 495
    invoke-virtual {v13, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 496
    if-nez v14, :cond_3

    goto :goto_1

    .line 497
    :cond_3
    invoke-virtual {v13, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Laurabuyfix/ReportPoster;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 498
    if-nez v15, :cond_4

    goto :goto_1

    .line 499
    :cond_4
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 500
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v14, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 501
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v2, "{"

    const-string v5, "nickname"

    move-object/from16 v18, v1

    const-string v1, "http"

    if-nez v16, :cond_6

    :try_start_3
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v16, :cond_6

    move-object/from16 v16, v3

    :try_start_4
    const-string v3, "nick_name"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v19, v6

    goto :goto_5

    :cond_6
    move-object/from16 v16, v3

    .line 502
    :goto_2
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    move-object/from16 v19, v6

    const/4 v6, 0x1

    if-lt v3, v6, :cond_9

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v6, 0x1e

    if-gt v3, v6, :cond_9

    const/16 v3, 0x20

    invoke-virtual {v15, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-eqz v3, :cond_9

    .line 503
    invoke-virtual {v15, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v15, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 504
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/16 v2, 0x6e

    goto :goto_3

    :cond_7
    const/16 v2, 0x64

    .line 505
    :goto_3
    if-le v2, v12, :cond_8

    move v12, v2

    move-object v3, v15

    goto :goto_4

    :cond_8
    move-object/from16 v3, v16

    .line 506
    :goto_4
    goto :goto_6

    :cond_9
    :goto_5
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0xe

    if-gt v3, v5, :cond_a

    .line 507
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x1

    if-lt v3, v5, :cond_a

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x1e

    if-gt v3, v5, :cond_a

    const-string v3, "friend"

    .line 508
    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_a

    const-string v3, "group"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_a

    .line 509
    invoke-virtual {v15, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    invoke-virtual {v15, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v2, :cond_a

    .line 510
    const/16 v2, 0x5a

    if-le v2, v12, :cond_a

    move v12, v2

    move-object v3, v15

    goto :goto_6

    .line 512
    :cond_a
    move-object/from16 v3, v16

    :goto_6
    :try_start_5
    const-string v2, "headpic"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "avatarurl"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "headimgurl"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "avatar"

    .line 513
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "headimg"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    :cond_b
    nop

    .line 514
    invoke-virtual {v15, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_d

    .line 515
    if-eqz v8, :cond_c

    const-string v1, "qlogo"

    invoke-virtual {v8, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_d

    :cond_c
    move-object v8, v15

    .line 517
    :cond_d
    const-string v1, "uin"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "qq_uin"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "accountuin"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    :cond_e
    const-string v1, "\\d{5,12}"

    .line 518
    invoke-virtual {v15, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v1, :cond_f

    .line 519
    move-object v9, v15

    .line 521
    :cond_f
    move-object/from16 v1, v18

    move-object/from16 v6, v19

    const/4 v2, 0x2

    const/4 v5, 0x1

    goto/16 :goto_1

    .line 524
    :catchall_0
    move-exception v0

    move-object/from16 v3, v16

    goto :goto_8

    .line 494
    :cond_10
    move-object/from16 v18, v1

    move-object/from16 v16, v3

    move-object/from16 v19, v6

    goto :goto_7

    .line 524
    :catchall_1
    move-exception v0

    move-object/from16 v16, v3

    goto :goto_8

    .line 492
    :cond_11
    move-object/from16 v18, v1

    move-object/from16 v19, v6

    goto :goto_7

    .line 489
    :cond_12
    move-object/from16 v18, v1

    move-object/from16 v19, v6

    .line 488
    :goto_7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, v18

    move-object/from16 v6, v19

    const/4 v2, 0x2

    const/4 v5, 0x1

    goto/16 :goto_0

    .line 524
    :catchall_2
    move-exception v0

    goto :goto_8

    .line 480
    :cond_13
    move-object v8, v3

    move-object v9, v8

    goto :goto_8

    .line 524
    :catchall_3
    move-exception v0

    move-object v8, v3

    move-object v9, v8

    :cond_14
    :goto_8
    nop

    .line 525
    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_17

    .line 526
    :cond_15
    if-eqz v9, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "QQ\u542c\u53cb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v9, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_16
    const-string v0, "\u5c0f\u5b87\u5b99\u542c\u53cb"

    :goto_9
    move-object v3, v0

    .line 528
    :cond_17
    if-nez v8, :cond_18

    if-eqz v9, :cond_18

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://q.qlogo.cn/g?b=qq&nk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&s=640"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 531
    :cond_18
    const/4 v1, 0x2

    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v3, v0, v1

    const/4 v1, 0x1

    aput-object v8, v0, v1

    return-object v0
.end method

.method private static longField(Ljava/lang/Object;Ljava/lang/String;J)J
    .locals 0

    .line 1264
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1265
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    .line 1266
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 1267
    return-wide p2
.end method

.method private static makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;
    .locals 3

    .line 1222
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1223
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1224
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1225
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1226
    sget-object p1, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1227
    if-eqz p2, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0x1b0f0501

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1228
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x2

    new-array v2, v2, [I

    if-eqz p2, :cond_1

    fill-array-data v2, :array_0

    goto :goto_1

    :cond_1
    fill-array-data v2, :array_1

    :goto_1
    invoke-direct {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1231
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x16

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1232
    if-nez p2, :cond_2

    const/4 p2, 0x1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const p2, 0x3dffffff    # 0.12499999f

    invoke-virtual {p1, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1233
    :cond_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1234
    return-object v0

    nop

    :array_0
    .array-data 4
        -0xb05701
        -0x93830e
    .end array-data

    :array_1
    .array-data 4
        0x26ffffff
        0x1effffff
    .end array-data
.end method

.method private static newPaint()Landroid/graphics/Paint;
    .locals 2

    .line 630
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    return-object v0
.end method

.method private static readSmallFile(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 535
    nop

    .line 537
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 538
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 539
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 541
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 542
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 546
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 542
    :goto_1
    return-object v2

    .line 543
    :catchall_1
    move-exception p0

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 544
    :goto_2
    nop

    .line 546
    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    .line 544
    :cond_1
    :goto_3
    return-object v0
.end method

.method private static saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .locals 10

    .line 1051
    const-string v0, "is_pending"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AliveSmusic_Poster_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "yyyyMMdd_HHmmss"

    invoke-direct {v2, v4, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1052
    nop

    .line 1053
    nop

    .line 1055
    const/16 v2, 0x64

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_0
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 1056
    const-string v7, "_display_name"

    invoke-virtual {v6, v7, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1057
    const-string v7, "mime_type"

    const-string v8, "image/png"

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1058
    const-string v7, "relative_path"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/AliveSmusic"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1060
    const-string v7, "external_primary"

    invoke-static {v7}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 1061
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v8, v7, v6}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v6

    .line 1062
    if-eqz v6, :cond_1

    .line 1063
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "w"

    invoke-virtual {v7, v6, v8}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1064
    if-eqz v7, :cond_0

    .line 1066
    :try_start_1
    sget-object v8, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v8, v2, v7}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1067
    invoke-virtual {v7}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1069
    :try_start_2
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 1070
    goto :goto_0

    .line 1069
    :catchall_0
    move-exception v0

    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 1070
    throw v0

    .line 1072
    :cond_0
    :goto_0
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 1073
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1074
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v6, v7, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1079
    :cond_1
    goto :goto_2

    .line 1076
    :catchall_1
    move-exception v0

    .line 1077
    nop

    .line 1078
    :try_start_3
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 1081
    :goto_1
    move-object v6, v5

    :goto_2
    if-nez v6, :cond_4

    .line 1083
    :try_start_4
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1084
    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 1085
    :cond_2
    new-instance p0, Ljava/io/File;

    const-string v7, "AliveSmusic"

    invoke-direct {p0, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1086
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1087
    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1088
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1090
    :try_start_5
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v1, v2, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1091
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1093
    :try_start_6
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 1094
    nop

    .line 1097
    move-object v5, v0

    goto :goto_3

    .line 1093
    :catchall_3
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 1094
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1095
    :catchall_4
    move-exception p0

    .line 1099
    :cond_4
    :goto_3
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    aput-object v6, p0, v4

    aput-object v5, p0, v3

    return-object p0
.end method

.method private static setBtnState(Landroid/view/View;ZLjava/lang/String;)V
    .locals 2

    .line 149
    if-nez p0, :cond_0

    return-void

    .line 150
    :cond_0
    sget-object v0, Laurabuyfix/ReportPoster;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/ReportPoster$2;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/ReportPoster$2;-><init>(Landroid/view/View;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 159
    return-void
.end method

.method private static setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .locals 1

    .line 634
    invoke-virtual {p0}, Landroid/graphics/Paint;->reset()V

    .line 635
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 636
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 637
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 638
    invoke-static {p1}, Laurabuyfix/ReportPoster;->R(F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 639
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 640
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 641
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 642
    return-void
.end method

.method private static sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1103
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 1104
    :cond_0
    if-nez p1, :cond_1

    .line 1105
    const-string p1, "\u56fe\u7247\u5df2\u4fdd\u5b58\u5728\u5e94\u7528\u76ee\u5f55\uff0c\u8bf7\u4ece\u76f8\u518c\u5206\u4eab"

    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1106
    return-void

    .line 1109
    :cond_1
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1110
    const-string v0, "image/png"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1111
    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1112
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1113
    const-string p1, "\u5206\u4eab\u542c\u6b4c\u6d77\u62a5"

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 1114
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1117
    goto :goto_0

    .line 1115
    :catchall_0
    move-exception p1

    .line 1116
    const-string p1, "\u5206\u4eab\u5931\u8d25\uff0c\u56fe\u7247\u5df2\u4fdd\u5b58\u5230\u76f8\u518c"

    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1118
    :goto_0
    return-void

    .line 1103
    :cond_2
    :goto_1
    return-void
.end method

.method private static showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .locals 12

    .line 1121
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 1123
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/ReportPoster;->sDialog:Landroid/app/Dialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_1

    .line 1124
    :try_start_1
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1126
    :cond_1
    :goto_0
    :try_start_2
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1127
    sput-object v0, Laurabuyfix/ReportPoster;->sDialog:Landroid/app/Dialog;

    .line 1129
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1130
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1131
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1132
    mul-int/lit8 v4, v3, 0x12

    .line 1133
    int-to-float v1, v1

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v5

    float-to-int v1, v1

    .line 1134
    mul-int/lit8 v5, v4, 0x2

    sub-int v5, v1, v5

    .line 1135
    int-to-long v5, v5

    sget v7, Laurabuyfix/ReportPoster;->PH:I

    int-to-long v7, v7

    mul-long/2addr v5, v7

    sget v7, Laurabuyfix/ReportPoster;->PW:I

    int-to-long v7, v7

    div-long/2addr v5, v7

    int-to-float v2, v2

    const v7, 0x3f23d70a    # 0.64f

    mul-float/2addr v2, v7

    float-to-long v7, v2

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v2, v5

    .line 1137
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1138
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1139
    add-int/lit8 v7, v4, -0x4

    invoke-virtual {v5, v4, v4, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1140
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1141
    const v7, -0xeddcc3

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1142
    mul-int/lit8 v7, v3, 0x1a

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1143
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1145
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1146
    const-string v7, "\u542c\u6b4c\u62a5\u544a\u6d77\u62a5"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1147
    const/4 v7, -0x1

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1148
    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1149
    sget-object v8, Laurabuyfix/ReportPoster;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1150
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1152
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1153
    if-eqz p2, :cond_2

    const-string p2, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff08Pictures/AliveSmusic\uff09"

    goto :goto_1

    :cond_2
    if-eqz p3, :cond_3

    const-string p2, "\u5df2\u4fdd\u5b58\u5230\u5e94\u7528\u76ee\u5f55"

    goto :goto_1

    :cond_3
    const-string p2, "\u9884\u89c8"

    :goto_1
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1154
    const p2, -0x56361701

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1155
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1156
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1157
    mul-int/lit8 v8, v3, 0x6

    mul-int/lit8 v10, v3, 0xc

    const/4 v11, 0x0

    invoke-virtual {p2, v11, v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1158
    invoke-virtual {v5, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1160
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1161
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1162
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1163
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1164
    const v8, -0xf5e5cd

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1165
    mul-int/lit8 v8, v3, 0x10

    int-to-float v8, v8

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1166
    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1167
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1169
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1170
    invoke-virtual {p2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1171
    const/16 v2, 0x11

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1172
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1173
    mul-int/lit8 v4, v3, 0xe

    invoke-virtual {v2, v11, v4, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1174
    invoke-virtual {v5, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1176
    const-string v2, "\u4fdd\u5b58\u76f8\u518c"

    invoke-static {p0, v2, v11}, Laurabuyfix/ReportPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    .line 1177
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v7, v3, 0x2c

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1178
    mul-int/lit8 v10, v3, 0x8

    invoke-virtual {v4, v11, v11, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1179
    invoke-virtual {p2, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    new-instance v4, Laurabuyfix/ReportPoster$5;

    invoke-direct {v4, p0, p3}, Laurabuyfix/ReportPoster$5;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1187
    const-string p3, "\u5206\u4eab\u6d77\u62a5"

    invoke-static {p0, p3, v6}, Laurabuyfix/ReportPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object p3

    .line 1188
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1189
    mul-int/lit8 v3, v3, 0x4

    invoke-virtual {v2, v3, v11, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1190
    invoke-virtual {p2, p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1191
    new-instance v2, Laurabuyfix/ReportPoster$6;

    invoke-direct {v2, p0, p1}, Laurabuyfix/ReportPoster$6;-><init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V

    invoke-virtual {p3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1195
    const-string p1, "\u5173\u95ed"

    invoke-static {p0, p1, v11}, Laurabuyfix/ReportPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object p1

    .line 1196
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v11, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1197
    invoke-virtual {p3, v10, v11, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1198
    invoke-virtual {p2, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1199
    new-instance p2, Laurabuyfix/ReportPoster$7;

    invoke-direct {p2, v0}, Laurabuyfix/ReportPoster$7;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1203
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1204
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1205
    if-eqz p1, :cond_4

    .line 1206
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v11}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1207
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 1208
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 1209
    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1210
    iput v9, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1211
    const p3, 0x3f266666    # 0.65f

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1212
    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1214
    :cond_4
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1218
    goto :goto_3

    .line 1215
    :catchall_1
    move-exception p1

    .line 1216
    :try_start_3
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    .line 1217
    :goto_2
    const-string p1, "\u6d77\u62a5\u5df2\u751f\u6210\u5e76\u4fdd\u5b58\u5230\u76f8\u518c"

    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1219
    :goto_3
    return-void

    .line 1121
    :cond_5
    :goto_4
    return-void
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1272
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1273
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1274
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 1275
    return-object p2
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 179
    if-nez p0, :cond_0

    return-void

    .line 180
    :cond_0
    sget-object v0, Laurabuyfix/ReportPoster;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/ReportPoster$3;

    invoke-direct {v1, p0, p1}, Laurabuyfix/ReportPoster$3;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 185
    return-void
.end method

.method private static unescapeXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 551
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 552
    :cond_0
    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 553
    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 552
    return-object p0
.end method
