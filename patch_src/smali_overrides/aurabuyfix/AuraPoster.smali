.class public final Laurabuyfix/AuraPoster;
.super Ljava/lang/Object;
.source "AuraPoster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraPoster$PosterData;,
        Laurabuyfix/AuraPoster$TopSong;,
        Laurabuyfix/AuraPoster$TopArtist;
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

.field private static final MOD_KEY_PREFIX:Ljava/lang/String; = "poster_mod_"

.field private static final MOD_NAMES:[Ljava/lang/String;

.field private static final PH:I

.field private static final PW:I

.field private static final S:F = 2.0f

.field private static final SLOT_NAMES:[Ljava/lang/String;

.field private static TF_BLACK:Landroid/graphics/Typeface;

.field private static TF_BOLD:Landroid/graphics/Typeface;

.field private static TF_REG:Landroid/graphics/Typeface;

.field private static final TPL_NAMES:[Ljava/lang/String;

.field private static final WEEK_CN:[Ljava/lang/String;

.field private static sDialog:Landroid/app/Dialog;

.field private static sLastCtrl:Ljava/lang/Object;

.field private static sLastSavedFile:Ljava/io/File;

.field private static sLastSavedUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/AuraPoster;->MAIN:Landroid/os/Handler;

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/AuraPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/high16 v0, 0x44980000    # 1216.0f

    .line 75
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Laurabuyfix/AuraPoster;->PW:I

    const/high16 v0, 0x45070000    # 2160.0f

    .line 76
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Laurabuyfix/AuraPoster;->PH:I

    .line 78
    const-string v6, "\u508d\u665a"

    const-string v7, "\u591c\u665a"

    const-string v2, "\u51cc\u6668"

    const-string v3, "\u6e05\u6668"

    const-string v4, "\u4e0a\u5348"

    const-string v5, "\u5348\u540e"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPoster;->SLOT_NAMES:[Ljava/lang/String;

    .line 79
    const-string v7, "\u5468\u4e94"

    const-string v8, "\u5468\u516d"

    const-string v2, "\u5468\u65e5"

    const-string v3, "\u5468\u4e00"

    const-string v4, "\u5468\u4e8c"

    const-string v5, "\u5468\u4e09"

    const-string v6, "\u5468\u56db"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPoster;->WEEK_CN:[Ljava/lang/String;

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/AuraPoster;->IMG_CACHE:Ljava/util/HashMap;

    .line 91
    const-string v0, "\u6d45\u8272\u6781\u7b80"

    const-string v2, "\u6df1\u8272\u73bb\u7483"

    const-string v3, "\u7ecf\u5178\u6d77\u6e7e\u84dd"

    const-string v4, "\u4e0a\u6e38\u5468\u671f\u914d\u8272"

    const-string v5, "\u6697\u591c\u6781\u5149\u73bb\u7483"

    filled-new-array {v3, v4, v5, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPoster;->TPL_NAMES:[Ljava/lang/String;

    .line 92
    const-string v8, "\u6b4c\u624b\u4e0e\u4e13\u8f91\u6570"

    const-string v9, "\u65e5\u5747\u65f6\u957f"

    const-string v2, "\u4eba\u8bbe\u5361"

    const-string v3, "\u56db\u683c\u6570\u636e"

    const-string v4, "\u6700\u5e38\u542c\u6b4c\u66f2"

    const-string v5, "\u6700\u7231\u6b4c\u624b"

    const-string v6, "TOP3\u6b4c\u624b\u699c"

    const-string v7, "\u65b0\u53d1\u73b0"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPoster;->MOD_NAMES:[Ljava/lang/String;

    .line 727
    const-string v0, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    .line 728
    const-string v3, "sans-serif-black"

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraPoster;->TF_BLACK:Landroid/graphics/Typeface;

    .line 729
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static R(F)F
    .registers 2

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    return p0
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .registers 2

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->buildPoster(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .registers 2

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Landroid/app/Activity;)V
    .registers 1

    .line 69
    invoke-static {p0}, Laurabuyfix/AuraPoster;->cycleTemplateAndRegenerate(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraPoster;->sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1500(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .registers 3

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraPoster;->regeneratePosterWithModules(Landroid/app/Activity;ILandroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$1600(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 3

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraPoster;->shareToPkg(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()Landroid/net/Uri;
    .registers 1

    .line 69
    sget-object v0, Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$202(Landroid/net/Uri;)Landroid/net/Uri;
    .registers 1

    .line 69
    sput-object p0, Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$302(Ljava/io/File;)Ljava/io/File;
    .registers 1

    .line 69
    sput-object p0, Laurabuyfix/AuraPoster;->sLastSavedFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$400()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 69
    sget-object v0, Laurabuyfix/AuraPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$500(Landroid/view/View;ZLjava/lang/String;)V
    .registers 3

    .line 69
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 2

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->fallbackHostPoster(Ljava/lang/Object;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 69
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .registers 4

    .line 69
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/AuraPoster;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$900()Landroid/os/Handler;
    .registers 1

    .line 69
    sget-object v0, Laurabuyfix/AuraPoster;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static allModulesDefault([Z)Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/16 v2, 0x8

    if-ge v1, v2, :cond_e

    .line 114
    aget-boolean v2, p0, v1

    if-nez v2, :cond_b

    return v0

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method private static buildLabelsAndPersona(Laurabuyfix/AuraPoster$PosterData;)V
    .registers 26

    move-object/from16 v0, p0

    .line 499
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x1

    .line 500
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x2

    .line 501
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    add-int/2addr v5, v2

    const/4 v6, 0x5

    .line 502
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 503
    sget-object v6, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%d.%02d"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 505
    iget v7, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    if-ne v7, v2, :cond_80

    .line 506
    const-string v6, "\u4eca\u65e5"

    iput-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    .line 507
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    .line 508
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 DAILY REPORT"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 509
    sget-object v6, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v3, v7, v8}, [Ljava/lang/Object;

    move-result-object v3

    const-string v7, "%d.%02d.%02d \u4eca\u65e5\u542c\u6b4c\u62a5\u544a"

    invoke-static {v6, v7, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 510
    iget-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->rangeLabel:Ljava/lang/String;

    iput-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 511
    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v5, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v5, "%02d.%02d"

    invoke-static {v3, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    goto :goto_f5

    .line 512
    :cond_80
    iget v1, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    if-ne v1, v4, :cond_b9

    .line 513
    const-string v1, "\u5468\u5ea6"

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    .line 514
    const-string v1, "7"

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 WEEKLY REPORT"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 516
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u8fd17\u5929\u542c\u6b4c\u62a5\u544a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 517
    const-string v1, "\u8fd1 7 \u5929"

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 518
    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    goto :goto_f5

    .line 520
    :cond_b9
    const-string v1, "\u5e74\u5ea6"

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    .line 521
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 YEARLY REPORT"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->eyebrow:Ljava/lang/String;

    .line 523
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u5e74\u5ea6\u542c\u6b4c\u62a5\u544a"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->subTitle:Ljava/lang/String;

    .line 524
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->dateRight:Ljava/lang/String;

    .line 525
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    .line 528
    :goto_f5
    iget v1, v0, Laurabuyfix/AuraPoster$PosterData;->uniqueSongs:I

    int-to-double v5, v1

    iget v1, v0, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v7, v1

    div-double/2addr v5, v7

    const-wide v7, 0x405cc00000000000L    # 115.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4041000000000000L    # 34.0

    add-double/2addr v5, v7

    .line 529
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v1, v5

    const/16 v3, 0x26

    const/16 v5, 0x5f

    .line 530
    invoke-static {v1, v3, v5}, Laurabuyfix/AuraPoster;->clampInt(III)I

    move-result v1

    .line 531
    iget v3, v0, Laurabuyfix/AuraPoster$PosterData;->genreCount:I

    if-lez v3, :cond_129

    iget v3, v0, Laurabuyfix/AuraPoster$PosterData;->nonPopGenreCount:I

    int-to-float v3, v3

    const/high16 v5, 0x42200000    # 40.0f

    mul-float/2addr v3, v5

    iget v5, v0, Laurabuyfix/AuraPoster$PosterData;->genreCount:I

    int-to-float v5, v5

    div-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_12b

    :cond_129
    const/16 v3, 0x14

    :goto_12b
    const/16 v5, 0x2e

    add-int/2addr v3, v5

    .line 532
    iget v6, v0, Laurabuyfix/AuraPoster$PosterData;->wordsCount:I

    rem-int/lit8 v6, v6, 0xb

    add-int/2addr v3, v6

    const/16 v6, 0x2d

    const/16 v7, 0x5e

    invoke-static {v3, v6, v7}, Laurabuyfix/AuraPoster;->clampInt(III)I

    move-result v3

    .line 533
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    if-eqz v6, :cond_15e

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v7, "\u7eaf\u97f3\u4e50"

    .line 534
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_160

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v7, "\u53e4\u5178"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_160

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v7, "\u5668\u4e50"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_15e

    goto :goto_160

    :cond_15e
    const/16 v5, 0x3f

    .line 535
    :cond_160
    :goto_160
    iget v6, v0, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    rem-int/lit8 v6, v6, 0x15

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x8

    const/16 v6, 0x30

    const/16 v7, 0x5a

    invoke-static {v5, v6, v7}, Laurabuyfix/AuraPoster;->clampInt(III)I

    move-result v5

    const/16 v6, 0x3e

    if-lt v1, v6, :cond_176

    const/16 v6, 0x45

    goto :goto_178

    :cond_176
    const/16 v6, 0x49

    .line 538
    :goto_178
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    if-eqz v7, :cond_193

    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v8, "\u6d41\u884c"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_190

    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    const-string v8, "\u8bf4\u5531"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_193

    :cond_190
    const/16 v7, 0x53

    goto :goto_195

    :cond_193
    const/16 v7, 0x4e

    :goto_195
    const/16 v8, 0x3a

    if-lt v5, v8, :cond_19c

    const/16 v8, 0x46

    goto :goto_19e

    :cond_19c
    const/16 v8, 0x54

    :goto_19e
    const/16 v9, 0x38

    if-lt v1, v9, :cond_1a5

    const/16 v9, 0x50

    goto :goto_1a7

    :cond_1a5
    const/16 v9, 0x4a

    .line 541
    :goto_1a7
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, ""

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->personaCode:Ljava/lang/String;

    .line 543
    const-string v6, "\u7075\u611f\u6f2b\u6e38\u8005"

    const-string v7, "\u4f60\u4ece\u591a\u5143\u7684\u58f0\u97f3\u91cc\u83b7\u5f97\u80fd\u91cf\uff0c\u4e5f\u613f\u610f\u628a\u597d\u6b4c\u5206\u4eab\u7ed9\u8eab\u8fb9\u7684\u4eba\u3002"

    const-string v8, "ENFP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v9

    const-string v6, "\u6c1b\u56f4\u70b9\u4eae\u8005"

    const-string v7, "\u4f60\u603b\u80fd\u627e\u5230\u6070\u5230\u597d\u5904\u7684\u90a3\u9996\u6b4c\uff0c\u8ba9\u5e73\u51e1\u7684\u65f6\u523b\u4e5f\u6709\u4e86\u5149\u3002"

    const-string v8, "ENFJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v10

    const-string v6, "\u65cb\u5f8b\u5192\u9669\u5bb6"

    const-string v7, "\u4f60\u4e0d\u6ee1\u8db3\u4e8e\u5faa\u73af\u65e7\u65cb\u5f8b\uff0c\u603b\u5728\u4e0b\u4e00\u9996\u6b4c\u91cc\u5bfb\u627e\u65b0\u7684\u60ca\u559c\u3002"

    const-string v8, "ENTP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v11

    const-string v6, "\u8282\u62cd\u6307\u6325\u5b98"

    const-string v7, "\u4f60\u7684\u6b4c\u5355\u50cf\u7cbe\u5fc3\u7f16\u6392\u7684\u65c5\u7a0b\uff0c\u8282\u594f\u5206\u660e\uff0c\u76f4\u5954\u5fc3\u4e2d\u7684\u76ee\u6807\u3002"

    const-string v8, "ENTJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v12

    const-string v6, "\u73b0\u573a\u73a9\u5bb6"

    const-string v7, "\u97f3\u4e50\u5bf9\u4f60\u6765\u8bf4\u5c31\u662f\u5f53\u4e0b\u7684\u70ed\u6d6a\uff0c\u8d8a\u5f8b\u52a8\u8d8a\u80fd\u70b9\u71c3\u5fc3\u60c5\u3002"

    const-string v8, "ESFP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v13

    const-string v6, "\u70ed\u5355\u6536\u85cf\u5bb6"

    const-string v7, "\u4f60\u8bb0\u5f97\u6bcf\u9996\u719f\u6089\u65cb\u5f8b\u7684\u6e29\u5ea6\uff0c\u4e5f\u559c\u6b22\u628a\u5feb\u4e50\u5206\u4eab\u7ed9\u540c\u9891\u7684\u4eba\u3002"

    const-string v8, "ESFJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v14

    const-string v6, "\u9f13\u70b9\u8ffd\u98ce\u8005"

    const-string v7, "\u76f4\u7ed9\u7684\u91cd\u62cd\u548c\u660e\u5feb\u7684\u65cb\u5f8b\uff0c\u662f\u4f60\u7ed9\u65e5\u5e38\u5145\u7535\u7684\u65b9\u5f0f\u3002"

    const-string v8, "ESTP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v15

    const-string v6, "\u6b4c\u5355\u638c\u8235\u4eba"

    const-string v7, "\u4f60\u6709\u81ea\u5df1\u7684\u542c\u6b4c\u79e9\u5e8f\uff0c\u7ecf\u5178\u4e0e\u597d\u54c1\u5473\u5728\u4f60\u7684\u5217\u8868\u91cc\u4ece\u4e0d\u7f3a\u5e2d\u3002"

    const-string v8, "ESTJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v16

    const-string v6, "\u7075\u9b42\u7ec7\u68a6\u8005"

    const-string v7, "\u4f60\u5728\u65cb\u5f8b\u91cc\u5b89\u653e\u7ec6\u817b\u7684\u60c5\u7eea\uff0c\u4e00\u9996\u6b4c\u5c31\u662f\u4e00\u6bb5\u5c0f\u5c0f\u7684\u5b87\u5b99\u3002"

    const-string v8, "INFP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v17

    const-string v6, "\u6df1\u6d77\u5171\u9e23\u8005"

    const-string v7, "\u4f60\u504f\u7231\u6709\u6545\u4e8b\u548c\u4f59\u97f5\u7684\u58f0\u97f3\uff0c\u5728\u5b89\u9759\u5904\u542c\u89c1\u6700\u6df1\u7684\u5171\u9e23\u3002"

    const-string v8, "INFJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v18

    const-string v6, "\u58f0\u573a\u89c2\u6d4b\u5458"

    const-string v7, "\u4f60\u4eab\u53d7\u89e3\u6784\u7f16\u66f2\u4e0e\u97f3\u8272\u7ec6\u8282\uff0c\u72ec\u5904\u65f6\u7684\u6b4c\u5355\u6700\u50cf\u5b9e\u9a8c\u5ba4\u3002"

    const-string v8, "INTP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v19

    const-string v6, "\u8282\u594f\u5efa\u7b51\u5e08"

    const-string v7, "\u4f60\u5bf9\u97f3\u4e50\u6709\u72ec\u7279\u7684\u5ba1\u7f8e\u5750\u6807\uff0c\u53ea\u8ba9\u771f\u6b63\u6253\u52a8\u4f60\u7684\u4f5c\u54c1\u7559\u4e0b\u3002"

    const-string v8, "INTJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v20

    const-string v6, "\u611f\u5b98\u6f2b\u6e38\u5bb6"

    const-string v7, "\u4f60\u968f\u76f4\u89c9\u6311\u9009\u65cb\u5f8b\uff0c\u5728\u67d4\u8f6f\u7684\u58f0\u54cd\u91cc\u6162\u6162\u5ea6\u8fc7\u81ea\u5df1\u7684\u65f6\u5149\u3002"

    const-string v8, "ISFP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v21

    const-string v6, "\u65f6\u5149\u7559\u58f0\u673a"

    const-string v7, "\u719f\u6089\u7684\u65cb\u5f8b\u662f\u4f60\u7684\u5b89\u5fc3\u89d2\u843d\uff0c\u6bcf\u4e00\u9996\u8001\u6b4c\u90fd\u85cf\u7740\u4e00\u6bb5\u8bb0\u5fc6\u3002"

    const-string v8, "ISFJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v22

    const-string v6, "\u51b7\u611f\u5f8b\u52a8\u8005"

    const-string v7, "\u4f60\u4e0d\u8ffd\u6c42\u55a7\u95f9\u7684\u6807\u7b7e\uff0c\u5e72\u51c0\u5229\u843d\u7684\u8282\u62cd\u6700\u80fd\u8bf4\u5230\u4f60\u5fc3\u91cc\u3002"

    const-string v8, "ISTP"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v23

    const-string v6, "\u7ecf\u5178\u5b88\u62a4\u8005"

    const-string v7, "\u7ecf\u5f97\u8d77\u65f6\u95f4\u68c0\u9a8c\u7684\u65cb\u5f8b\u6700\u503c\u5f97\u53cd\u590d\u8046\u542c\uff0c\u957f\u60c5\u662f\u4f60\u7684\u5e95\u8272\u3002"

    const-string v8, "ISTJ"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v24

    filled-new-array/range {v9 .. v24}, [[Ljava/lang/String;

    move-result-object v6

    .line 561
    const-string v7, "\u72ec\u7279\u542c\u53cb"

    iput-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->personaTitle:Ljava/lang/String;

    .line 562
    const-string v7, "\u6bcf\u4e00\u9996\u5355\u66f2\u5faa\u73af\u4e0e\u5076\u9047\uff0c\u90fd\u5728\u62fc\u51fa\u5c5e\u4e8e\u4f60\u7684\u97f3\u4e50\u6027\u683c\u3002"

    iput-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->personaDesc:Ljava/lang/String;

    const/4 v7, 0x0

    move v8, v7

    :goto_26e
    const/16 v9, 0x10

    if-ge v8, v9, :cond_28e

    .line 564
    aget-object v9, v6, v8

    aget-object v9, v9, v7

    iget-object v10, v0, Laurabuyfix/AuraPoster$PosterData;->personaCode:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_28b

    .line 565
    aget-object v9, v6, v8

    aget-object v9, v9, v2

    iput-object v9, v0, Laurabuyfix/AuraPoster$PosterData;->personaTitle:Ljava/lang/String;

    .line 566
    aget-object v6, v6, v8

    aget-object v6, v6, v4

    iput-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->personaDesc:Ljava/lang/String;

    goto :goto_28e

    :cond_28b
    add-int/lit8 v8, v8, 0x1

    goto :goto_26e

    .line 571
    :cond_28e
    :goto_28e
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "% \u5f00\u653e\u63a2\u7d22"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v7

    .line 572
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "% \u60f3\u8c61\u6f2b\u6e38"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 573
    iget-object v0, v0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "% \u611f\u53d7\u5171\u9e23"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    return-void
.end method

.method private static buildModularPoster(Landroid/content/Context;Ljava/lang/Object;Laurabuyfix/AuraPoster$PosterData;I[Z)Landroid/graphics/Bitmap;
    .registers 56

    move-object/from16 v0, p2

    move/from16 v1, p3

    .line 874
    sget v2, Laurabuyfix/AuraPoster;->PW:I

    sget v3, Laurabuyfix/AuraPoster;->PH:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 875
    new-instance v12, Landroid/graphics/Canvas;

    invoke-direct {v12, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 876
    invoke-static {}, Laurabuyfix/AuraPoster;->newPaint()Landroid/graphics/Paint;

    move-result-object v13

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/4 v11, 0x3

    if-ne v1, v11, :cond_1f

    move/from16 v16, v14

    goto :goto_21

    :cond_1f
    move/from16 v16, v15

    :goto_21
    const/high16 v10, 0x43160000    # 150.0f

    const/4 v9, 0x4

    const/4 v8, 0x2

    const/4 v7, 0x0

    if-eqz v16, :cond_34

    const v2, -0x80a10

    .line 879
    invoke-virtual {v12, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    move-object v15, v7

    move v14, v8

    move v3, v9

    move v2, v10

    goto/16 :goto_20d

    :cond_34
    const/high16 v17, 0x43e60000    # 460.0f

    if-ne v1, v14, :cond_107

    .line 881
    iget v5, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-static {v5, v6}, Laurabuyfix/AuraPoster;->posterThemeColors(ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v18

    .line 882
    new-instance v5, Landroid/graphics/LinearGradient;

    const/high16 v6, 0x42b40000    # 90.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    int-to-float v6, v3

    aget-object v19, v18, v15

    .line 883
    invoke-static/range {v19 .. v19}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v24

    aget-object v19, v18, v14

    invoke-static/range {v19 .. v19}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v25

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v5

    move/from16 v23, v6

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 884
    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v2, v2

    int-to-float v3, v3

    const/4 v6, 0x0

    const/16 v19, 0x0

    move-object v5, v12

    move-object v15, v7

    move/from16 v7, v19

    move v14, v8

    move v8, v2

    move v2, v9

    move v9, v3

    move v3, v10

    move-object v10, v13

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 885
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x43f00000    # 480.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v23

    const/high16 v6, 0x44020000    # 520.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    aget-object v6, v18, v11

    invoke-static {v6}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v6

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x4a000000    # 2097152.0f

    or-int v25, v6, v7

    const/16 v26, 0x0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v5, 0x43f00000    # 480.0f

    .line 886
    invoke-static {v5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x44020000    # 520.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v12, v5, v6, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 887
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x42a00000    # 80.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v23

    const/high16 v6, 0x43be0000    # 380.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    aget-object v6, v18, v2

    invoke-static {v6}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v6

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x30000000

    or-int v25, v6, v7

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v5, 0x42a00000    # 80.0f

    .line 888
    invoke-static {v5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x43be0000    # 380.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v12, v5, v6, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move/from16 v50, v3

    move v3, v2

    move/from16 v2, v50

    goto/16 :goto_20d

    :cond_107
    move-object v15, v7

    move v14, v8

    if-ne v1, v14, :cond_1aa

    .line 890
    new-instance v5, Landroid/graphics/LinearGradient;

    int-to-float v6, v3

    const v27, -0xedf4dc

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const v26, -0xf4efe0

    move-object/from16 v21, v5

    move/from16 v25, v6

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 891
    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v8, v2

    int-to-float v2, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v12

    move v3, v9

    move v9, v2

    move v2, v10

    move-object v10, v13

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 892
    new-instance v5, Landroid/graphics/RadialGradient;

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const/high16 v6, 0x43820000    # 260.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v23

    const/high16 v6, 0x44070000    # 540.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    const v26, 0x58e1ff

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v25, 0x4058e1ff

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 893
    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x43820000    # 260.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x44070000    # 540.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v12, v5, v6, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 894
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x43eb0000    # 470.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const/high16 v6, 0x43d70000    # 430.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v23

    const/high16 v6, 0x440c0000    # 560.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    const v26, 0xb36bff

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v25, 0x40b36bff

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v5, 0x43eb0000    # 470.0f

    .line 895
    invoke-static {v5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x43d70000    # 430.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x440c0000    # 560.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v12, v5, v6, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_20d

    .line 897
    :cond_1aa
    new-instance v5, Landroid/graphics/LinearGradient;

    const/high16 v6, 0x430c0000    # 140.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    int-to-float v6, v3

    const v27, -0xf4ecdc

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const v26, -0xe4d4bb

    move-object/from16 v21, v5

    move/from16 v25, v6

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 898
    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v8, v2

    int-to-float v2, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v12

    move v3, v9

    move v9, v2

    move v2, v10

    move-object v10, v13

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 899
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x43fa0000    # 500.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const/high16 v6, 0x42200000    # 40.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v23

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v24

    const/16 v26, 0x0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v25, 0x664fa8ff

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v5, 0x43fa0000    # 500.0f

    .line 900
    invoke-static {v5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v12, v5, v6, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v13, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :goto_20d
    if-eqz v16, :cond_214

    const v5, -0xe8e8e9

    move v9, v5

    goto :goto_215

    :cond_214
    const/4 v9, -0x1

    :goto_215
    if-eqz v16, :cond_21b

    const v5, -0x999ba1

    goto :goto_21e

    :cond_21b
    const v5, -0x40000001    # -1.9999999f

    :goto_21e
    move v8, v5

    if-eqz v16, :cond_225

    const v5, -0x232731

    goto :goto_228

    :cond_225
    const v5, 0x24ffffff

    :goto_228
    move v7, v5

    if-eqz v16, :cond_230

    const v5, -0xe8e8e9

    :goto_22e
    move v6, v5

    goto :goto_23a

    :cond_230
    if-ne v1, v14, :cond_236

    const v5, -0x801801

    goto :goto_22e

    :cond_236
    const v5, -0x633d01

    goto :goto_22e

    .line 908
    :goto_23a
    invoke-static/range {p1 .. p1}, Laurabuyfix/ListenStatEngine;->extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;

    move-result-object v5

    if-eqz v5, :cond_245

    .line 909
    iget-wide v10, v5, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    :goto_242
    move-wide/from16 v21, v10

    goto :goto_257

    :cond_245
    iget-wide v10, v0, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    const-wide/16 v21, 0x0

    cmp-long v10, v10, v21

    if-lez v10, :cond_254

    iget-wide v10, v0, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    const-wide/16 v21, 0x1e

    div-long v10, v10, v21

    goto :goto_242

    :cond_254
    const-wide/16 v10, 0x0

    goto :goto_242

    :goto_257
    if-eqz v5, :cond_25c

    .line 910
    iget v10, v5, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    goto :goto_262

    :cond_25c
    iget-object v10, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    :goto_262
    move v11, v10

    if-eqz v5, :cond_268

    .line 911
    iget v10, v5, Laurabuyfix/ListenStatEngine$StatExtra;->albumCount:I

    goto :goto_269

    :cond_268
    const/4 v10, 0x0

    :goto_269
    if-eqz v5, :cond_26e

    .line 912
    iget v15, v5, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    goto :goto_26f

    :cond_26e
    const/4 v15, 0x0

    :goto_26f
    if-eqz v5, :cond_274

    .line 913
    iget v5, v5, Laurabuyfix/ListenStatEngine$StatExtra;->newArtists:I

    goto :goto_275

    :cond_274
    const/4 v5, 0x0

    .line 915
    :goto_275
    invoke-static/range {p0 .. p0}, Laurabuyfix/AuraPoster;->loadUserProfile(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v24

    const/16 v19, 0x1

    .line 916
    aget-object v25, v24, v19

    if-eqz v25, :cond_28c

    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v25

    if-lez v25, :cond_28c

    aget-object v25, v24, v19

    invoke-static/range {v25 .. v25}, Laurabuyfix/AuraPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v25

    goto :goto_28e

    :cond_28c
    const/16 v25, 0x0

    :goto_28e
    const/high16 v26, 0x41900000    # 18.0f

    const/16 v20, 0x0

    .line 917
    aget-object v27, v24, v20

    const/high16 v28, 0x42480000    # 50.0f

    const/high16 v29, 0x42080000    # 34.0f

    move/from16 v30, v5

    move-object v5, v12

    move/from16 v31, v6

    move-object v6, v13

    move v14, v7

    move-object/from16 v7, v25

    move v3, v8

    move/from16 v8, v28

    move v2, v9

    move/from16 v9, v29

    move/from16 v34, v10

    move/from16 v10, v26

    move-object/from16 v18, v4

    move v4, v11

    const/4 v1, 0x3

    move-object/from16 v11, v27

    invoke-static/range {v5 .. v11}, Laurabuyfix/AuraPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 918
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v13, v7, v2, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 v5, 0x0

    .line 919
    aget-object v7, v24, v5

    const/high16 v9, 0x41f80000    # 31.0f

    const/high16 v10, 0x438c0000    # 280.0f

    const/high16 v8, 0x42980000    # 76.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 920
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v13, v11, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v9, 0x42440000    # 49.0f

    .line 921
    const-string v7, "MelodyMusic \u00b7 \u542c\u6b4c\u62a5\u544a"

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 923
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    if-eqz v5, :cond_2ec

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2ec

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    goto :goto_2ee

    :cond_2ec
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->rangeLabel:Ljava/lang/String;

    :goto_2ee
    move-object v10, v5

    .line 924
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v13, v9, v2, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 925
    invoke-virtual {v13, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    const/high16 v17, 0x40000000    # 2.0f

    div-float v5, v5, v17

    const/high16 v6, 0x41b00000    # 22.0f

    add-float/2addr v5, v6

    const/high16 v6, 0x42dc0000    # 110.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v24

    const/high16 v5, 0x44100000    # 576.0f

    sub-float v26, v5, v24

    const v8, 0x3f4ccccd    # 0.8f

    const/high16 v27, 0x41a00000    # 20.0f

    const/high16 v29, 0x42300000    # 44.0f

    if-eqz v16, :cond_382

    .line 928
    invoke-virtual {v13}, Landroid/graphics/Paint;->reset()V

    const/4 v5, 0x1

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v7, -0x1

    .line 929
    invoke-virtual {v13, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 930
    new-instance v5, Landroid/graphics/RectF;

    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    add-float v35, v26, v24

    invoke-static/range {v35 .. v35}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-static/range {v29 .. v29}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    invoke-direct {v5, v6, v7, v9, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-virtual {v12, v5, v7, v9, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 931
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 932
    new-instance v5, Landroid/graphics/RectF;

    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-static/range {v35 .. v35}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    invoke-static/range {v29 .. v29}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    invoke-direct {v5, v7, v9, v11, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v12, v5, v7, v6, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move-object/from16 v37, v10

    const/high16 v1, 0x41300000    # 11.0f

    const/high16 v27, 0x41200000    # 10.0f

    const/16 v33, -0x1

    goto :goto_39c

    :cond_382
    add-float v9, v26, v24

    const/high16 v11, 0x41400000    # 12.0f

    move-object v5, v12

    move-object v6, v13

    const/16 v33, -0x1

    move/from16 v7, v26

    const v1, 0x3f4ccccd    # 0.8f

    move/from16 v8, v27

    const/high16 v1, 0x41300000    # 11.0f

    move-object/from16 v37, v10

    move/from16 v10, v29

    const/high16 v27, 0x41200000    # 10.0f

    .line 934
    invoke-static/range {v5 .. v11}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    :goto_39c
    if-eqz v16, :cond_3a0

    move v10, v2

    goto :goto_3a2

    :cond_3a0
    move/from16 v10, v33

    .line 936
    :goto_3a2
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {v13, v1, v10, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    if-eqz v16, :cond_3ad

    move v10, v2

    goto :goto_3af

    :cond_3ad
    move/from16 v10, v33

    .line 937
    :goto_3af
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {v13, v1, v10, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 938
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    add-float v26, v26, v26

    add-float v26, v26, v24

    div-float v26, v26, v17

    .line 939
    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    const/high16 v6, 0x42000000    # 32.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v13}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-virtual {v13}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v7, v8

    div-float v7, v7, v17

    sub-float/2addr v6, v7

    move-object/from16 v7, v37

    invoke-virtual {v12, v7, v5, v6, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 941
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v1, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v5, 0x3e0f5c29    # 0.14f

    .line 942
    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 943
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->eyebrow:Ljava/lang/String;

    const/high16 v9, 0x42980000    # 76.0f

    const/high16 v10, 0x44070000    # 540.0f

    const/high16 v8, 0x42000000    # 32.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/4 v11, 0x0

    .line 944
    invoke-virtual {v13, v11}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 946
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x6

    if-lt v5, v6, :cond_40a

    const/high16 v5, 0x42580000    # 54.0f

    goto :goto_40c

    :cond_40a
    const/high16 v5, 0x42900000    # 72.0f

    :goto_40c
    if-eqz v16, :cond_410

    move v9, v2

    goto :goto_412

    :cond_410
    move/from16 v9, v31

    .line 947
    :goto_412
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BLACK:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v9, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 948
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x440a0000    # 552.0f

    const/high16 v8, 0x41e00000    # 28.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 950
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v1, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 951
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->subTitle:Ljava/lang/String;

    const/high16 v9, 0x432e0000    # 174.0f

    const/high16 v10, 0x43be0000    # 380.0f

    const/high16 v8, 0x42000000    # 32.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 952
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v1, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 953
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->dateRight:Ljava/lang/String;

    const/high16 v10, 0x43340000    # 180.0f

    const/high16 v8, 0x44130000    # 588.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/16 v10, 0x8

    .line 955
    new-array v9, v10, [F

    fill-array-data v9, :array_a86

    move v7, v11

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_456
    if-ge v5, v10, :cond_464

    .line 960
    aget-boolean v8, p4, v5

    if-eqz v8, :cond_461

    add-int/lit8 v6, v6, 0x1

    aget v8, v9, v5

    add-float/2addr v7, v8

    :cond_461
    add-int/lit8 v5, v5, 0x1

    goto :goto_456

    :cond_464
    const/4 v5, 0x1

    sub-int/2addr v6, v5

    const/4 v5, 0x0

    .line 962
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v5, v6

    const/high16 v24, 0x41000000    # 8.0f

    mul-float v5, v5, v24

    const/high16 v6, 0x44500000    # 832.0f

    sub-float/2addr v6, v5

    cmpl-float v5, v7, v11

    const/high16 v11, 0x3f800000    # 1.0f

    if-lez v5, :cond_480

    div-float/2addr v6, v7

    .line 963
    invoke-static {v11, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    move v8, v5

    goto :goto_481

    :cond_480
    move v8, v11

    :goto_481
    const/4 v5, 0x1

    .line 964
    new-array v7, v5, [F

    const/high16 v5, 0x43400000    # 192.0f

    const/4 v6, 0x0

    aput v5, v7, v6

    .line 965
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    if-eqz v5, :cond_498

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_498

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    goto :goto_49a

    :cond_498
    const-string v5, "\u6700\u5e38\u542c"

    :goto_49a
    move-object v6, v5

    const/4 v5, 0x0

    :goto_49c
    if-ge v5, v10, :cond_a5a

    .line 968
    aget-boolean v26, p4, v5

    if-nez v26, :cond_4c6

    move-object/from16 v47, v6

    move-object v1, v7

    move/from16 v40, v8

    move-object/from16 v38, v9

    move/from16 v39, v10

    move/from16 v44, v11

    move/from16 v46, v14

    move/from16 v14, v30

    move/from16 v43, v31

    move/from16 v25, v34

    const v0, 0x3f4ccccd    # 0.8f

    const/16 v19, 0x4

    const/16 v32, 0x2

    const/high16 v36, 0x41300000    # 11.0f

    const/16 v45, 0x3

    const/16 v48, 0x1

    move v11, v5

    const/4 v5, 0x0

    goto/16 :goto_a40

    .line 969
    :cond_4c6
    aget v26, v9, v5

    mul-float v26, v26, v8

    .line 970
    invoke-static {v11, v8}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const v1, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v10}, Ljava/lang/Math;->max(FF)F

    move-result v33

    const/4 v1, 0x0

    .line 971
    aget v37, v7, v1

    if-eqz v16, :cond_525

    .line 974
    invoke-virtual {v13}, Landroid/graphics/Paint;->reset()V

    const/4 v1, 0x1

    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 975
    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x42000000    # 32.0f

    .line 976
    invoke-static {v1}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v1

    invoke-static/range {v37 .. v37}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    const/high16 v38, 0x44130000    # 588.0f

    invoke-static/range {v38 .. v38}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v38

    invoke-static/range {v37 .. v37}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v39

    const v40, 0x3f333333    # 0.7f

    move/from16 v41, v5

    invoke-static/range {v40 .. v40}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v5

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float v39, v39, v5

    move/from16 v42, v41

    move-object v5, v12

    move-object/from16 v43, v6

    move v6, v1

    move-object v1, v7

    move v7, v10

    move/from16 v40, v8

    move/from16 v8, v38

    move-object/from16 v38, v9

    move/from16 v9, v39

    const/16 v39, 0x8

    move-object v10, v13

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v44, v11

    goto :goto_543

    :cond_525
    move/from16 v42, v5

    move-object/from16 v43, v6

    move-object v1, v7

    move/from16 v40, v8

    move-object/from16 v38, v9

    const/16 v39, 0x8

    add-float v10, v37, v26

    const/high16 v41, 0x41800000    # 16.0f

    const/high16 v7, 0x42000000    # 32.0f

    const/high16 v9, 0x44130000    # 588.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v8, v37

    move/from16 v44, v11

    move/from16 v11, v41

    .line 978
    invoke-static/range {v5 .. v11}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    :goto_543
    move/from16 v11, v42

    if-nez v11, :cond_663

    mul-float v5, v33, v27

    if-eqz v16, :cond_54d

    move v8, v3

    goto :goto_54f

    :cond_54d
    move/from16 v8, v31

    .line 982
    :goto_54f
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v8, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 983
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->personaCode:Ljava/lang/String;

    const v5, 0x3e6147ae    # 0.22f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x44020000    # 520.0f

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41780000    # 15.5f

    mul-float v5, v5, v33

    .line 984
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v2, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 985
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->personaTitle:Ljava/lang/String;

    const v5, 0x3efae148    # 0.49f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41180000    # 9.5f

    mul-float v5, v5, v33

    .line 986
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 987
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->personaDesc:Ljava/lang/String;

    if-eqz v5, :cond_593

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->personaDesc:Ljava/lang/String;

    goto :goto_595

    :cond_593
    const-string v5, ""

    :goto_595
    move-object v7, v5

    const v5, 0x3f333333    # 0.7f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x44020000    # 520.0f

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 988
    iget-object v10, v0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    const/high16 v5, 0x42400000    # 48.0f

    move/from16 v29, v5

    const/4 v5, 0x3

    const/4 v9, 0x0

    :goto_5ae
    if-ge v9, v5, :cond_648

    if-eqz v10, :cond_648

    .line 990
    aget-object v5, v10, v9

    if-eqz v5, :cond_648

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_648

    .line 991
    aget-object v7, v10, v9

    const/high16 v5, 0x41080000    # 8.5f

    mul-float v5, v5, v33

    .line 992
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v8}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 993
    invoke-virtual {v13, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    div-float v6, v6, v17

    const/high16 v8, 0x41900000    # 18.0f

    add-float/2addr v6, v8

    const/high16 v8, 0x43160000    # 150.0f

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v28

    .line 994
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 995
    new-instance v6, Landroid/graphics/RectF;

    invoke-static/range {v29 .. v29}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    const v42, 0x3f451eb8    # 0.77f

    mul-float v42, v42, v26

    add-float v42, v37, v42

    move/from16 p1, v9

    invoke-static/range {v42 .. v42}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    add-float v42, v29, v28

    move-object/from16 v45, v10

    invoke-static/range {v42 .. v42}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    const v42, 0x3f733333    # 0.95f

    mul-float v42, v42, v26

    add-float v42, v37, v42

    move/from16 v46, v14

    invoke-static/range {v42 .. v42}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v14

    invoke-direct {v6, v8, v9, v10, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    const/high16 v9, 0x41100000    # 9.0f

    invoke-static {v9}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-virtual {v12, v6, v8, v9, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 996
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v8}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v5, 0x41100000    # 9.0f

    add-float v8, v29, v5

    const v5, 0x3f651eb8    # 0.895f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v5, 0x41600000    # 14.0f

    sub-float v10, v28, v5

    move-object v5, v12

    move-object v6, v13

    const/high16 v14, 0x43160000    # 150.0f

    move/from16 v41, p1

    move-object/from16 v42, v45

    .line 997
    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    add-float v28, v28, v24

    add-float v29, v29, v28

    add-int/lit8 v9, v41, 0x1

    move-object/from16 v10, v42

    move/from16 v14, v46

    const/4 v5, 0x3

    goto/16 :goto_5ae

    :cond_648
    move/from16 v46, v14

    const/high16 v14, 0x43160000    # 150.0f

    move/from16 v14, v30

    move/from16 v25, v34

    move-object/from16 v47, v43

    const v0, 0x3f4ccccd    # 0.8f

    const/16 v19, 0x4

    const/16 v32, 0x2

    const/high16 v36, 0x41300000    # 11.0f

    const/16 v45, 0x3

    const/16 v48, 0x1

    move/from16 v43, v31

    goto/16 :goto_a39

    :cond_663
    move/from16 v46, v14

    const/high16 v14, 0x43160000    # 150.0f

    .line 1000
    const-string v28, "\u2014"

    const/4 v10, 0x1

    if-ne v11, v10, :cond_713

    .line 1001
    const-string v5, "\u64ad\u653e\u6b21\u6570"

    const-string v6, "\u6b4c\u66f2\u6570\u91cf"

    const-string v7, "\u542c\u6b4c\u65f6\u957f"

    move-object/from16 v9, v43

    filled-new-array {v7, v5, v6, v9}, [Ljava/lang/String;

    move-result-object v19

    .line 1002
    iget-wide v5, v0, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    long-to-int v5, v5

    invoke-static {v5}, Laurabuyfix/AuraPoster;->compactDur(I)Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    iget v7, v0, Laurabuyfix/AuraPoster$PosterData;->uniqueSongs:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    .line 1003
    iget-object v8, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    if-eqz v8, :cond_69a

    iget-object v8, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_69a

    iget-object v8, v0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    goto :goto_69c

    :cond_69a
    move-object/from16 v8, v28

    :goto_69c
    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v28

    const/4 v5, 0x4

    const/4 v8, 0x0

    :goto_6a2
    if-ge v8, v5, :cond_700

    .line 1005
    rem-int/lit8 v5, v8, 0x2

    if-nez v5, :cond_6ab

    const/high16 v5, 0x42400000    # 48.0f

    goto :goto_6ad

    :cond_6ab
    const/high16 v5, 0x43a30000    # 326.0f

    :goto_6ad
    move/from16 v41, v5

    const/4 v5, 0x2

    if-ge v8, v5, :cond_6b6

    const v5, 0x3e6147ae    # 0.22f

    goto :goto_6b9

    :cond_6b6
    const v5, 0x3f23d70a    # 0.64f

    :goto_6b9
    mul-float v5, v5, v26

    add-float v42, v37, v5

    const/high16 v5, 0x41180000    # 9.5f

    mul-float v6, v33, v5

    .line 1007
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v6, v3, v5, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1008
    aget-object v7, v19, v8

    const/high16 v43, 0x43660000    # 230.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v45, v8

    move/from16 v8, v41

    move-object/from16 v47, v9

    move/from16 v9, v42

    move/from16 v48, v10

    move/from16 v10, v43

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41580000    # 13.5f

    mul-float v5, v5, v33

    .line 1009
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v2, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1010
    aget-object v7, v28, v45

    const v5, 0x3e570a3d    # 0.21f

    mul-float v5, v5, v26

    add-float v9, v42, v5

    const/high16 v10, 0x43660000    # 230.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    add-int/lit8 v8, v45, 0x1

    move-object/from16 v9, v47

    move/from16 v10, v48

    const/4 v5, 0x4

    goto :goto_6a2

    :cond_700
    move-object/from16 v47, v9

    move/from16 v48, v10

    move/from16 v19, v5

    move/from16 v14, v30

    move/from16 v43, v31

    move/from16 v25, v34

    const v0, 0x3f4ccccd    # 0.8f

    const/16 v32, 0x2

    goto/16 :goto_7b8

    :cond_713
    move/from16 v48, v10

    move-object/from16 v47, v43

    const v19, 0x3f2e147b    # 0.68f

    const/4 v10, 0x2

    if-ne v11, v10, :cond_7be

    const/high16 v5, 0x41180000    # 9.5f

    mul-float v5, v5, v33

    .line 1013
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v5, 0x3e8f5c29    # 0.28f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v29, 0x43fa0000    # 500.0f

    .line 1014
    const-string v7, "\u6700\u5e38\u542c\u6b4c\u66f2"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v32, v10

    move/from16 v10, v29

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1015
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    if-eqz v5, :cond_793

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, v33

    .line 1016
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v2, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1017
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v5, v5, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    if-eqz v5, :cond_759

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v5, v5, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    move-object v7, v5

    goto :goto_75b

    :cond_759
    move-object/from16 v7, v28

    :goto_75b
    const v5, 0x3f2147ae    # 0.63f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x43fa0000    # 500.0f

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    mul-float v5, v33, v27

    .line 1018
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1019
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v5, v5, Laurabuyfix/AuraPoster$TopSong;->artist:Ljava/lang/String;

    if-eqz v5, :cond_77f

    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v5, v5, Laurabuyfix/AuraPoster$TopSong;->artist:Ljava/lang/String;

    goto :goto_781

    :cond_77f
    const-string v5, ""

    :goto_781
    move-object v7, v5

    const v5, 0x3f6147ae    # 0.88f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x43fa0000    # 500.0f

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_7ad

    :cond_793
    const/high16 v5, 0x41300000    # 11.0f

    mul-float v6, v33, v5

    .line 1021
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v6, v3, v5, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    mul-float v19, v19, v26

    add-float v9, v37, v19

    const/high16 v10, 0x43fa0000    # 500.0f

    .line 1022
    const-string v7, "\u6682\u65e0\u6b4c\u66f2\u8bb0\u5f55"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :goto_7ad
    move/from16 v14, v30

    move/from16 v43, v31

    move/from16 v25, v34

    const v0, 0x3f4ccccd    # 0.8f

    const/16 v19, 0x4

    :goto_7b8
    const/high16 v36, 0x41300000    # 11.0f

    const/16 v45, 0x3

    goto/16 :goto_a39

    :cond_7be
    move/from16 v32, v10

    const/4 v5, 0x3

    if-ne v11, v5, :cond_855

    const/high16 v5, 0x41180000    # 9.5f

    mul-float v5, v5, v33

    .line 1025
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v5, 0x3e8f5c29    # 0.28f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x43fa0000    # 500.0f

    .line 1026
    const-string v7, "\u6700\u7231\u6b4c\u624b"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1027
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    if-eqz v5, :cond_839

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, v33

    .line 1028
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v2, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1029
    iget-object v5, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget-object v7, v5, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    mul-float v19, v19, v26

    add-float v19, v37, v19

    const/high16 v10, 0x43a50000    # 330.0f

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v9, v19

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41280000    # 10.5f

    mul-float v5, v5, v33

    .line 1030
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1031
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget v6, v6, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u6b21 \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget v6, v6, Laurabuyfix/AuraPoster$TopArtist;->seconds:I

    int-to-long v6, v6

    invoke-static {v6, v7}, Laurabuyfix/AuraPoster;->durationZh(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x440f0000    # 572.0f

    const/high16 v10, 0x43520000    # 210.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto/16 :goto_7ad

    :cond_839
    const/high16 v5, 0x41300000    # 11.0f

    mul-float v6, v33, v5

    .line 1033
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v6, v3, v5, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    mul-float v19, v19, v26

    add-float v9, v37, v19

    const/high16 v10, 0x43fa0000    # 500.0f

    .line 1034
    const-string v7, "\u6682\u65e0\u6b4c\u624b\u8bb0\u5f55"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto/16 :goto_7ad

    :cond_855
    const/4 v10, 0x4

    if-ne v11, v10, :cond_927

    mul-float v9, v33, v27

    .line 1037
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v9, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v5, 0x3e570a3d    # 0.21f

    mul-float v5, v5, v26

    add-float v19, v37, v5

    const/high16 v25, 0x43fa0000    # 500.0f

    .line 1038
    const-string v7, "TOP3 \u6b4c\u624b\u699c"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    move v14, v9

    move/from16 v9, v19

    move/from16 v19, v10

    move/from16 v10, v25

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/4 v5, 0x0

    const/4 v10, 0x3

    :goto_87c
    if-ge v5, v10, :cond_91e

    int-to-float v6, v5

    const v7, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v7

    const v7, 0x3ed70a3d    # 0.42f

    add-float/2addr v6, v7

    mul-float v6, v6, v26

    add-float v25, v37, v6

    .line 1041
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_89e

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Laurabuyfix/AuraPoster$TopArtist;

    move-object v9, v7

    goto :goto_89f

    :cond_89e
    const/4 v9, 0x0

    :goto_89f
    const/high16 v36, 0x41300000    # 11.0f

    mul-float v6, v33, v36

    .line 1042
    sget-object v7, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move/from16 v10, v31

    invoke-static {v13, v6, v10, v7, v8}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    add-int/lit8 v31, v5, 0x1

    .line 1043
    invoke-static/range {v31 .. v31}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x42480000    # 50.0f

    const/high16 v42, 0x41a00000    # 20.0f

    move-object v5, v12

    move-object v6, v13

    move-object/from16 v49, v9

    move/from16 v9, v25

    move/from16 v43, v10

    const/16 v45, 0x3

    move/from16 v10, v42

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41380000    # 11.5f

    mul-float v5, v5, v33

    move-object/from16 v10, v49

    if-eqz v10, :cond_8cf

    move v9, v2

    goto :goto_8d0

    :cond_8cf
    move v9, v3

    .line 1044
    :goto_8d0
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v9, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    if-eqz v10, :cond_8dd

    .line 1045
    iget-object v5, v10, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    move-object v7, v5

    goto :goto_8df

    :cond_8dd
    move-object/from16 v7, v28

    :goto_8df
    const/high16 v8, 0x42940000    # 74.0f

    const/high16 v29, 0x43c30000    # 390.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v9, v25

    move-object v0, v10

    move/from16 v10, v29

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    if-eqz v0, :cond_914

    .line 1047
    sget-object v5, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v14, v3, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1048
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v0, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6b21"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x440f0000    # 572.0f

    const/high16 v10, 0x42b40000    # 90.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v9, v25

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :cond_914
    move-object/from16 v0, p2

    move/from16 v5, v31

    move/from16 v31, v43

    move/from16 v10, v45

    goto/16 :goto_87c

    :cond_91e
    move/from16 v45, v10

    move/from16 v43, v31

    const/high16 v36, 0x41300000    # 11.0f

    move/from16 v14, v30

    goto :goto_981

    :cond_927
    move/from16 v19, v10

    move/from16 v43, v31

    const/high16 v36, 0x41300000    # 11.0f

    const/16 v45, 0x3

    const/4 v0, 0x5

    const v5, 0x3ea3d70a    # 0.32f

    if-ne v11, v0, :cond_988

    const/high16 v0, 0x41180000    # 9.5f

    mul-float v0, v0, v33

    .line 1052
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v0, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x43fa0000    # 500.0f

    .line 1053
    const-string v7, "\u672c\u671f\u65b0\u53d1\u73b0"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v0, 0x41580000    # 13.5f

    mul-float v0, v0, v33

    .line 1054
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v0, v2, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1055
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u9996\u65b0\u6b4c  \u00b7  "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, v30

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u4f4d\u65b0\u6b4c\u624b"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v0, 0x3f428f5c    # 0.76f

    mul-float v0, v0, v26

    add-float v9, v37, v0

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :goto_981
    move/from16 v25, v34

    const v0, 0x3f4ccccd    # 0.8f

    goto/16 :goto_a39

    :cond_988
    move/from16 v14, v30

    const/4 v0, 0x6

    if-ne v11, v0, :cond_9fc

    const/high16 v0, 0x41180000    # 9.5f

    mul-float v0, v0, v33

    .line 1057
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v0, v3, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    mul-float v5, v5, v26

    add-float v0, v37, v5

    const/high16 v10, 0x435c0000    # 220.0f

    .line 1058
    const-string v7, "\u7d2f\u8ba1\u6b4c\u624b"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    move v9, v0

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v8, 0x43a30000    # 326.0f

    .line 1059
    const-string v7, "\u7d2f\u8ba1\u4e13\u8f91"

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v0, 0x41680000    # 14.5f

    mul-float v0, v0, v33

    .line 1060
    sget-object v5, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v0, v2, v5, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1061
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u4f4d"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v8, v26, v0

    add-float v25, v37, v8

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v9, v25

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1062
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v10, v34

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u5f20"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x43a30000    # 326.0f

    const/high16 v28, 0x435c0000    # 220.0f

    move-object v5, v12

    move-object v6, v13

    move/from16 v25, v10

    move/from16 v10, v28

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_a39

    :cond_9fc
    move/from16 v25, v34

    const v0, 0x3f4ccccd    # 0.8f

    const/4 v6, 0x7

    if-ne v11, v6, :cond_a39

    const/high16 v6, 0x41180000    # 9.5f

    mul-float v6, v6, v33

    .line 1064
    sget-object v7, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v6, v3, v7, v8}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    mul-float v5, v5, v26

    add-float v9, v37, v5

    const/high16 v10, 0x43fa0000    # 500.0f

    .line 1065
    const-string v7, "\u65e5\u5747\u542c\u6b4c\u65f6\u957f"

    const/high16 v8, 0x42400000    # 48.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float v5, v5, v33

    .line 1066
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v13, v5, v2, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1067
    invoke-static/range {v21 .. v22}, Laurabuyfix/AuraPoster;->durationZh(J)Ljava/lang/String;

    move-result-object v7

    const v5, 0x3f47ae14    # 0.78f

    mul-float v5, v5, v26

    add-float v9, v37, v5

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :cond_a39
    :goto_a39
    add-float v37, v37, v26

    add-float v37, v37, v24

    const/4 v5, 0x0

    .line 1069
    aput v37, v1, v5

    :goto_a40
    add-int/lit8 v6, v11, 0x1

    move-object/from16 v0, p2

    move-object v7, v1

    move v5, v6

    move/from16 v30, v14

    move/from16 v34, v25

    move-object/from16 v9, v38

    move/from16 v10, v39

    move/from16 v8, v40

    move/from16 v31, v43

    move/from16 v11, v44

    move/from16 v14, v46

    move-object/from16 v6, v47

    goto/16 :goto_49c

    .line 1072
    :cond_a5a
    sget-object v0, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41180000    # 9.5f

    invoke-static {v13, v2, v3, v0, v1}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v9, 0x44830000    # 1048.0f

    const/high16 v10, 0x43be0000    # 380.0f

    .line 1073
    const-string v7, "MelodyMusic \u00b7 \u672c\u673a\u542c\u6b4c\u8bb0\u5f55"

    const/high16 v8, 0x42000000    # 32.0f

    move-object v5, v12

    move-object v6, v13

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1074
    sget-object v0, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41180000    # 9.5f

    invoke-static {v13, v2, v3, v0, v1}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1075
    sget-object v0, Laurabuyfix/AuraPoster;->TPL_NAMES:[Ljava/lang/String;

    aget-object v7, v0, p3

    const/high16 v10, 0x43340000    # 180.0f

    const/high16 v8, 0x44130000    # 588.0f

    invoke-static/range {v5 .. v10}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    return-object v18

    nop

    :array_a86
    .array-data 4
        0x42e80000    # 116.0f
        0x42d80000    # 108.0f
        0x42880000    # 68.0f
        0x42880000    # 68.0f
        0x430a0000    # 138.0f
        0x42800000    # 64.0f
        0x42780000    # 62.0f
        0x42800000    # 64.0f
    .end array-data
.end method

.method private static buildPoster(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .registers 40

    .line 1080
    invoke-static/range {p0 .. p1}, Laurabuyfix/AuraPoster;->collectData(Landroid/content/Context;Ljava/lang/Object;)Laurabuyfix/AuraPoster$PosterData;

    move-result-object v0

    .line 1081
    invoke-static {}, Laurabuyfix/AuraPoster;->posterTemplateMode()I

    move-result v1

    .line 1082
    invoke-static {}, Laurabuyfix/AuraPoster;->readModules()[Z

    move-result-object v2

    const/4 v3, 0x3

    if-eq v1, v3, :cond_a43

    const/4 v4, 0x4

    if-eq v1, v4, :cond_a43

    .line 1083
    invoke-static {v2}, Laurabuyfix/AuraPoster;->allModulesDefault([Z)Z

    move-result v5

    if-nez v5, :cond_1a

    goto/16 :goto_a43

    .line 1086
    :cond_1a
    invoke-static/range {p0 .. p0}, Laurabuyfix/AuraPoster;->loadUserProfile(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 1088
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    if-eqz v2, :cond_2b

    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v2, v2, Laurabuyfix/AuraPoster$TopSong;->artwork:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/AuraPoster;->coverUrlOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2c

    :cond_2b
    const/4 v2, 0x0

    :goto_2c
    if-eqz v2, :cond_33

    .line 1089
    invoke-static {v2}, Laurabuyfix/AuraPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    .line 1090
    :goto_34
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    if-eqz v6, :cond_42

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget-object v6, v6, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-static {v6}, Laurabuyfix/AuraPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    move-object v12, v6

    goto :goto_43

    :cond_42
    const/4 v12, 0x0

    .line 1091
    :goto_43
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x0

    move v6, v14

    .line 1092
    :goto_4a
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_66

    .line 1093
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/AuraPoster$TopArtist;

    iget-object v7, v7, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-static {v7}, Laurabuyfix/AuraPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_4a

    :cond_66
    const/4 v15, 0x1

    .line 1095
    aget-object v6, v1, v15

    invoke-static {v6}, Laurabuyfix/AuraPoster;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v18

    .line 1097
    sget v6, Laurabuyfix/AuraPoster;->PW:I

    sget v7, Laurabuyfix/AuraPoster;->PH:I

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 1098
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1099
    invoke-static {}, Laurabuyfix/AuraPoster;->newPaint()Landroid/graphics/Paint;

    move-result-object v9

    .line 1102
    invoke-static {}, Laurabuyfix/AuraPoster;->posterTemplateMode()I

    move-result v8

    .line 1103
    iget v5, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    iget-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-static {v5, v3}, Laurabuyfix/AuraPoster;->posterThemeColors(ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-ne v8, v15, :cond_95

    .line 1104
    aget-object v5, v3, v4

    invoke-static {v5}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v5

    goto :goto_98

    :cond_95
    const v5, -0x90401

    .line 1105
    :goto_98
    invoke-virtual {v9}, Landroid/graphics/Paint;->reset()V

    const/high16 v16, 0x42b40000    # 90.0f

    const/high16 v17, 0x43be0000    # 380.0f

    const/high16 v25, 0x43e60000    # 460.0f

    const/high16 v26, 0x42a00000    # 80.0f

    const/high16 v27, 0x44020000    # 520.0f

    if-ne v8, v15, :cond_178

    .line 1107
    new-instance v4, Landroid/graphics/LinearGradient;

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v31

    int-to-float v15, v7

    aget-object v16, v3, v14

    .line 1108
    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v14

    const/16 v16, 0x1

    aget-object v19, v3, v16

    move-object/from16 v36, v11

    invoke-static/range {v19 .. v19}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v11

    const/16 v16, 0x2

    aget-object v19, v3, v16

    move-object/from16 v37, v13

    invoke-static/range {v19 .. v19}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v13

    filled-new-array {v14, v11, v13}, [I

    move-result-object v33

    const/4 v11, 0x3

    new-array v13, v11, [F

    fill-array-data v13, :array_a4c

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v28, v4

    move/from16 v32, v15

    move-object/from16 v34, v13

    invoke-direct/range {v28 .. v35}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1107
    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v4, v6

    int-to-float v6, v7

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v10

    move/from16 v22, v4

    move/from16 v23, v6

    move-object/from16 v24, v9

    .line 1110
    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v4, 0x0

    .line 1111
    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1112
    new-instance v4, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x43f00000    # 480.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v29

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v30

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v31

    const/4 v6, 0x3

    aget-object v7, v3, v6

    invoke-static {v7}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v6

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x4a000000    # 2097152.0f

    or-int v32, v6, v7

    const/16 v33, 0x0

    sget-object v34, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v28, v4

    invoke-direct/range {v28 .. v34}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v4, 0x43f00000    # 480.0f

    .line 1113
    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-virtual {v10, v4, v6, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1114
    new-instance v4, Landroid/graphics/RadialGradient;

    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v28

    invoke-static/range {v25 .. v25}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v29

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v30

    const/4 v6, 0x4

    aget-object v3, v3, v6

    invoke-static {v3}, Laurabuyfix/AuraPoster;->hexColor(Ljava/lang/String;)I

    move-result v3

    const v6, 0xffffff

    and-int/2addr v3, v6

    const/high16 v6, 0x30000000

    or-int v31, v3, v6

    const/16 v32, 0x0

    sget-object v33, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v27, v4

    invoke-direct/range {v27 .. v33}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1115
    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-static/range {v25 .. v25}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v10, v3, v4, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    .line 1116
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :goto_175
    move-object v4, v3

    goto/16 :goto_2d3

    :cond_178
    move-object/from16 v36, v11

    move-object/from16 v37, v13

    const/4 v4, 0x2

    if-ne v8, v4, :cond_229

    .line 1118
    new-instance v4, Landroid/graphics/LinearGradient;

    int-to-float v11, v6

    int-to-float v13, v7

    const v14, -0xe5e0ca

    const v15, -0xf6f5f0

    const v3, -0xefecdf

    filled-new-array {v3, v14, v15}, [I

    move-result-object v33

    const/4 v3, 0x3

    new-array v14, v3, [F

    fill-array-data v14, :array_a56

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v28, v4

    move/from16 v31, v11

    move/from16 v32, v13

    move-object/from16 v34, v14

    invoke-direct/range {v28 .. v35}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v3, v6

    int-to-float v4, v7

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v10

    move/from16 v22, v3

    move/from16 v23, v4

    move-object/from16 v24, v9

    .line 1121
    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    .line 1122
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1123
    new-instance v3, Landroid/graphics/RadialGradient;

    const/high16 v4, 0x43fa0000    # 500.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v29

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v30

    invoke-static/range {v25 .. v25}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v31

    const/16 v33, 0x0

    sget-object v34, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v32, 0x664fa8ff

    move-object/from16 v28, v3

    invoke-direct/range {v28 .. v34}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v3, 0x43fa0000    # 500.0f

    .line 1124
    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-static/range {v25 .. v25}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v10, v3, v4, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1125
    new-instance v3, Landroid/graphics/RadialGradient;

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v20

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v21

    const/high16 v4, 0x43dc0000    # 440.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const/16 v24, 0x0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v23, 0x555b7cf2

    move-object/from16 v19, v3

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1126
    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    const/high16 v6, 0x43dc0000    # 440.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v10, v3, v4, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    .line 1127
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_175

    .line 1129
    :cond_229
    new-instance v3, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x430c0000    # 140.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v31

    int-to-float v4, v7

    const v11, -0xe39c57

    const v13, -0xf5dbbb

    const v14, -0x913a0d

    const v15, -0xc26a2a

    filled-new-array {v14, v15, v11, v13}, [I

    move-result-object v33

    const/4 v11, 0x4

    new-array v13, v11, [F

    fill-array-data v13, :array_a60

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v28, v3

    move/from16 v32, v4

    move-object/from16 v34, v13

    invoke-direct/range {v28 .. v35}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v3, v6

    int-to-float v4, v7

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v10

    move/from16 v22, v3

    move/from16 v23, v4

    move-object/from16 v24, v9

    .line 1132
    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    .line 1133
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1134
    new-instance v3, Landroid/graphics/RadialGradient;

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v20

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v21

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const v24, 0xbaf0ff

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v23, 0x5ebaf0ff

    move-object/from16 v19, v3

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1135
    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-static/range {v27 .. v27}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v10, v3, v4, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1136
    new-instance v3, Landroid/graphics/RadialGradient;

    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v20

    const/high16 v4, 0x43d20000    # 420.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v21

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    const v24, 0x68d0ff

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v23, 0x3068d0ff

    move-object/from16 v19, v3

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1137
    invoke-static/range {v26 .. v26}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-static/range {v17 .. v17}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    invoke-virtual {v10, v3, v4, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v4, 0x0

    .line 1138
    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1142
    :goto_2d3
    new-instance v3, Ljava/util/Random;

    const-wide/32 v6, 0x31774

    invoke-direct {v3, v6, v7}, Ljava/util/Random;-><init>(J)V

    .line 1143
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v6, 0x0

    :goto_2e1
    const/16 v7, 0x37

    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v14, 0x3f800000    # 1.0f

    if-ge v6, v7, :cond_320

    .line 1145
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v7

    const/high16 v11, 0x44180000    # 608.0f

    mul-float/2addr v7, v11

    .line 1146
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v11

    const/high16 v15, 0x447f0000    # 1020.0f

    mul-float/2addr v11, v15

    .line 1147
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v15

    mul-float/2addr v15, v13

    add-float/2addr v15, v14

    const/16 v13, 0x50

    .line 1148
    invoke-virtual {v3, v13}, Ljava/util/Random;->nextInt(I)I

    move-result v13

    add-int/lit8 v13, v13, 0x28

    shl-int/lit8 v13, v13, 0x18

    const v14, 0xffffff

    or-int/2addr v13, v14

    invoke-virtual {v9, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1149
    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-static {v11}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    invoke-static {v15}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v13

    invoke-virtual {v10, v7, v11, v13, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2e1

    :cond_320
    const/high16 v21, 0x41c00000    # 24.0f

    const/4 v3, 0x0

    .line 1153
    aget-object v22, v1, v3

    const/high16 v19, 0x42680000    # 58.0f

    const/high16 v20, 0x42480000    # 50.0f

    move-object/from16 v16, v10

    move-object/from16 v17, v9

    invoke-static/range {v16 .. v22}, Laurabuyfix/AuraPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 1154
    sget-object v3, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41a80000    # 21.0f

    const/4 v15, -0x1

    invoke-static {v9, v7, v15, v3, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x40200000    # 2.5f

    .line 1155
    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-static {v14}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const v7, 0x330b2b52

    const/4 v11, 0x0

    invoke-virtual {v9, v3, v11, v6, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/4 v3, 0x0

    .line 1156
    aget-object v21, v1, v3

    const/high16 v23, 0x423c0000    # 47.0f

    const/high16 v24, 0x43a00000    # 320.0f

    const/high16 v22, 0x42c00000    # 96.0f

    move-object/from16 v19, v10

    move-object/from16 v20, v9

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1157
    invoke-virtual {v9, v11, v11, v11, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1158
    sget-object v1, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41400000    # 12.0f

    const v6, -0x47000001

    invoke-static {v9, v7, v6, v1, v3}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v23, 0x428c0000    # 70.0f

    const/high16 v24, 0x43aa0000    # 340.0f

    .line 1159
    const-string v21, "MelodyMusic \u00b7 \u542c\u6b4c\u62a5\u544a"

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1161
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v3, 0x44000000    # 512.0f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v6, 0x420c0000    # 35.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v16, 0x44100000    # 576.0f

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    const/high16 v16, 0x42860000    # 67.0f

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v14

    invoke-direct {v1, v3, v6, v4, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1162
    invoke-virtual {v9}, Landroid/graphics/Paint;->reset()V

    const/4 v3, 0x1

    .line 1163
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v3, 0x38ffffff

    .line 1164
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 1165
    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-virtual {v10, v1, v3, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1166
    sget-object v3, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v9, v14, v15, v3, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1167
    iget-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v4, 0x424c0000    # 51.0f

    invoke-static {v9, v4}, Laurabuyfix/AuraPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v4

    invoke-virtual {v10, v3, v1, v4, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1170
    sget-object v1, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v4, -0x3d000001    # -127.99999f

    invoke-static {v9, v7, v4, v1, v3}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v1, 0x3e3851ec    # 0.18f

    .line 1171
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1172
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->eyebrow:Ljava/lang/String;

    const/high16 v3, 0x42000000    # 32.0f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v4, 0x42d60000    # 107.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-virtual {v10, v1, v3, v4, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1173
    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1175
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_3fb

    const/4 v1, 0x1

    if-ne v8, v1, :cond_3f7

    const/16 v3, 0x68

    goto :goto_3f9

    :cond_3f7
    const/16 v3, 0x74

    :goto_3f9
    int-to-float v3, v3

    goto :goto_404

    :cond_3fb
    const/4 v1, 0x1

    if-ne v8, v1, :cond_401

    const/16 v1, 0x90

    goto :goto_403

    :cond_401
    const/16 v1, 0x9c

    :goto_403
    int-to-float v3, v1

    .line 1176
    :goto_404
    sget-object v1, Laurabuyfix/AuraPoster;->TF_BLACK:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v9, v3, v5, v1, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 1177
    invoke-static {v1}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v1

    const/high16 v3, 0x40200000    # 2.5f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const v4, 0x2e0b2b52

    invoke-virtual {v9, v1, v11, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1178
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->bigText:Ljava/lang/String;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    const/high16 v4, 0x43800000    # 256.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-virtual {v10, v1, v3, v4, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    .line 1179
    invoke-virtual {v9, v11, v11, v11, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1181
    sget-object v1, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v9, v4, v15, v1, v3}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1182
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->subTitle:Ljava/lang/String;

    const/high16 v23, 0x439e0000    # 316.0f

    const/high16 v24, 0x43be0000    # 380.0f

    const/high16 v22, 0x42000000    # 32.0f

    move-object/from16 v19, v10

    move-object/from16 v20, v9

    move-object/from16 v21, v1

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1183
    sget-object v1, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x29000001

    invoke-static {v9, v4, v5, v1, v3}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1184
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->dateRight:Ljava/lang/String;

    const/high16 v24, 0x432a0000    # 170.0f

    const/high16 v22, 0x44100000    # 576.0f

    move-object/from16 v21, v1

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const v24, 0x44288000    # 674.0f

    const/high16 v25, 0x41d00000    # 26.0f

    const/high16 v21, 0x41f00000    # 30.0f

    const/high16 v22, 0x43a80000    # 336.0f

    const v23, 0x44108000    # 578.0f

    .line 1187
    invoke-static/range {v19 .. v25}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 1188
    sget-object v1, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41300000    # 11.0f

    const v6, -0x38000001

    invoke-static {v9, v5, v6, v1, v3}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v1, 0x3e19999a    # 0.15f

    .line 1189
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1190
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "MUSIC PERSONA \u00b7 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Laurabuyfix/AuraPoster$PosterData;->pillText:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const v8, 0x43b98000    # 371.0f

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    invoke-virtual {v10, v1, v6, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1191
    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1193
    sget-object v1, Laurabuyfix/AuraPoster;->TF_BLACK:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {v9, v8, v15, v1, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1194
    iget-object v1, v0, Laurabuyfix/AuraPoster$PosterData;->personaCode:Ljava/lang/String;

    .line 1195
    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v8, 0x43d80000    # 432.0f

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    invoke-virtual {v10, v1, v6, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1196
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v13

    .line 1199
    sget-object v6, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v11, 0x41a80000    # 21.0f

    invoke-static {v9, v11, v15, v6, v8}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1200
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\u00b7 "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Laurabuyfix/AuraPoster$PosterData;->personaTitle:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_4dd
    add-float v8, v1, v4

    .line 1201
    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v18

    div-float v18, v18, v13

    add-float v8, v8, v18

    const/high16 v18, 0x43bd0000    # 378.0f

    cmpl-float v8, v8, v18

    if-lez v8, :cond_500

    const/high16 v8, 0x41700000    # 15.0f

    cmpl-float v8, v11, v8

    if-lez v8, :cond_500

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v11, v8

    .line 1203
    sget-object v8, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v13, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-static {v9, v11, v15, v8, v13}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v13, 0x40000000    # 2.0f

    goto :goto_4dd

    :cond_500
    add-float/2addr v1, v3

    add-float/2addr v1, v7

    .line 1205
    invoke-static {v1}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v1

    const/high16 v3, 0x43d60000    # 428.0f

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-virtual {v10, v6, v1, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x43ce0000    # 412.0f

    const/high16 v3, 0x42780000    # 62.0f

    const v8, 0x43f88000    # 497.0f

    move-object v6, v10

    move v13, v7

    move-object v7, v9

    move-object v11, v9

    move v9, v1

    move-object v1, v10

    move v10, v3

    move-object v13, v11

    move-object/from16 v3, v36

    move-object v11, v2

    .line 1208
    invoke-static/range {v6 .. v11}, Laurabuyfix/AuraPoster;->drawVinyl(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFLandroid/graphics/Bitmap;)V

    .line 1210
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v8, -0x23000001

    invoke-static {v13, v14, v8, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1211
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->personaDesc:Ljava/lang/String;

    const/high16 v23, 0x43e80000    # 464.0f

    const/high16 v24, 0x43bd0000    # 378.0f

    const/high16 v22, 0x42400000    # 48.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    move-object/from16 v21, v6

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/4 v6, 0x3

    .line 1214
    new-array v7, v6, [F

    fill-array-data v7, :array_a6c

    const/4 v8, 0x0

    :goto_546
    if-ge v8, v6, :cond_5c9

    .line 1217
    new-instance v6, Landroid/graphics/RectF;

    aget v9, v7, v8

    invoke-static {v9}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    const/high16 v10, 0x43f50000    # 490.0f

    invoke-static {v10}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    aget v11, v7, v8

    const v19, 0x4322999a    # 162.6f

    add-float v11, v11, v19

    invoke-static {v11}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    const v19, 0x44018000    # 518.0f

    invoke-static/range {v19 .. v19}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v14

    invoke-direct {v6, v9, v10, v11, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1218
    invoke-virtual {v13}, Landroid/graphics/Paint;->reset()V

    const/4 v9, 0x1

    .line 1219
    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v9, 0x34ffffff

    .line 1220
    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1221
    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    invoke-virtual {v1, v6, v9, v10, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v9, 0x3f19999a    # 0.6f

    .line 1222
    invoke-static {v9}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1223
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v9, 0x3dffffff    # 0.12499999f

    .line 1224
    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1225
    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    invoke-virtual {v1, v6, v9, v10, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1226
    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1227
    sget-object v9, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/high16 v11, 0x41380000    # 11.5f

    invoke-static {v13, v11, v15, v9, v10}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1228
    iget-object v9, v0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    aget-object v9, v9, v8

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    const/high16 v10, 0x43fc0000    # 504.0f

    invoke-static {v13, v10}, Laurabuyfix/AuraPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v10

    invoke-virtual {v1, v9, v6, v10, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    const/4 v6, 0x3

    const/high16 v14, 0x41500000    # 13.0f

    goto/16 :goto_546

    .line 1232
    :cond_5c9
    new-instance v6, Landroid/graphics/RectF;

    const/high16 v14, 0x42380000    # 46.0f

    invoke-static {v14}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    const/high16 v8, 0x44050000    # 532.0f

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    const v9, 0x440c8000    # 562.0f

    invoke-static {v9}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    const/high16 v10, 0x44250000    # 660.0f

    invoke-static {v10}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1233
    invoke-virtual {v13}, Landroid/graphics/Paint;->reset()V

    const/4 v7, 0x1

    .line 1234
    invoke-virtual {v13, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v8, 0x22ffffff

    .line 1235
    invoke-virtual {v13, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v8, 0x41900000    # 18.0f

    .line 1236
    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-static {v9}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-virtual {v1, v6, v8, v9, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1238
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    if-ne v8, v7, :cond_60f

    const-string v7, "\u4eca\u65e5"

    goto :goto_619

    :cond_60f
    iget v7, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_617

    const-string v7, "\u8fd17\u5929"

    goto :goto_619

    :cond_617
    const-string v7, "\u5e74\u5ea6"

    :goto_619
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u6d3b\u8dc3\u65f6\u523b"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1239
    const-string v7, "\u64ad\u653e\u6b21\u6570"

    const-string v8, "\u6b4c\u66f2\u6570\u91cf"

    const-string v9, "\u542c\u6b4c\u65f6\u957f"

    filled-new-array {v9, v7, v8, v6}, [Ljava/lang/String;

    move-result-object v6

    .line 1240
    iget-wide v7, v0, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    .line 1241
    invoke-static {v7, v8}, Laurabuyfix/AuraPoster;->durationZh(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, v0, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " \u6b21"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v0, Laurabuyfix/AuraPoster$PosterData;->uniqueSongs:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u9996"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Laurabuyfix/AuraPoster$PosterData;->activeTime:Ljava/lang/String;

    filled-new-array {v7, v8, v9, v10}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    .line 1246
    new-array v9, v8, [F

    fill-array-data v9, :array_a76

    new-array v10, v8, [F

    fill-array-data v10, :array_a80

    new-array v11, v8, [F

    fill-array-data v11, :array_a8a

    new-array v4, v8, [F

    fill-array-data v4, :array_a94

    filled-new-array {v9, v10, v11, v4}, [[F

    move-result-object v4

    const/4 v8, 0x0

    :goto_67b
    const/4 v9, 0x4

    if-ge v8, v9, :cond_6b5

    .line 1250
    sget-object v10, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v11, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v9, -0x40000001    # -1.9999999f

    invoke-static {v13, v5, v9, v10, v11}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1251
    aget-object v21, v6, v8

    aget-object v9, v4, v8

    const/4 v10, 0x0

    aget v22, v9, v10

    const/4 v10, 0x1

    aget v23, v9, v10

    const/high16 v24, 0x436b0000    # 235.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1252
    sget-object v9, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v11, 0x41980000    # 19.0f

    invoke-static {v13, v11, v15, v9, v10}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1253
    aget-object v21, v7, v8

    aget-object v9, v4, v8

    const/16 v28, 0x0

    aget v22, v9, v28

    const/4 v10, 0x2

    aget v23, v9, v10

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_67b

    :cond_6b5
    const/16 v28, 0x0

    .line 1257
    iget v4, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    const/4 v6, 0x1

    if-ne v4, v6, :cond_6bf

    const-string v4, "\u4eca\u65e5"

    goto :goto_6c9

    :cond_6bf
    iget v4, v0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    const/4 v6, 0x2

    if-ne v4, v6, :cond_6c7

    const-string v4, "\u672c\u5468"

    goto :goto_6c9

    :cond_6c7
    const-string v4, "\u4eca\u5e74"

    :goto_6c9
    const/high16 v24, 0x444b0000    # 812.0f

    const/high16 v25, 0x41b00000    # 22.0f

    const/high16 v21, 0x41f00000    # 30.0f

    const v22, 0x442c8000    # 690.0f

    const v23, 0x43978000    # 303.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    .line 1258
    invoke-static/range {v19 .. v25}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 1259
    sget-object v6, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v8, -0x3b000001    # -2047.9999f

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v13, v9, v8, v6, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1260
    const-string v6, "\u6700\u5e38\u542c"

    invoke-virtual {v4, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const v23, 0x4432c000    # 715.0f

    const/high16 v24, 0x43660000    # 230.0f

    const/high16 v22, 0x42380000    # 46.0f

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1262
    new-instance v9, Landroid/graphics/RectF;

    invoke-static {v14}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const v7, 0x44358000    # 726.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    const/high16 v8, 0x42c80000    # 100.0f

    invoke-static {v8}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v8

    const/high16 v10, 0x44430000    # 780.0f

    invoke-static {v10}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    invoke-direct {v9, v6, v7, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1263
    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    if-eqz v6, :cond_71d

    iget-object v6, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v6, v6, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    goto :goto_71f

    :cond_71d
    const-string v6, "\u266a"

    :goto_71f
    move-object v11, v6

    const/high16 v10, 0x41400000    # 12.0f

    move-object v6, v1

    move-object v7, v13

    move-object v8, v2

    .line 1262
    invoke-static/range {v6 .. v11}, Laurabuyfix/AuraPoster;->drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V

    .line 1264
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    if-eqz v2, :cond_75f

    .line 1265
    sget-object v2, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v7, 0x41680000    # 14.5f

    invoke-static {v13, v7, v15, v2, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1266
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v2, v2, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    const v23, 0x443b8000    # 750.0f

    const/high16 v24, 0x43300000    # 176.0f

    const/high16 v22, 0x42de0000    # 111.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    move-object/from16 v21, v2

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1267
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v7, -0x41000001    # -0.49999997f

    invoke-static {v13, v5, v7, v2, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1268
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;

    iget-object v2, v2, Laurabuyfix/AuraPoster$TopSong;->artist:Ljava/lang/String;

    const/high16 v23, 0x44410000    # 772.0f

    move-object/from16 v21, v2

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_77b

    .line 1270
    :cond_75f
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v7, -0x33000001    # -1.3421772E8f

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v13, v8, v7, v2, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v23, 0x443d8000    # 758.0f

    const/high16 v24, 0x43300000    # 176.0f

    .line 1271
    const-string v21, "\u6682\u65e0\u6b4c\u66f2\u8bb0\u5f55"

    const/high16 v22, 0x42de0000    # 111.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :goto_77b
    const/high16 v24, 0x444b0000    # 812.0f

    const/high16 v25, 0x41b00000    # 22.0f

    const v21, 0x439e8000    # 317.0f

    const v22, 0x442c8000    # 690.0f

    const v23, 0x44108000    # 578.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    .line 1274
    invoke-static/range {v19 .. v25}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 1275
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v7, -0x3b000001    # -2047.9999f

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v13, v8, v7, v2, v6}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1276
    const-string v2, "\u6b4c\u624b"

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const v23, 0x4432c000    # 715.0f

    const/high16 v24, 0x43610000    # 225.0f

    const/high16 v22, 0x43a70000    # 334.0f

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1278
    new-instance v10, Landroid/graphics/RectF;

    const/high16 v2, 0x43a70000    # 334.0f

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    const v4, 0x44358000    # 726.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    const/high16 v6, 0x43c20000    # 388.0f

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x44430000    # 780.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    invoke-direct {v10, v2, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1279
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    if-eqz v2, :cond_7d2

    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget-object v2, v2, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    goto :goto_7d4

    :cond_7d2
    const-string v2, "\u97f3"

    :goto_7d4
    const/high16 v11, 0x41400000    # 12.0f

    move-object v7, v1

    move-object v8, v13

    move-object v9, v12

    move-object v12, v2

    .line 1278
    invoke-static/range {v7 .. v12}, Laurabuyfix/AuraPoster;->drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V

    .line 1280
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    if-eqz v2, :cond_830

    .line 1281
    sget-object v2, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41680000    # 14.5f

    invoke-static {v13, v6, v15, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1282
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget-object v2, v2, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    const v23, 0x443b8000    # 750.0f

    const/high16 v24, 0x43240000    # 164.0f

    const/high16 v22, 0x43c70000    # 398.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    move-object/from16 v21, v2

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1283
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41280000    # 10.5f

    const v7, -0x3d000001    # -127.99999f

    invoke-static {v13, v6, v7, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1284
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget v4, v4, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6b21\u64ad\u653e \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    iget v4, v4, Laurabuyfix/AuraPoster$TopArtist;->seconds:I

    invoke-static {v4}, Laurabuyfix/AuraPoster;->compactDur(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    const/high16 v23, 0x44410000    # 772.0f

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    goto :goto_84c

    .line 1286
    :cond_830
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v6, -0x33000001    # -1.3421772E8f

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v13, v7, v6, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v23, 0x443d8000    # 758.0f

    const/high16 v24, 0x43240000    # 164.0f

    .line 1287
    const-string v21, "\u6682\u65e0\u6b4c\u624b\u8bb0\u5f55"

    const/high16 v22, 0x43c70000    # 398.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    :goto_84c
    const v24, 0x447e8000    # 1018.0f

    const/high16 v25, 0x41c00000    # 24.0f

    const/high16 v21, 0x41f00000    # 30.0f

    const/high16 v22, 0x444f0000    # 828.0f

    const v23, 0x44108000    # 578.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    .line 1291
    invoke-static/range {v19 .. v25}, Laurabuyfix/AuraPoster;->drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V

    .line 1292
    sget-object v2, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41580000    # 13.5f

    const v7, -0x19000001

    invoke-static {v13, v6, v7, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1293
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Laurabuyfix/AuraPoster$PosterData;->topListTag:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u6700\u7231\u6b4c\u624b\u699c"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    const/high16 v23, 0x44560000    # 856.0f

    const/high16 v24, 0x43c30000    # 390.0f

    const/high16 v22, 0x42380000    # 46.0f

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1294
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const v6, -0x47000001

    invoke-static {v13, v5, v6, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const v2, 0x3df5c28f    # 0.12f

    .line 1295
    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v2, 0x440c0000    # 560.0f

    .line 1296
    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    const/high16 v4, 0x44560000    # 856.0f

    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    const-string v6, "TOP 3"

    invoke-virtual {v1, v6, v2, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 1297
    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1299
    iget-object v2, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8d4

    .line 1300
    sget-object v0, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v4, -0x4f000001

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v13, v6, v4, v0, v2}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x43980000    # 304.0f

    .line 1301
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    const v2, 0x44674000    # 925.0f

    invoke-static {v13, v2}, Laurabuyfix/AuraPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result v2

    const-string v4, "\u591a\u64ad\u653e\u51e0\u9996\u6b4c\uff0c\u8fd9\u91cc\u4f1a\u51fa\u73b0\u4f60\u7684\u631a\u7231\u6b4c\u624b\u699c"

    invoke-virtual {v1, v4, v0, v2, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_9e2

    :cond_8d4
    move/from16 v2, v28

    :goto_8d6
    const/4 v4, 0x3

    if-ge v2, v4, :cond_9e2

    mul-int/lit8 v6, v2, 0x27

    add-int/lit16 v6, v6, 0x380

    int-to-float v6, v6

    .line 1305
    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v2, v7, :cond_8ef

    iget-object v7, v0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/AuraPoster$TopArtist;

    goto :goto_8f0

    :cond_8ef
    const/4 v7, 0x0

    .line 1306
    :goto_8f0
    invoke-virtual/range {v37 .. v37}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v2, v8, :cond_901

    move-object/from16 v8, v37

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Bitmap;

    move-object/from16 v21, v9

    goto :goto_905

    :cond_901
    move-object/from16 v8, v37

    const/16 v21, 0x0

    :goto_905
    if-nez v2, :cond_909

    move v9, v15

    goto :goto_90c

    :cond_909
    const v9, -0x3b000001    # -2047.9999f

    .line 1308
    :goto_90c
    sget-object v10, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v11, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v13, v12, v9, v10, v11}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1309
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "0"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v10, v2, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v14}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    const/high16 v12, 0x40a00000    # 5.0f

    add-float/2addr v12, v6

    invoke-static {v12}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-virtual {v1, v9, v11, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v7, :cond_98e

    const/high16 v24, 0x41700000    # 15.0f

    .line 1312
    iget-object v4, v7, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    const/high16 v22, 0x42ba0000    # 93.0f

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    move/from16 v23, v6

    move-object/from16 v25, v4

    invoke-static/range {v19 .. v25}, Laurabuyfix/AuraPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 1313
    sget-object v4, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v11, 0x41580000    # 13.5f

    invoke-static {v13, v11, v15, v4, v9}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1314
    iget-object v4, v7, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    const/high16 v22, 0x42f00000    # 120.0f

    const v24, 0x43848000    # 265.0f

    move-object/from16 v21, v4

    move/from16 v23, v12

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 1315
    sget-object v4, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const v11, -0x37000001

    invoke-static {v13, v5, v11, v4, v9}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1316
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, v7, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " \u6b21 \u00b7 "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v7, Laurabuyfix/AuraPoster$TopArtist;->seconds:I

    invoke-static {v7}, Laurabuyfix/AuraPoster;->compactDur(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    const/high16 v22, 0x440c0000    # 560.0f

    const/high16 v24, 0x43340000    # 180.0f

    invoke-static/range {v19 .. v24}, Laurabuyfix/AuraPoster;->drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    const/4 v4, 0x2

    const/high16 v11, 0x41500000    # 13.0f

    goto :goto_9aa

    .line 1318
    :cond_98e
    sget-object v4, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v9, -0x7f000001

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {v13, v11, v9, v4, v7}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v4, 0x42f00000    # 120.0f

    .line 1319
    invoke-static {v4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v4

    invoke-static {v12}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v7

    const-string v9, "\u2014"

    invoke-virtual {v1, v9, v4, v7, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v4, 0x2

    :goto_9aa
    if-ge v2, v4, :cond_9da

    .line 1323
    invoke-virtual {v13}, Landroid/graphics/Paint;->reset()V

    const/4 v2, 0x1

    .line 1324
    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v7, 0x20ffffff

    .line 1325
    invoke-virtual {v13, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1326
    invoke-static {v14}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v20

    const/high16 v7, 0x41a00000    # 20.0f

    add-float/2addr v6, v7

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v21

    const/high16 v7, 0x440c0000    # 560.0f

    invoke-static {v7}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v22

    invoke-static {v6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v23, v6, v7

    move-object/from16 v19, v1

    move-object/from16 v24, v13

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_9dd

    :cond_9da
    const/4 v2, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    :goto_9dd
    move-object/from16 v37, v8

    move v2, v10

    goto/16 :goto_8d6

    .line 1332
    :cond_9e2
    :goto_9e2
    sget-object v0, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v4, -0x17000001

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v13, v6, v4, v0, v2}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42000000    # 32.0f

    .line 1334
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    const/high16 v2, 0x44830000    # 1048.0f

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    const-string v4, "MelodyMusic"

    invoke-virtual {v1, v4, v0, v2, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1335
    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 1336
    sget-object v2, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const v6, -0x55000001

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v13, v7, v6, v2, v4}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v2, 0x42000000    # 32.0f

    add-float/2addr v0, v2

    const/high16 v2, 0x40c00000    # 6.0f

    add-float/2addr v0, v2

    .line 1337
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    const/high16 v2, 0x44830000    # 1048.0f

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    const-string v4, "\u00b7 \u542c\u6b4c\u56de\u987e"

    invoke-virtual {v1, v4, v0, v2, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1338
    sget-object v0, Laurabuyfix/AuraPoster;->TF_REG:Landroid/graphics/Typeface;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const v4, -0x57000001

    invoke-static {v13, v5, v4, v0, v2}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x44100000    # 576.0f

    .line 1339
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    const/high16 v2, 0x44830000    # 1048.0f

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    const-string v4, "\u672c\u673a\u542c\u6b4c\u8bb0\u5f55 \u00b7 \u5168\u97f3\u6e90\u805a\u5408"

    invoke-virtual {v1, v4, v0, v2, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v3

    :cond_a43
    :goto_a43
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    .line 1084
    invoke-static {v3, v4, v0, v1, v2}, Laurabuyfix/AuraPoster;->buildModularPoster(Landroid/content/Context;Ljava/lang/Object;Laurabuyfix/AuraPoster$PosterData;I[Z)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :array_a4c
    .array-data 4
        0x0
        0x3eeb851f    # 0.46f
        0x3f800000    # 1.0f
    .end array-data

    :array_a56
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_a60
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f28f5c3    # 0.66f
        0x3f800000    # 1.0f
    .end array-data

    :array_a6c
    .array-data 4
        0x42400000    # 48.0f
        0x435eb333    # 222.7f
        0x43c6b333    # 397.4f
    .end array-data

    :array_a76
    .array-data 4
        0x42800000    # 64.0f
        0x440b4000    # 557.0f
        0x44118000    # 582.0f
    .end array-data

    :array_a80
    .array-data 4
        0x43980000    # 304.0f
        0x440b4000    # 557.0f
        0x44118000    # 582.0f
    .end array-data

    :array_a8a
    .array-data 4
        0x42800000    # 64.0f
        0x44194000    # 613.0f
        0x441fc000    # 639.0f
    .end array-data

    :array_a94
    .array-data 4
        0x43980000    # 304.0f
        0x44194000    # 613.0f
        0x441fc000    # 639.0f
    .end array-data
.end method

.method private static centerBaseline(Landroid/graphics/Paint;F)F
    .registers 3

    .line 788
    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    .line 789
    invoke-static {p1}, Laurabuyfix/AuraPoster;->R(F)F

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
    .registers 6

    .line 847
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-lez v0, :cond_40

    if-lez p0, :cond_40

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-lez v2, :cond_40

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_16

    goto :goto_40

    :cond_16
    int-to-float v1, v0

    div-float v1, p1, v1

    int-to-float v2, p0

    div-float v2, p2, v2

    .line 849
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, v1

    .line 850
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-float/2addr p2, v1

    .line 851
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    sub-int/2addr v0, p1

    .line 852
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p0, p2

    div-int/lit8 p0, p0, 0x2

    .line 853
    new-instance v1, Landroid/graphics/Rect;

    add-int/2addr p1, v0

    add-int/2addr p2, p0

    invoke-direct {v1, v0, p0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1

    .line 848
    :cond_40
    :goto_40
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
    .registers 3

    if-ge p0, p1, :cond_4

    move p0, p1

    goto :goto_7

    :cond_4
    if-le p0, p2, :cond_7

    move p0, p2

    :cond_7
    :goto_7
    return p0
.end method

.method private static collectData(Landroid/content/Context;Ljava/lang/Object;)Laurabuyfix/AuraPoster$PosterData;
    .registers 18

    move-object/from16 v0, p1

    .line 338
    const-string v1, "seconds"

    const-string v2, "plays"

    const-string v3, "rangeMode"

    new-instance v4, Laurabuyfix/AuraPoster$PosterData;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Laurabuyfix/AuraPoster$PosterData;-><init>(Laurabuyfix/AuraPoster$1;)V

    const/4 v6, 0x3

    .line 341
    :try_start_f
    invoke-static {v0, v3}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 342
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_1e

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1e

    goto :goto_1f

    :catchall_1e
    :cond_1e
    move v7, v6

    .line 344
    :goto_1f
    iput v7, v4, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    .line 347
    :try_start_21
    const-string v8, "lastStats"

    invoke-static {v0, v8}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_28

    goto :goto_29

    :catchall_28
    move-object v0, v5

    .line 350
    :goto_29
    :try_start_29
    const-string v8, "aurabuyfix.ReportData"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8
    :try_end_2f
    .catchall {:try_start_29 .. :try_end_2f} :catchall_30

    goto :goto_31

    :catchall_30
    move-object v8, v5

    :goto_31
    if-nez v0, :cond_53

    if-eqz v8, :cond_53

    .line 355
    :try_start_35
    const-string v9, "compute"

    const-class v10, Landroid/content/Context;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v10, v11}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 356
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v5, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_53
    .catchall {:try_start_35 .. :try_end_53} :catchall_53

    :catchall_53
    :cond_53
    const/4 v9, -0x1

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    if-eqz v0, :cond_1ae

    .line 361
    const-string v13, "totalPlays"

    invoke-static {v0, v13, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v13

    iput v13, v4, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    .line 362
    const-string v13, "totalSeconds"

    invoke-static {v0, v13, v10, v11}, Laurabuyfix/AuraPoster;->longField(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v4, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    .line 363
    const-string v13, "uniqueSongs"

    invoke-static {v0, v13, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v13

    iput v13, v4, Laurabuyfix/AuraPoster$PosterData;->uniqueSongs:I

    .line 364
    const-string v13, "peakSlot"

    invoke-static {v0, v13, v9}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v13

    iput v13, v4, Laurabuyfix/AuraPoster$PosterData;->peakSlot:I

    .line 365
    const-string v13, "topGenreLabel"

    const-string v14, ""

    invoke-static {v0, v13, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v4, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    .line 367
    invoke-static {v0, v3, v7}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 368
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iput v3, v4, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    .line 371
    :try_start_93
    const-string v3, "genres"

    invoke-static {v0, v3}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 372
    instance-of v7, v3, Ljava/util/List;

    if-eqz v7, :cond_d7

    .line 373
    check-cast v3, Ljava/util/List;

    .line 374
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_a3
    :goto_a3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_d1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 375
    instance-of v15, v13, [Ljava/lang/String;

    if-eqz v15, :cond_a3

    .line 376
    check-cast v13, [Ljava/lang/String;

    .line 377
    array-length v15, v13

    if-lez v15, :cond_a3

    aget-object v15, v13, v12

    if-eqz v15, :cond_a3

    invoke-static {v15}, Laurabuyfix/AuraPoster;->isOther(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a3

    .line 378
    aget-object v13, v13, v12

    const-string v15, "\u6d41\u884c"

    invoke-virtual {v13, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    if-gez v13, :cond_a3

    iget v13, v4, Laurabuyfix/AuraPoster$PosterData;->nonPopGenreCount:I

    add-int/lit8 v13, v13, 0x1

    iput v13, v4, Laurabuyfix/AuraPoster$PosterData;->nonPopGenreCount:I

    goto :goto_a3

    .line 382
    :cond_d1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iput v3, v4, Laurabuyfix/AuraPoster$PosterData;->genreCount:I
    :try_end_d7
    .catchall {:try_start_93 .. :try_end_d7} :catchall_d7

    .line 387
    :catchall_d7
    :cond_d7
    :try_start_d7
    const-string v3, "words"

    invoke-static {v0, v3}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 388
    instance-of v7, v3, Ljava/util/List;

    if-eqz v7, :cond_e9

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iput v3, v4, Laurabuyfix/AuraPoster$PosterData;->wordsCount:I
    :try_end_e9
    .catchall {:try_start_d7 .. :try_end_e9} :catchall_e9

    .line 392
    :catchall_e9
    :cond_e9
    :try_start_e9
    const-string v3, "topSongs"

    invoke-static {v0, v3}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 393
    instance-of v7, v3, Ljava/util/List;

    if-eqz v7, :cond_12d

    move-object v7, v3

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_12d

    .line 394
    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 395
    new-instance v7, Laurabuyfix/AuraPoster$TopSong;

    invoke-direct {v7, v5}, Laurabuyfix/AuraPoster$TopSong;-><init>(Laurabuyfix/AuraPoster$1;)V

    .line 396
    const-string v13, "title"

    invoke-static {v3, v13, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v7, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    .line 397
    const-string v13, "artist"

    invoke-static {v3, v13, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v7, Laurabuyfix/AuraPoster$TopSong;->artist:Ljava/lang/String;

    .line 398
    const-string v13, "artwork"

    invoke-static {v3, v13, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v7, Laurabuyfix/AuraPoster$TopSong;->artwork:Ljava/lang/String;

    .line 399
    invoke-static {v3, v2, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v13

    iput v13, v7, Laurabuyfix/AuraPoster$TopSong;->plays:I

    .line 400
    invoke-static {v3, v1, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v3

    iput v3, v7, Laurabuyfix/AuraPoster$TopSong;->seconds:I

    .line 401
    iput-object v7, v4, Laurabuyfix/AuraPoster$PosterData;->topSong:Laurabuyfix/AuraPoster$TopSong;
    :try_end_12d
    .catchall {:try_start_e9 .. :try_end_12d} :catchall_12d

    .line 406
    :catchall_12d
    :cond_12d
    :try_start_12d
    const-string v3, "artists"

    invoke-static {v0, v3}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 407
    instance-of v7, v3, Ljava/util/List;

    if-eqz v7, :cond_1ae

    .line 408
    check-cast v3, Ljava/util/List;

    move v7, v12

    .line 409
    :goto_13a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v13

    if-ge v7, v13, :cond_1ae

    if-ge v7, v6, :cond_1ae

    .line 410
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 411
    new-instance v15, Laurabuyfix/AuraPoster$TopArtist;

    invoke-direct {v15, v5}, Laurabuyfix/AuraPoster$TopArtist;-><init>(Laurabuyfix/AuraPoster$1;)V

    .line 412
    const-string v6, "name"

    invoke-static {v13, v6, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    .line 413
    const-string v6, "avatarUrl"

    invoke-static {v13, v6, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    .line 414
    const-string v6, "mid"

    invoke-static {v13, v6, v14}, Laurabuyfix/AuraPoster;->strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->mid:Ljava/lang/String;

    .line 415
    invoke-static {v13, v2, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v6

    iput v6, v15, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    .line 416
    invoke-static {v13, v1, v12}, Laurabuyfix/AuraPoster;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v6

    iput v6, v15, Laurabuyfix/AuraPoster$TopArtist;->seconds:I

    .line 417
    iget-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    if-eqz v6, :cond_17b

    iget-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1a1

    .line 418
    :cond_17b
    iget-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->mid:Ljava/lang/String;

    if-eqz v6, :cond_1a1

    iget-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->mid:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1a1

    .line 419
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "https://y.qq.com/music/photo_new/T001R300x300M000"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v15, Laurabuyfix/AuraPoster$TopArtist;->mid:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".jpg"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    :cond_1a1
    if-nez v7, :cond_1a5

    .line 422
    iput-object v15, v4, Laurabuyfix/AuraPoster$PosterData;->topArtist:Laurabuyfix/AuraPoster$TopArtist;

    .line 423
    :cond_1a5
    iget-object v6, v4, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1aa
    .catchall {:try_start_12d .. :try_end_1aa} :catchall_1ae

    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x3

    goto :goto_13a

    :catchall_1ae
    :cond_1ae
    if-eqz v8, :cond_1d2

    .line 431
    :try_start_1b0
    const-string v1, "rangeLabel"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 432
    iget v2, v4, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1d2

    .line 433
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Laurabuyfix/AuraPoster$PosterData;->rangeLabel:Ljava/lang/String;
    :try_end_1d2
    .catchall {:try_start_1b0 .. :try_end_1d2} :catchall_1d2

    :catchall_1d2
    :cond_1d2
    if-eqz v0, :cond_1f5

    .line 440
    :try_start_1d4
    const-string v1, "slotCounts"

    invoke-static {v0, v1}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 441
    instance-of v1, v0, [J

    if-eqz v1, :cond_1f5

    .line 442
    check-cast v0, [J

    .line 445
    :goto_1e0
    array-length v1, v0

    if-ge v12, v1, :cond_1f1

    const/4 v1, 0x6

    if-ge v12, v1, :cond_1f1

    .line 446
    aget-wide v1, v0, v12

    cmp-long v3, v1, v10

    if-lez v3, :cond_1ee

    move-wide v10, v1

    move v9, v12

    :cond_1ee
    add-int/lit8 v12, v12, 0x1

    goto :goto_1e0

    :cond_1f1
    if-ltz v9, :cond_1f5

    .line 448
    iput v9, v4, Laurabuyfix/AuraPoster$PosterData;->peakSlot:I
    :try_end_1f5
    .catchall {:try_start_1d4 .. :try_end_1f5} :catchall_1f5

    .line 453
    :catchall_1f5
    :cond_1f5
    iget v0, v4, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    iget v1, v4, Laurabuyfix/AuraPoster$PosterData;->peakSlot:I

    move-object/from16 v2, p0

    invoke-static {v2, v8, v0, v1}, Laurabuyfix/AuraPoster;->computeActiveTime(Landroid/content/Context;Ljava/lang/Class;II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Laurabuyfix/AuraPoster$PosterData;->activeTime:Ljava/lang/String;

    .line 454
    invoke-static {v4}, Laurabuyfix/AuraPoster;->buildLabelsAndPersona(Laurabuyfix/AuraPoster$PosterData;)V

    return-object v4
.end method

.method private static compactDur(I)Ljava/lang/String;
    .registers 4

    if-gtz p0, :cond_5

    .line 857
    const-string p0, "0m"

    return-object p0

    .line 858
    :cond_5
    div-int/lit16 v0, p0, 0xe10

    .line 859
    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 860
    const-string v2, "m"

    if-lez v0, :cond_35

    new-instance p0, Ljava/lang/StringBuilder;

    if-lez v1, :cond_25

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "h "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_30

    :cond_25
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_30
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_35
    if-lez v1, :cond_47

    .line 861
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 862
    :cond_47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "s"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static computeActiveTime(Landroid/content/Context;Ljava/lang/Class;II)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;II)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-ltz p3, :cond_a

    .line 465
    sget-object v0, Laurabuyfix/AuraPoster;->SLOT_NAMES:[Ljava/lang/String;

    array-length v1, v0

    if-ge p3, v1, :cond_a

    aget-object v0, v0, p3

    goto :goto_c

    :cond_a
    const-string v0, "\u5348\u540e"

    :goto_c
    const/4 v1, 0x7

    .line 467
    new-array v2, v1, [J

    const/4 v3, -0x1

    if-eqz p1, :cond_9e

    .line 471
    :try_start_12
    const-string v4, "cutoffFor"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 472
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const/4 v5, 0x0

    invoke-virtual {v4, v5, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 473
    instance-of v4, p2, Ljava/lang/Number;

    const-wide/16 v6, 0x0

    if-eqz v4, :cond_38

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    goto :goto_39

    :cond_38
    move-wide v8, v6

    .line 474
    :goto_39
    const-string p2, "loadRecords"

    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p1, p2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 475
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v5, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 476
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_89

    .line 477
    check-cast p0, Ljava/util/List;

    .line 478
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5b
    :goto_5b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_89

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 479
    const-string p2, "ts"

    invoke-static {p1, p2, v6, v7}, Laurabuyfix/AuraPoster;->longField(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide p1

    cmp-long v4, p1, v8

    if-gez v4, :cond_70

    goto :goto_5b

    .line 481
    :cond_70
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 482
    invoke-virtual {v4, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 483
    invoke-virtual {v4, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_5b

    if-ge p1, v1, :cond_5b

    .line 484
    aget-wide v4, v2, p1

    const-wide/16 v10, 0x1

    add-long/2addr v4, v10

    aput-wide v4, v2, p1
    :try_end_88
    .catchall {:try_start_12 .. :try_end_88} :catchall_9e

    goto :goto_5b

    :cond_89
    const/4 p0, 0x0

    move p1, p0

    move p2, v3

    :goto_8c
    if-ge p0, v1, :cond_9a

    .line 489
    :try_start_8e
    aget-wide v4, v2, p0
    :try_end_90
    .catchall {:try_start_8e .. :try_end_90} :catchall_9d

    int-to-long v6, p1

    cmp-long v6, v4, v6

    if-lez v6, :cond_97

    long-to-int p1, v4

    move p2, p0

    :cond_97
    add-int/lit8 p0, p0, 0x1

    goto :goto_8c

    :cond_9a
    if-gez p2, :cond_9d

    goto :goto_9e

    :catchall_9d
    :cond_9d
    move v3, p2

    :catchall_9e
    :cond_9e
    :goto_9e
    if-ltz v3, :cond_bb

    if-ltz p3, :cond_bb

    .line 494
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Laurabuyfix/AuraPoster;->WEEK_CN:[Ljava/lang/String;

    aget-object p1, p1, v3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_bb
    return-object v0
.end method

.method private static coverUrlOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 717
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 718
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_3e

    .line 719
    :cond_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_3d

    const-string v1, "[A-Za-z0-9]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 720
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://y.qq.com/music/photo_new/T002R300x300M000"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".jpg"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3d
    return-object v0

    :cond_3e
    :goto_3e
    return-object p0
.end method

.method private static ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;
    .registers 2

    .line 276
    :try_start_0
    const-string v0, "act"

    invoke-static {p0, v0}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 277
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_d

    check-cast p0, Landroid/app/Activity;
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-object p0

    :catchall_d
    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ctrlContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 3

    .line 267
    :try_start_0
    const-string v0, "ctx"

    invoke-static {p0, v0}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 268
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_d

    check-cast v0, Landroid/content/Context;
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-object v0

    .line 270
    :catchall_d
    :cond_d
    invoke-static {p0}, Laurabuyfix/AuraPoster;->ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_14

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return-object p0
.end method

.method private static cycleTemplateAndRegenerate(Landroid/app/Activity;)V
    .registers 4

    .line 126
    invoke-static {}, Laurabuyfix/AuraPoster;->posterTemplateMode()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x5

    .line 127
    :try_start_8
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "poster_template_mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_8 .. :try_end_19} :catchall_19

    .line 128
    :catchall_19
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5207\u6362\u4e3a\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Laurabuyfix/AuraPoster;->TPL_NAMES:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u300d\uff0c\u91cd\u65b0\u751f\u6210\u6d77\u62a5\u2026"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 129
    sget-object p0, Laurabuyfix/AuraPoster;->sDialog:Landroid/app/Dialog;

    if-eqz p0, :cond_3a

    :try_start_37
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3a

    .line 130
    :catchall_3a
    :cond_3a
    sget-object p0, Laurabuyfix/AuraPoster;->sLastCtrl:Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Laurabuyfix/AuraPoster;->export(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

.method private static drawBitmapCover(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLjava/lang/String;)V
    .registers 14

    .line 793
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 794
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 795
    invoke-static {p4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v1

    invoke-static {p4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p4

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p3, v1, p4, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 796
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/4 p4, 0x1

    if-eqz p2, :cond_3a

    .line 797
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 798
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p5

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p2, p5, v0}, Laurabuyfix/AuraPoster;->centerCropSrc(Landroid/graphics/Bitmap;FF)Landroid/graphics/Rect;

    move-result-object p5

    .line 799
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 800
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 801
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 802
    invoke-virtual {p0, p2, p5, p3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_9a

    .line 804
    :cond_3a
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 805
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 806
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v1, p3, Landroid/graphics/RectF;->left:F

    iget v2, p3, Landroid/graphics/RectF;->top:F

    iget v3, p3, Landroid/graphics/RectF;->right:F

    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    const v6, -0xcaa362

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v5, -0x907028

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 808
    invoke-virtual {p0, p3, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 809
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz p5, :cond_9a

    .line 810
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_9a

    .line 811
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

    sget-object v1, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v3, -0x33000001    # -1.3421772E8f

    invoke-static {p1, p2, v3, v1, v2}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 p2, 0x0

    .line 812
    invoke-virtual {p5, p2, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 813
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    div-float/2addr p3, v0

    invoke-static {p1, p3}, Laurabuyfix/AuraPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result p3

    invoke-virtual {p0, p2, p4, p3, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 816
    :cond_9a
    :goto_9a
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private static drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V
    .registers 16

    .line 820
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p3, p5

    invoke-static {v1}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v1

    sub-float v2, p4, p5

    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    add-float/2addr p3, p5

    invoke-static {p3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p3

    add-float v3, p4, p5

    invoke-static {v3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v3

    invoke-direct {v0, v1, v2, p3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 821
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 822
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    .line 823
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

    .line 824
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/4 p3, 0x1

    if-eqz p2, :cond_5d

    .line 825
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_5d

    .line 826
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result p4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p5

    invoke-static {p2, p4, p5}, Laurabuyfix/AuraPoster;->centerCropSrc(Landroid/graphics/Bitmap;FF)Landroid/graphics/Rect;

    move-result-object p4

    .line 827
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 828
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 829
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 830
    invoke-virtual {p0, p2, p4, v0, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_a9

    .line 832
    :cond_5d
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    .line 833
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 834
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    const v7, -0x854710

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v6, -0x160a01

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 836
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 837
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz p6, :cond_a9

    .line 838
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_a9

    const p2, 0x3f59999a    # 0.85f

    mul-float/2addr p5, p2

    .line 839
    sget-object p2, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v2, -0xe4a162

    invoke-static {p1, p5, v2, p2, v1}, Laurabuyfix/AuraPoster;->setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 p2, 0x0

    .line 840
    invoke-virtual {p6, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    invoke-static {p1, p4}, Laurabuyfix/AuraPoster;->centerBaseline(Landroid/graphics/Paint;F)F

    move-result p4

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 843
    :cond_a9
    :goto_a9
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private static drawFitRightText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V
    .registers 8

    .line 781
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextAlign()Landroid/graphics/Paint$Align;

    move-result-object v0

    .line 782
    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 783
    invoke-static/range {p0 .. p5}, Laurabuyfix/AuraPoster;->drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V

    .line 784
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private static drawFitText(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFF)V
    .registers 13

    if-nez p2, :cond_4

    .line 765
    const-string p2, ""

    .line 766
    :cond_4
    invoke-static {p5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p5

    .line 768
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p5

    if-lez v0, :cond_5d

    const/4 v0, 0x0

    cmpl-float v0, p5, v0

    if-lez v0, :cond_5d

    .line 769
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 770
    :goto_1b
    const-string v3, "\u2026"

    if-ge v2, v0, :cond_46

    add-int v4, v2, v0

    add-int/lit8 v4, v4, 0x1

    .line 771
    div-int/lit8 v4, v4, 0x2

    .line 772
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpg-float v3, v3, p5

    if-gtz v3, :cond_42

    move v2, v4

    goto :goto_1b

    :cond_42
    add-int/lit8 v4, v4, -0x1

    move v0, v4

    goto :goto_1b

    .line 775
    :cond_46
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 777
    :cond_5d
    invoke-static {p3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p3

    invoke-static {p4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p4

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawGlassCard(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFF)V
    .registers 16

    .line 749
    new-instance v0, Landroid/graphics/RectF;

    invoke-static {p2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p2

    invoke-static {p3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p3

    invoke-static {p4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p4

    invoke-static {p5}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p5

    invoke-direct {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 750
    invoke-virtual {p1}, Landroid/graphics/Paint;->reset()V

    const/4 p2, 0x1

    .line 751
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 752
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 753
    new-instance p2, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    const v7, 0x1effffff

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v6, 0x38ffffff

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 755
    invoke-static {p6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p2

    invoke-static {p6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p3

    invoke-virtual {p0, v0, p2, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 756
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 757
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, 0x3f4ccccd    # 0.8f

    .line 758
    invoke-static {p2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p2, 0x4dffffff    # 5.3687088E8f

    .line 759
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 760
    invoke-static {p6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p2

    invoke-static {p6}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p3

    invoke-virtual {p0, v0, p2, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 761
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private static drawVinyl(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFLandroid/graphics/Bitmap;)V
    .registers 26

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 1345
    invoke-static/range {p2 .. p2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v9

    invoke-static/range {p3 .. p3}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v10

    invoke-static/range {p4 .. p4}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v11

    .line 1347
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Paint;->reset()V

    const/4 v0, 0x1

    .line 1348
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v0, 0x55051022

    .line 1349
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 1350
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    add-float/2addr v0, v10

    const v1, 0x3f83d70a    # 1.03f

    mul-float/2addr v1, v11

    invoke-virtual {v7, v9, v0, v1, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1353
    new-instance v0, Landroid/graphics/LinearGradient;

    sub-float v13, v9, v11

    sub-float v14, v10, v11

    add-float v15, v9, v11

    add-float v16, v10, v11

    const v1, -0xe4ddd0

    const v2, -0xf3efe8

    const v3, -0xdcd5c8

    const v6, -0xefebe3

    filled-new-array {v3, v6, v1, v2}, [I

    move-result-object v17

    const/4 v1, 0x4

    new-array v1, v1, [F

    fill-array-data v1, :array_fc

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v0

    move-object/from16 v18, v1

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1356
    invoke-virtual {v7, v9, v10, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 1357
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1360
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x0

    :goto_63
    const/16 v1, 0xb

    if-ge v0, v1, :cond_8f

    int-to-float v1, v0

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v2

    const v2, 0x3edc28f6    # 0.43f

    add-float/2addr v1, v2

    mul-float/2addr v1, v11

    const v2, 0x3f0ccccd    # 0.55f

    .line 1363
    invoke-static {v2}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v2

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1364
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_83

    const v2, 0x2effffff

    goto :goto_86

    :cond_83
    const v2, 0x1affffff

    :goto_86
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1365
    invoke-virtual {v7, v9, v10, v1, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_63

    .line 1367
    :cond_8f
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3ec7ae14    # 0.39f

    mul-float v5, p4, v0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move/from16 v3, p2

    move/from16 v4, p3

    move v13, v6

    move-object v6, v12

    .line 1370
    invoke-static/range {v0 .. v6}, Laurabuyfix/AuraPoster;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLjava/lang/String;)V

    .line 1373
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3fb33333    # 1.4f

    .line 1374
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1375
    invoke-virtual {v8, v13}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3eca3d71    # 0.395f

    mul-float v0, v0, p4

    .line 1376
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    invoke-virtual {v7, v9, v10, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1377
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, -0x200e01

    .line 1379
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x4059999a    # 3.4f

    .line 1380
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    invoke-virtual {v7, v9, v10, v0, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1383
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1384
    invoke-static {v0}, Laurabuyfix/AuraPoster;->R(F)F

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x4affffff    # 8388607.5f

    .line 1385
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr v11, v0

    .line 1386
    invoke-virtual {v7, v9, v10, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1387
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :array_fc
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static durationZh(J)Ljava/lang/String;
    .registers 11

    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    const-wide/16 v3, 0x0

    if-gez v2, :cond_1e

    .line 866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u79d2"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1e
    const-wide/16 v5, 0xe10

    .line 867
    div-long v7, p0, v5

    rem-long/2addr p0, v5

    div-long/2addr p0, v0

    cmp-long v0, v7, v3

    .line 868
    const-string v1, " \u5206"

    if-nez v0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3a
    cmp-long v0, p0, v3

    if-nez v0, :cond_50

    .line 869
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5c0f\u65f6"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_67

    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u5c0f\u65f6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_67
    return-object p0
.end method

.method public static export(Ljava/lang/Object;Landroid/view/View;)V
    .registers 6

    .line 191
    sput-object p0, Laurabuyfix/AuraPoster;->sLastCtrl:Ljava/lang/Object;

    .line 192
    sget-object v0, Laurabuyfix/AuraPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_16

    .line 193
    invoke-static {p0}, Laurabuyfix/AuraPoster;->ctrlContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u6b63\u5728\u751f\u6210\u6d77\u62a5\uff0c\u8bf7\u7a0d\u5019\u2026"

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 196
    :cond_16
    invoke-static {p0}, Laurabuyfix/AuraPoster;->ctrlContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v1

    .line 197
    invoke-static {p0}, Laurabuyfix/AuraPoster;->ctrlActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v3

    if-nez v1, :cond_24

    .line 199
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 202
    :cond_24
    const-string v0, "\u6b63\u5728\u751f\u6210\u2026"

    invoke-static {p1, v2, v0}, Laurabuyfix/AuraPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V

    .line 203
    const-string v0, "\u6b63\u5728\u751f\u6210\u4f60\u7684\u542c\u6b4c\u6d77\u62a5\u2026"

    invoke-static {v1, v0}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 205
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Laurabuyfix/AuraPoster$1;

    invoke-direct {v2, v1, p0, p1, v3}, Laurabuyfix/AuraPoster$1;-><init>(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;Landroid/app/Activity;)V

    const-string p0, "AuraReportPoster"

    invoke-direct {v0, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 249
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static f(F)F
    .registers 2

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    return p0
.end method

.method private static fallbackHostPoster(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 6

    .line 179
    :try_start_0
    const-string v0, "aurabuyfix.ReportPoster"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 180
    const-string v1, "export"

    const-class v2, Ljava/lang/Object;

    const-class v3, Landroid/view/View;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 181
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    const/4 p0, 0x1

    return p0

    :catchall_1e
    const/4 p0, 0x0

    return p0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 2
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

    :goto_0
    if-eqz p0, :cond_c

    .line 1657
    :try_start_2
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    .line 1658
    :catch_7
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 1660
    :cond_c
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1649
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/AuraPoster;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 1650
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1651
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static hexColor(Ljava/lang/String;)I
    .registers 3

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FF"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method private static intField(Ljava/lang/Object;Ljava/lang/String;I)I
    .registers 3

    .line 1665
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1666
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    return p0

    :catchall_f
    :cond_f
    return p2
.end method

.method private static isOther(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 460
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 461
    const-string v1, "other"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "others"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "\u5176\u4ed6"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    :cond_20
    const/4 v0, 0x1

    :cond_21
    return v0
.end method

.method private static declared-synchronized loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 10

    const-class v0, Laurabuyfix/AuraPoster;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_d4

    .line 663
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_d4

    .line 664
    :cond_e
    sget-object v2, Laurabuyfix/AuraPoster;->IMG_CACHE:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 665
    invoke-virtual {v2, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_26

    .line 666
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_d1

    if-nez v4, :cond_26

    monitor-exit v0

    return-object v3

    :cond_26
    const/4 v3, 0x1

    .line 670
    :try_start_27
    const-string v4, "aurabuyfix.ReportUi"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 671
    const-string v5, "COVER_CACHE"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 672
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 673
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 674
    instance-of v5, v4, Landroid/util/LruCache;

    if-eqz v5, :cond_5b

    .line 675
    check-cast v4, Landroid/util/LruCache;

    invoke-virtual {v4, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 676
    instance-of v5, v4, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_5b

    move-object v5, v4

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_5b

    .line 677
    move-object v5, v4

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v2, p0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 678
    check-cast v4, Landroid/graphics/Bitmap;
    :try_end_59
    .catchall {:try_start_27 .. :try_end_59} :catchall_5b

    monitor-exit v0

    return-object v4

    .line 686
    :catchall_5b
    :cond_5b
    :try_start_5b
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 687
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_66
    .catchall {:try_start_5b .. :try_end_66} :catchall_c3

    const/16 v4, 0xdac

    .line 688
    :try_start_68
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 689
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 690
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 691
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 692
    const-string v4, "Referer"

    const-string v5, "https://y.qq.com/"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_83
    .catchall {:try_start_68 .. :try_end_83} :catchall_c1

    .line 694
    :try_start_83
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_b5

    .line 696
    sget-object v6, Laurabuyfix/AuraPoster;->IMG_CACHE:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v7

    const/16 v8, 0x28

    if-le v7, v8, :cond_96

    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    .line 697
    :cond_96
    invoke-virtual {v6, p0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_99
    .catchall {:try_start_83 .. :try_end_99} :catchall_c5

    .line 699
    :try_start_99
    const-string v6, "aurabuyfix.ReportUi"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 700
    const-string v7, "COVER_CACHE"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 701
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 702
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 703
    instance-of v3, v1, Landroid/util/LruCache;

    if-eqz v3, :cond_b5

    check-cast v1, Landroid/util/LruCache;

    invoke-virtual {v1, p0, v5}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b5
    .catchall {:try_start_99 .. :try_end_b5} :catchall_b5

    :catchall_b5
    :cond_b5
    if-eqz v4, :cond_ba

    .line 710
    :try_start_b7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_ba

    :catchall_ba
    :cond_ba
    if-eqz v2, :cond_bf

    .line 711
    :try_start_bc
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_bf
    .catchall {:try_start_bc .. :try_end_bf} :catchall_d1

    .line 706
    :cond_bf
    monitor-exit v0

    return-object v5

    :catchall_c1
    move-object v4, v1

    goto :goto_c5

    :catchall_c3
    move-object v2, v1

    move-object v4, v2

    :catchall_c5
    :goto_c5
    if-eqz v4, :cond_ca

    .line 710
    :try_start_c7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_ca

    :catchall_ca
    :cond_ca
    if-eqz v2, :cond_cf

    .line 711
    :try_start_cc
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_d1

    .line 708
    :cond_cf
    monitor-exit v0

    return-object v1

    :catchall_d1
    move-exception p0

    monitor-exit v0

    throw p0

    .line 663
    :cond_d4
    :goto_d4
    monitor-exit v0

    return-object v1
.end method

.method private static loadUserProfile(Landroid/content/Context;)[Ljava/lang/String;
    .registers 20

    .line 579
    const-string v0, "nick"

    .line 581
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    const-string v3, "shared_prefs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 583
    :try_start_10
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1a3

    .line 585
    new-instance v3, Laurabuyfix/AuraPoster$4;

    invoke-direct {v3}, Laurabuyfix/AuraPoster$4;-><init>()V

    invoke-static {v1, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 590
    const-string v3, "<string name=\"([^\"]+)\">([^<]*)</string>"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 592
    array-length v4, v1
    :try_end_25
    .catchall {:try_start_10 .. :try_end_25} :catchall_1a3

    const/4 v5, 0x0

    move-object v6, v2

    move v7, v5

    move v8, v7

    move v9, v8

    move-object v5, v6

    :goto_2b
    if-ge v7, v4, :cond_1a5

    :try_start_2d
    aget-object v10, v1, v7

    .line 593
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_198

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, ".xml"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_198

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/32 v13, 0x927c0

    cmp-long v11, v11, v13

    if-lez v11, :cond_4e

    goto/16 :goto_198

    :cond_4e
    add-int/lit8 v8, v8, 0x1

    const/16 v11, 0x37

    if-le v8, v11, :cond_56

    goto/16 :goto_1a5

    .line 595
    :cond_56
    invoke-static {v10}, Laurabuyfix/AuraPoster;->readSmallFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_198

    .line 596
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_64

    goto/16 :goto_198

    .line 597
    :cond_64
    invoke-virtual {v3, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10
    :try_end_68
    .catchall {:try_start_2d .. :try_end_68} :catchall_1a5

    .line 598
    :goto_68
    :try_start_68
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_18e

    const/4 v11, 0x1

    .line 599
    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_76

    goto :goto_68

    :cond_76
    const/4 v13, 0x2

    .line 601
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Laurabuyfix/AuraPoster;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_82

    goto :goto_68

    .line 603
    :cond_82
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 604
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 605
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15
    :try_end_90
    .catchall {:try_start_68 .. :try_end_90} :catchall_195

    const-string v11, "{"

    move-object/from16 v16, v1

    const-string v1, "nickname"

    move-object/from16 v17, v2

    const-string v2, "http"

    if-nez v15, :cond_ae

    :try_start_9c
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_ae

    const-string v15, "nick_name"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_ab

    goto :goto_ae

    :cond_ab
    move-object/from16 v18, v3

    goto :goto_e1

    .line 606
    :cond_ae
    :goto_ae
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v18, v3

    const/4 v3, 0x1

    if-lt v15, v3, :cond_e1

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v15, 0x1e

    if-gt v3, v15, :cond_e1

    const/16 v3, 0x20

    invoke-virtual {v13, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-eqz v3, :cond_e1

    .line 607
    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e1

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e1

    .line 608
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_dc

    const/16 v1, 0x6e

    goto :goto_de

    :cond_dc
    const/16 v1, 0x64

    :goto_de
    if-le v1, v9, :cond_121

    goto :goto_11e

    .line 610
    :cond_e1
    :goto_e1
    invoke-virtual {v14, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_121

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xe

    if-gt v1, v3, :cond_121

    .line 611
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    if-lt v1, v3, :cond_121

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x1e

    if-gt v1, v3, :cond_121

    const-string v1, "friend"

    .line 612
    invoke-virtual {v14, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_121

    const-string v1, "group"

    invoke-virtual {v14, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_121

    .line 613
    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_121

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_121

    const/16 v1, 0x5a

    if-le v1, v9, :cond_121

    :goto_11e
    move v9, v1

    move-object/from16 v17, v13

    .line 616
    :cond_121
    const-string v1, "headpic"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_149

    const-string v1, "avatarurl"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_149

    const-string v1, "headimgurl"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_149

    const-string v1, "avatar"

    .line 617
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_149

    const-string v1, "headimg"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_162

    .line 618
    :cond_149
    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_162

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_162

    if-eqz v5, :cond_161

    .line 619
    const-string v1, "qlogo"

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_162

    :cond_161
    move-object v5, v13

    .line 621
    :cond_162
    const-string v1, "uin"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17a

    const-string v1, "qq_uin"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17a

    const-string v1, "accountuin"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_183

    :cond_17a
    const-string v1, "\\d{5,12}"

    .line 622
    invoke-virtual {v13, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_180
    .catchall {:try_start_9c .. :try_end_180} :catchall_18b

    if-eqz v1, :cond_183

    move-object v6, v13

    :cond_183
    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    goto/16 :goto_68

    :catchall_18b
    move-object/from16 v2, v17

    goto :goto_1a5

    :cond_18e
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    :goto_192
    move-object/from16 v18, v3

    goto :goto_19b

    :catchall_195
    move-object/from16 v17, v2

    goto :goto_1a5

    :cond_198
    :goto_198
    move-object/from16 v16, v1

    goto :goto_192

    :goto_19b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, v16

    move-object/from16 v3, v18

    goto/16 :goto_2b

    :catchall_1a3
    :cond_1a3
    move-object v5, v2

    move-object v6, v5

    :catchall_1a5
    :cond_1a5
    :goto_1a5
    if-eqz v2, :cond_1ad

    .line 629
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1d3

    :cond_1ad
    if-eqz v6, :cond_1d0

    .line 630
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QQ\u542c\u53cb"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d2

    :cond_1d0
    const-string v0, "\u5c0f\u5b87\u5b99\u542c\u53cb"

    :goto_1d2
    move-object v2, v0

    :cond_1d3
    if-nez v5, :cond_1ea

    if-eqz v6, :cond_1ea

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://q.qlogo.cn/g?b=qq&nk="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&s=640"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 635
    :cond_1ea
    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static longField(Ljava/lang/Object;Ljava/lang/String;J)J
    .registers 4

    .line 1673
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1674
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    return-wide p0

    :catchall_f
    :cond_f
    return-wide p2
.end method

.method private static makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;
    .registers 9

    .line 1631
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1632
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    .line 1633
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 1634
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1635
    sget-object p1, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_1b

    const/4 p1, -0x1

    goto :goto_1e

    :cond_1b
    const p1, -0x1b0f0501

    .line 1636
    :goto_1e
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1637
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    .line 1639
    new-array v3, v3, [I

    if-eqz p2, :cond_37

    const v5, -0xb05701

    aput v5, v3, v2

    const v2, -0x93830e

    aput v2, v3, v4

    goto :goto_41

    :cond_37
    const v5, 0x26ffffff

    aput v5, v3, v2

    const v2, 0x1effffff

    aput v2, v3, v4

    :goto_41
    invoke-direct {p1, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1640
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

    if-nez p2, :cond_72

    .line 1641
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const p2, 0x3dffffff    # 0.12499999f

    invoke-virtual {p1, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1642
    :cond_72
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static newPaint()Landroid/graphics/Paint;
    .registers 2

    .line 734
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    return-object v0
.end method

.method private static posterTemplateMode()I
    .registers 3

    const/4 v0, 0x1

    .line 97
    :try_start_1
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "poster_template_mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_11

    if-ltz v1, :cond_11

    const/4 v2, 0x5

    if-ge v1, v2, :cond_11

    move v0, v1

    :catchall_11
    :cond_11
    return v0
.end method

.method private static posterThemeColors(ILjava/lang/String;)[Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    .line 118
    const-string v1, "0A0B18"

    const-string v2, "6E7DE8"

    if-ne p0, v0, :cond_12

    const-string p0, "BCE7FF"

    const-string p1, "C9C4FF"

    const-string v0, "4746A6"

    filled-new-array {v2, v0, v1, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    const/4 v0, 0x2

    if-ne p0, v0, :cond_24

    .line 119
    const-string p0, "FFB6E3"

    const-string p1, "D4C4FF"

    const-string v0, "A88CFF"

    const-string v1, "5A39BF"

    const-string v2, "0E0A24"

    filled-new-array {v0, v1, v2, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    if-eqz p1, :cond_3d

    .line 120
    const-string p0, "\u6708"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3d

    const-string p0, "A9F1FF"

    const-string p1, "B9C8FF"

    const-string v0, "7FD7F5"

    const-string v1, "2B6FC0"

    const-string v2, "07172C"

    filled-new-array {v0, v1, v2, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3d
    if-eqz p1, :cond_56

    .line 121
    const-string p0, "\u5e74"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_56

    const-string p0, "FFD592"

    const-string p1, "FFBCAB"

    const-string v0, "F28A58"

    const-string v1, "C5494D"

    const-string v2, "190B12"

    filled-new-array {v0, v1, v2, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :cond_56
    const-string p0, "D5CEFF"

    const-string p1, "FFC8D8"

    const-string v0, "3D3F91"

    filled-new-array {v2, v0, v1, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readModules()[Z
    .registers 8

    const/16 v0, 0x8

    .line 103
    new-array v1, v0, [Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 105
    :try_start_6
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    move v5, v2

    :goto_b
    if-ge v5, v0, :cond_2e

    .line 106
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "poster_mod_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    aput-boolean v6, v1, v5
    :try_end_24
    .catchall {:try_start_6 .. :try_end_24} :catchall_27

    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :catchall_27
    :goto_27
    if-ge v2, v0, :cond_2e

    .line 108
    aput-boolean v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_2e
    return-object v1
.end method

.method private static readSmallFile(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    .line 641
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_2a

    .line 642
    :try_start_6
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    .line 643
    new-array v2, v2, [B

    .line 645
    :goto_f
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1b

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_f

    .line 646
    :cond_1b
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_26
    .catchall {:try_start_6 .. :try_end_26} :catchall_2b

    .line 650
    :try_start_26
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_29

    :catchall_29
    return-object v2

    :catchall_2a
    move-object v1, v0

    :catchall_2b
    if-eqz v1, :cond_30

    :try_start_2d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_30

    :catchall_30
    :cond_30
    return-object v0
.end method

.method private static regeneratePosterWithModules(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .registers 7

    const-string v0, "poster_mod_"

    .line 145
    invoke-static {}, Laurabuyfix/AuraPoster;->readModules()[Z

    move-result-object v1

    .line 146
    aget-boolean v2, v1, p1

    xor-int/lit8 v2, v2, 0x1

    aput-boolean v2, v1, p1

    .line 147
    :try_start_c
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aget-boolean v3, v1, p1

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_29

    .line 148
    :catchall_29
    aget-boolean p1, v1, p1

    invoke-static {p2, p1}, Laurabuyfix/AuraPoster;->styleModChip(Landroid/widget/TextView;Z)V

    .line 149
    sget-object p1, Laurabuyfix/AuraPoster;->sDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_35

    :try_start_32
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_35

    .line 150
    :catchall_35
    :cond_35
    const-string p1, "\u6a21\u5757\u5df2\u66f4\u65b0\uff0c\u6b63\u5728\u91cd\u6392\u6d77\u62a5\u2026"

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 151
    sget-object p0, Laurabuyfix/AuraPoster;->sLastCtrl:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->export(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

.method private static saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    .registers 10

    .line 1393
    const-string v0, "is_pending"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AliveSmusic_Poster_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd_HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x64

    const/4 v3, 0x0

    .line 1397
    :try_start_2d
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1398
    const-string v5, "_display_name"

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1399
    const-string v5, "mime_type"

    const-string v6, "image/png"

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1400
    const-string v5, "relative_path"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/AliveSmusic"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    .line 1401
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1402
    const-string v5, "external_primary"

    invoke-static {v5}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 1403
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v5, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v4

    if-eqz v4, :cond_a5

    .line 1405
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "w"

    invoke-virtual {v5, v4, v6}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v5
    :try_end_78
    .catchall {:try_start_2d .. :try_end_78} :catchall_a0

    if-eqz v5, :cond_8b

    .line 1408
    :try_start_7a
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v6, v2, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1409
    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V
    :try_end_82
    .catchall {:try_start_7a .. :try_end_82} :catchall_86

    .line 1411
    :try_start_82
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    goto :goto_8b

    :catchall_86
    move-exception v0

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 1412
    throw v0

    .line 1414
    :cond_8b
    :goto_8b
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    const/4 v6, 0x0

    .line 1415
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1416
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v4, v5, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_9f
    .catchall {:try_start_82 .. :try_end_9f} :catchall_a0

    goto :goto_a5

    :catchall_a0
    move-exception v0

    .line 1420
    :try_start_a1
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_a4
    .catchall {:try_start_a1 .. :try_end_a4} :catchall_a4

    :catchall_a4
    move-object v4, v3

    :cond_a5
    :goto_a5
    if-nez v4, :cond_df

    .line 1425
    :try_start_a7
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_b3

    .line 1426
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 1427
    :cond_b3
    new-instance p0, Ljava/io/File;

    const-string v5, "AliveSmusic"

    invoke-direct {p0, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1428
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_c3

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1429
    :cond_c3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1430
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_cd
    .catchall {:try_start_a7 .. :try_end_cd} :catchall_df

    .line 1432
    :try_start_cd
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v1, v2, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1433
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_d5
    .catchall {:try_start_cd .. :try_end_d5} :catchall_da

    .line 1435
    :try_start_d5
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    move-object v3, v0

    goto :goto_df

    :catchall_da
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 1436
    throw p1
    :try_end_df
    .catchall {:try_start_d5 .. :try_end_df} :catchall_df

    .line 1441
    :catchall_df
    :cond_df
    :goto_df
    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static setBtnState(Landroid/view/View;ZLjava/lang/String;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 254
    :cond_3
    sget-object v0, Laurabuyfix/AuraPoster;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/AuraPoster$2;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/AuraPoster$2;-><init>(Landroid/view/View;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static setText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .registers 6

    .line 738
    invoke-virtual {p0}, Landroid/graphics/Paint;->reset()V

    const/4 v0, 0x1

    .line 739
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 740
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 741
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 742
    invoke-static {p1}, Laurabuyfix/AuraPoster;->R(F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 743
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 744
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 745
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private static sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    .registers 4

    if-eqz p0, :cond_3b

    .line 1445
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_3b

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_3b

    :cond_f
    if-nez p1, :cond_17

    .line 1447
    const-string p1, "\u56fe\u7247\u5df2\u4fdd\u5b58\u5728\u5e94\u7528\u76ee\u5f55\uff0c\u8bf7\u4ece\u76f8\u518c\u5206\u4eab"

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 1451
    :cond_17
    :try_start_17
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1452
    const-string v0, "image/png"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1453
    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 1454
    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1455
    const-string p1, "\u5206\u4eab\u542c\u6b4c\u6d77\u62a5"

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 1456
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_35
    .catchall {:try_start_17 .. :try_end_35} :catchall_36

    goto :goto_3b

    .line 1458
    :catchall_36
    const-string p1, "\u5206\u4eab\u5931\u8d25\uff0c\u56fe\u7247\u5df2\u4fdd\u5b58\u5230\u76f8\u518c"

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3b
    :goto_3b
    return-void
.end method

.method private static shareToPkg(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 8

    .line 156
    const-string v0, "android.intent.extra.STREAM"

    const-string v1, "image/png"

    const-string v2, "android.intent.action.SEND"

    const/4 v3, 0x1

    :try_start_7
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {v4, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 158
    invoke-virtual {v4, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 159
    invoke-virtual {v4, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 161
    invoke-virtual {p0, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1c

    goto :goto_39

    .line 163
    :catchall_1c
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p2, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 166
    invoke-virtual {p2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 168
    :try_start_2a
    const-string p1, "\u5206\u4eab\u6d77\u62a5"

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_34

    goto :goto_39

    .line 170
    :catchall_34
    const-string p1, "\u672a\u627e\u5230\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528\uff0c\u8bf7\u524d\u5f80\u76f8\u518c\u5206\u4eab"

    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_39
    return-void
.end method

.method private static showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    const-string v3, "\u5207\u6362\u6a21\u677f\uff08\u5f53\u524d\uff1a"

    if-eqz v1, :cond_2b5

    .line 1463
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_2b5

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v4

    if-eqz v4, :cond_18

    goto/16 :goto_2b5

    .line 1465
    :cond_18
    :try_start_18
    sget-object v4, Laurabuyfix/AuraPoster;->sDialog:Landroid/app/Dialog;
    :try_end_1a
    .catchall {:try_start_18 .. :try_end_1a} :catchall_2ac

    if-eqz v4, :cond_1f

    .line 1466
    :try_start_1c
    invoke-virtual {v4}, Landroid/app/Dialog;->dismiss()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_1f

    .line 1468
    :catchall_1f
    :cond_1f
    :try_start_1f
    new-instance v4, Landroid/app/Dialog;

    invoke-direct {v4, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1469
    sput-object v4, Laurabuyfix/AuraPoster;->sDialog:Landroid/app/Dialog;

    .line 1471
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1472
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1473
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    mul-int/lit8 v8, v7, 0x12

    int-to-float v5, v5

    const v9, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v9

    float-to-int v5, v5

    mul-int/lit8 v9, v7, 0x24

    sub-int v9, v5, v9

    int-to-long v9, v9

    .line 1477
    sget v11, Laurabuyfix/AuraPoster;->PH:I

    int-to-long v11, v11

    mul-long/2addr v9, v11

    sget v11, Laurabuyfix/AuraPoster;->PW:I

    int-to-long v11, v11

    div-long/2addr v9, v11

    int-to-float v6, v6

    const v11, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v11

    float-to-long v11, v6

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v6, v9

    .line 1479
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1480
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    add-int/lit8 v11, v8, -0x4

    .line 1481
    invoke-virtual {v9, v8, v8, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1482
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0xeddcc3

    .line 1483
    invoke-virtual {v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    mul-int/lit8 v11, v7, 0x1a

    int-to-float v11, v11

    .line 1484
    invoke-virtual {v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1485
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1487
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1488
    const-string v11, "\u542c\u6b4c\u62a5\u544a\u6d77\u62a5"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v11, -0x1

    .line 1489
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41900000    # 18.0f

    .line 1490
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1491
    sget-object v12, Laurabuyfix/AuraPoster;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1492
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1494
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_b5

    .line 1495
    const-string v12, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff08Pictures/AliveSmusic\uff09"

    goto :goto_bc

    :cond_b5
    if-eqz v2, :cond_ba

    const-string v12, "\u5df2\u4fdd\u5b58\u5230\u5e94\u7528\u76ee\u5f55"

    goto :goto_bc

    :cond_ba
    const-string v12, "\u9884\u89c8"

    :goto_bc
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v12, -0x56361701

    .line 1496
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 1497
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1498
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-int/lit8 v15, v7, 0x6

    mul-int/lit8 v12, v7, 0xc

    const/4 v10, 0x0

    .line 1499
    invoke-virtual {v14, v10, v15, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1500
    invoke-virtual {v9, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1502
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1503
    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1504
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1505
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v14, -0xf5e5cd

    .line 1506
    invoke-virtual {v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    mul-int/lit8 v14, v7, 0x10

    int-to-float v14, v14

    .line 1507
    invoke-virtual {v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1508
    invoke-virtual {v8, v12}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1509
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1511
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Laurabuyfix/AuraPoster;->TPL_NAMES:[Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AuraPoster;->posterTemplateMode()I

    move-result v8

    aget-object v3, v3, v8

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff09"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v10}, Laurabuyfix/AuraPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v3

    .line 1512
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v8, v7, 0x2a

    invoke-direct {v6, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-int/lit8 v8, v7, 0xe

    .line 1513
    invoke-virtual {v6, v10, v8, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1514
    invoke-virtual {v9, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1515
    new-instance v6, Laurabuyfix/AuraPoster$5;

    invoke-direct {v6, v1}, Laurabuyfix/AuraPoster$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1519
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1520
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x11

    .line 1521
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1522
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1523
    invoke-virtual {v12, v10, v8, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1524
    invoke-virtual {v9, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1526
    const-string v8, "\u4fdd\u5b58\u76f8\u518c"

    invoke-static {v1, v8, v10}, Laurabuyfix/AuraPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v8

    .line 1527
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v14, v7, 0x2c

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    mul-int/lit8 v11, v7, 0x8

    .line 1528
    invoke-virtual {v12, v10, v10, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1529
    invoke-virtual {v3, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1530
    new-instance v12, Laurabuyfix/AuraPoster$6;

    invoke-direct {v12, v1, v2}, Laurabuyfix/AuraPoster$6;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v8, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1537
    const-string v2, "\u5206\u4eab\u6d77\u62a5"

    const/4 v8, 0x1

    invoke-static {v1, v2, v8}, Laurabuyfix/AuraPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    .line 1538
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    mul-int/lit8 v12, v7, 0x4

    .line 1539
    invoke-virtual {v8, v12, v10, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1540
    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1541
    new-instance v8, Laurabuyfix/AuraPoster$7;

    invoke-direct {v8, v1, v0}, Laurabuyfix/AuraPoster$7;-><init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1545
    const-string v2, "\u5173\u95ed"

    invoke-static {v1, v2, v10}, Laurabuyfix/AuraPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    .line 1546
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1547
    invoke-virtual {v8, v11, v10, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1548
    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1549
    new-instance v3, Laurabuyfix/AuraPoster$8;

    invoke-direct {v3, v4}, Laurabuyfix/AuraPoster$8;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1553
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1554
    const-string v3, "\u6d77\u62a5\u6a21\u5757\uff08\u52fe\u9009\u81ea\u52a8\u987a\u6392\uff0c\u4e0d\u52fe\u4e0d\u5360\u7248\u9762\uff09"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 1555
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, -0x47000001

    .line 1556
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1557
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-int/lit8 v8, v7, 0xa

    .line 1558
    invoke-virtual {v3, v10, v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1559
    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1561
    invoke-static {}, Laurabuyfix/AuraPoster;->readModules()[Z

    move-result-object v2

    move v3, v10

    :goto_1ca
    const/4 v8, 0x2

    const/4 v12, 0x4

    if-ge v3, v8, :cond_230

    .line 1563
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1564
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v14, v10

    :goto_1d7
    if-ge v14, v12, :cond_21d

    mul-int/lit8 v16, v3, 0x4

    add-int v12, v16, v14

    .line 1567
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1568
    sget-object v17, Laurabuyfix/AuraPoster;->MOD_NAMES:[Ljava/lang/String;

    aget-object v10, v17, v12

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41300000    # 11.0f

    .line 1569
    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1570
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1571
    aget-boolean v10, v2, v12

    invoke-static {v13, v10}, Laurabuyfix/AuraPoster;->styleModChip(Landroid/widget/TextView;Z)V

    .line 1572
    new-instance v10, Laurabuyfix/AuraPoster$9;

    invoke-direct {v10, v1, v12}, Laurabuyfix/AuraPoster$9;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1577
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v12, v7, 0x20

    const/4 v6, 0x0

    invoke-direct {v10, v6, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    mul-int/lit8 v6, v7, 0x3

    const/high16 v12, 0x40200000    # 2.5f

    int-to-float v15, v7

    mul-float/2addr v15, v12

    float-to-int v12, v15

    .line 1578
    invoke-virtual {v10, v6, v12, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1579
    invoke-virtual {v8, v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v14, v14, 0x1

    const/16 v6, 0x11

    const/4 v10, 0x0

    const/4 v12, 0x4

    const/4 v13, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_1d7

    .line 1581
    :cond_21d
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v12, -0x1

    invoke-direct {v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    const/16 v6, 0x11

    const/4 v10, 0x0

    const/4 v13, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_1ca

    .line 1584
    :cond_230
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1585
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1586
    const-string v3, "QQ\u597d\u53cb"

    const-string v6, "QQ\u7a7a\u95f4"

    const-string v10, "\u5fae\u4fe1\u597d\u53cb"

    const-string v12, "\u670b\u53cb\u5708"

    filled-new-array {v3, v6, v10, v12}, [Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    :goto_246
    const/4 v10, 0x4

    if-ge v6, v10, :cond_26d

    .line 1589
    aget-object v12, v3, v6

    const/4 v13, 0x0

    invoke-static {v1, v12, v13}, Laurabuyfix/AuraPoster;->makeDialogBtn(Landroid/content/Context;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v12

    .line 1590
    new-instance v13, Laurabuyfix/AuraPoster$10;

    invoke-direct {v13, v6, v1, v0}, Laurabuyfix/AuraPoster$10;-><init>(ILandroid/app/Activity;Landroid/graphics/Bitmap;)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1603
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit8 v14, v7, 0x26

    const/4 v10, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    mul-int/lit8 v14, v7, 0x3

    .line 1604
    invoke-virtual {v13, v14, v11, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1605
    invoke-virtual {v2, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_246

    .line 1607
    :cond_26d
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v6, -0x1

    invoke-direct {v0, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1610
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1611
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1612
    invoke-virtual {v4, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1613
    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2a8

    .line 1615
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1616
    invoke-virtual {v0, v8}, Landroid/view/Window;->addFlags(I)V

    .line 1617
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1618
    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v3, -0x2

    .line 1619
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const v3, 0x3f266666    # 0.65f

    .line 1620
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1621
    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1623
    :cond_2a8
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V
    :try_end_2ab
    .catchall {:try_start_1f .. :try_end_2ab} :catchall_2ac

    goto :goto_2b5

    :catchall_2ac
    move-exception v0

    .line 1625
    :try_start_2ad
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_2b0
    .catchall {:try_start_2ad .. :try_end_2b0} :catchall_2b0

    .line 1626
    :catchall_2b0
    const-string v0, "\u6d77\u62a5\u5df2\u751f\u6210\u5e76\u4fdd\u5b58\u5230\u76f8\u518c"

    invoke-static {v1, v0}, Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2b5
    :goto_2b5
    return-void
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1681
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/AuraPoster;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1682
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-object p0

    :catchall_b
    :cond_b
    return-object p2
.end method

.method private static styleModChip(Landroid/widget/TextView;Z)V
    .registers 6

    if-nez p0, :cond_3

    return-void

    .line 135
    :cond_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 136
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, v0

    .line 137
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, -0xd2900e

    if-eqz p1, :cond_1f

    move v3, v2

    goto :goto_22

    :cond_1f
    const v3, 0x26ffffff

    .line 138
    :goto_22
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v3, 0x1

    float-to-int v0, v0

    .line 139
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-eqz p1, :cond_2e

    goto :goto_31

    :cond_2e
    const v2, 0x33ffffff

    :goto_31
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 140
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_3b

    const/4 p1, -0x1

    goto :goto_3e

    :cond_3b
    const p1, -0x19000001

    .line 141
    :goto_3e
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    .line 284
    :cond_3
    sget-object v0, Laurabuyfix/AuraPoster;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/AuraPoster$3;

    invoke-direct {v1, p0, p1}, Laurabuyfix/AuraPoster$3;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static unescapeXml(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 656
    :cond_4
    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&lt;"

    const-string v1, "<"

    .line 657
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

    return-object p0
.end method
