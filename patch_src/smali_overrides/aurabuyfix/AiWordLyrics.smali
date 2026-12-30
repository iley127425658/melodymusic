.class public final Laurabuyfix/AiWordLyrics;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AiWordLyrics$Timing;,
        Laurabuyfix/AiWordLyrics$BorrowResult;,
        Laurabuyfix/AiWordLyrics$ParsedLine;
    }
.end annotation


# static fields
.field private static final CACHE_VERSION:I = 0x2

.field private static final CREDIT:Ljava/util/regex/Pattern;

.field private static final MATCH_WINDOW_MS:I = 0x5dc

.field private static final MIN_SIMILARITY:D = 0.65

.field private static final OFFSET_INLIER_MS:I = 0x4b0

.field private static final OFFSET_SEARCH_MS:I = 0x1388

.field private static final OPENING_PUNCT:Ljava/lang/String; = "(\uff08[\uff3b{\uff5b<\uff1c\u300c\u300e\u300a\u3008\u3010\u3016\u201c\u2018\"\'\u00ab\u2039"

.field private static final SECTION_LABEL:Ljava/util/regex/Pattern;

.field private static final SMALL_KANA:Ljava/lang/String; = "\u3041\u3043\u3045\u3047\u3049\u3083\u3085\u3087\u308e\u30a1\u30a3\u30a5\u30a7\u30a9\u30e3\u30e5\u30e7\u30ee\u30f5\u30f6\u3063\u30c3"

.field private static final bgLock:Ljava/lang/Object;

.field private static volatile bgRunningKey:Ljava/lang/String;

.field private static ctor:Ljava/lang/reflect/Constructor;

.field private static fA:Ljava/lang/reflect/Field;

.field private static fB:Ljava/lang/reflect/Field;

.field private static fC:Ljava/lang/reflect/Field;

.field private static fD:Ljava/lang/reflect/Field;

.field private static fE:Ljava/lang/reflect/Field;

.field private static fF:Ljava/lang/reflect/Field;

.field private static fG:Ljava/lang/reflect/Field;

.field private static fH:Ljava/lang/reflect/Field;

.field private static fI:Ljava/lang/reflect/Field;

.field private static fJ:Ljava/lang/reflect/Field;

.field private static fK:Ljava/lang/reflect/Field;

.field private static hi5Ref:Ljava/lang/ref/WeakReference;

.field private static final memCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile modelTried:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 33
    const-string v0, "^(?:(?:\u4f5c\\s*[\u8bcd\u8a5e\u66f2]|[\u7f16\u7de8]\\s*\u66f2|\u6f14\\s*\u5531|\u548c\\s*[\u58f0\u8072]|\u6df7\\s*\u97f3|\u5236\\s*\u4f5c\\s*\u4eba|\u88fd\\s*\u4f5c\\s*\u4eba|\u6b4c\\s*[\u8bcd\u8a5e]\\s*\u7ffb\\s*[\u8bd1\u8b6f]|lyrics|music|vocals?|arrangement|producer|translation)\\s*[:\uff1a]|(?:written|composed|produced|performed)\\s+by\\b)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/AiWordLyrics;->CREDIT:Ljava/util/regex/Pattern;

    .line 36
    const-string v0, "^\\[[^\\]]+\\]$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/AiWordLyrics;->SECTION_LABEL:Ljava/util/regex/Pattern;

    .line 49
    new-instance v0, Laurabuyfix/AiWordLyrics$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1, v2}, Laurabuyfix/AiWordLyrics$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/AiWordLyrics;->memCache:Ljava/util/LinkedHashMap;

    .line 53
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/AiWordLyrics;->bgLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 32
    invoke-static {p0, p1}, Laurabuyfix/AiWordLyrics;->writeDisk(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 32
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->borrowFromNetwork(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 32
    invoke-static {p0, p1}, Laurabuyfix/AiWordLyrics;->applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 32
    invoke-static {p0, p1, p2}, Laurabuyfix/AiWordLyrics;->remember(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Ljava/util/List;)V
    .locals 0

    .line 32
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->upgradeVisibleLyrics(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/Object;
    .locals 1

    .line 32
    sget-object v0, Laurabuyfix/AiWordLyrics;->bgLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Laurabuyfix/AiWordLyrics;->bgRunningKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 32
    sput-object p0, Laurabuyfix/AiWordLyrics;->bgRunningKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 32
    sget-object v0, Laurabuyfix/AiWordLyrics;->hi5Ref:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private static appendOpeningTail(Ljava/util/List;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;II)V"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 411
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 412
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    const/4 v0, 0x0

    .line 413
    aget p1, p1, v0

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 415
    :cond_0
    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method private static applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 209
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    .line 211
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz p1, :cond_0

    .line 212
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_0

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/AiWordLyrics$Timing;

    goto :goto_1

    :cond_0
    move-object v6, v5

    :goto_1
    if-eqz v6, :cond_5

    .line 213
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->hasNativeWord(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_4

    .line 214
    :cond_1
    invoke-static {p0, v3}, Laurabuyfix/AiWordLyrics;->nextStrictlyLaterStart(Ljava/util/List;I)Ljava/lang/Integer;

    move-result-object v7

    .line 215
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-eqz v7, :cond_2

    move-object v5, v7

    goto :goto_2

    .line 216
    :cond_2
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->endOf(Ljava/lang/Object;)I

    move-result v7

    if-le v7, v8, :cond_3

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->endOf(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 217
    :cond_3
    :goto_2
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v6, v7, v8, v5}, Laurabuyfix/AiWordLyrics;->sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_3

    .line 218
    :cond_4
    invoke-static {v4, v5}, Laurabuyfix/AiWordLyrics;->withTiming(Ljava/lang/Object;Laurabuyfix/AiWordLyrics$Timing;)Ljava/lang/Object;

    move-result-object v4

    :goto_3
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 213
    :cond_5
    :goto_4
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method static attachHi5View(Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 835
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/AiWordLyrics;->hi5Ref:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method private static borrowBestResult(Ljava/util/List;Ljava/util/List;)Laurabuyfix/AiWordLyrics$BorrowResult;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;)",
            "Laurabuyfix/AiWordLyrics$BorrowResult;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_25

    if-eqz v1, :cond_25

    .line 627
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_25

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_13

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 629
    :goto_0
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    return-object v2

    .line 632
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 633
    :goto_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v7

    const/4 v11, 0x2

    if-ge v6, v7, :cond_d

    .line 634
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 635
    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_4

    goto/16 :goto_4

    .line 636
    :cond_4
    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 637
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v13, v11, :cond_5

    goto/16 :goto_4

    .line 638
    :cond_5
    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v7

    const-wide/16 v13, 0x0

    const/4 v11, 0x0

    const v15, 0x7fffffff

    .line 641
    :goto_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v11, v3, :cond_b

    .line 642
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/AiWordLyrics$ParsedLine;

    if-eqz v3, :cond_a

    .line 643
    iget-object v2, v3, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    if-eqz v2, :cond_a

    iget-object v2, v3, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    iget-object v2, v2, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    array-length v2, v2

    if-nez v2, :cond_6

    goto :goto_3

    .line 644
    :cond_6
    iget v2, v3, Laurabuyfix/AiWordLyrics$ParsedLine;->start:I

    sub-int/2addr v2, v7

    .line 645
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/16 v8, 0x1388

    if-le v10, v8, :cond_7

    goto :goto_3

    .line 646
    :cond_7
    iget-object v3, v3, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Laurabuyfix/AiWordLyrics;->similarity(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v8

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    cmpg-double v3, v8, v17

    if-gez v3, :cond_8

    goto :goto_3

    :cond_8
    const-wide v19, 0x3fa999999999999aL    # 0.05

    add-double v21, v13, v19

    cmpl-double v3, v8, v21

    if-gtz v3, :cond_9

    sub-double v21, v8, v13

    .line 648
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->abs(D)D

    move-result-wide v21

    cmpg-double v3, v21, v19

    if-gtz v3, :cond_a

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-static {v15}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-ge v3, v10, :cond_a

    :cond_9
    move v15, v2

    move-wide v13, v8

    :cond_a
    :goto_3
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    goto :goto_2

    :cond_b
    const v2, 0x7fffffff

    if-eq v15, v2, :cond_c

    .line 653
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_4
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_d
    const v2, 0x7fffffff

    const/4 v3, 0x1

    if-ne v5, v3, :cond_e

    goto :goto_5

    :cond_e
    mul-int/lit8 v3, v5, 0x2

    add-int/lit8 v3, v3, 0x4

    .line 655
    div-int/lit8 v3, v3, 0x5

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 656
    :goto_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, v3, :cond_f

    const/4 v6, 0x0

    return-object v6

    .line 658
    :cond_f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    new-array v7, v6, [I

    const/4 v8, 0x0

    :goto_6
    if-ge v8, v6, :cond_10

    .line 659
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 660
    :cond_10
    invoke-static {v7}, Ljava/util/Arrays;->sort([I)V

    .line 661
    div-int/lit8 v4, v6, 0x2

    aget v4, v7, v4

    .line 662
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v6, :cond_12

    .line 663
    aget v10, v7, v9

    sub-int v12, v10, v4

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/16 v13, 0x4b0

    if-gt v12, v13, :cond_11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 664
    :cond_12
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v4

    if-ge v4, v3, :cond_13

    const/4 v3, 0x0

    return-object v3

    .line 665
    :cond_13
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    div-int/2addr v3, v11

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 667
    invoke-static/range {p0 .. p0}, Laurabuyfix/AiWordLyrics;->detectLanguage(Ljava/util/List;)I

    move-result v4

    .line 670
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 671
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    .line 673
    :goto_8
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v13

    if-ge v8, v13, :cond_21

    .line 674
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 675
    invoke-static {v13}, Laurabuyfix/AiWordLyrics;->hasNativeWord(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_20

    invoke-static {v13}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_14

    move/from16 v28, v5

    move-object v11, v6

    move v6, v9

    move/from16 v27, v10

    const/4 v2, 0x0

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    goto/16 :goto_e

    .line 676
    :cond_14
    invoke-static {v13}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 677
    invoke-static {v14}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 678
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_15

    const/4 v2, 0x0

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v28, v5

    move-object v11, v6

    move v6, v9

    move/from16 v27, v10

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    goto/16 :goto_f

    .line 679
    :cond_15
    invoke-static {v13}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v13}, Laurabuyfix/AiWordLyrics;->endOf(Ljava/lang/Object;)I

    move-result v21

    const/4 v13, -0x1

    const-wide/high16 v19, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    move v11, v10

    move/from16 v27, v11

    const v26, 0x7fffffff

    .line 684
    :goto_9
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v11, v10, :cond_1c

    .line 685
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/AiWordLyrics$ParsedLine;

    if-nez v10, :cond_17

    move/from16 v28, v5

    move-object/from16 v29, v6

    :cond_16
    :goto_a
    move v6, v9

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    goto :goto_b

    :cond_17
    move/from16 v28, v5

    .line 687
    iget v5, v10, Laurabuyfix/AiWordLyrics$ParsedLine;->start:I

    sub-int/2addr v5, v3

    sub-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    move-object/from16 v29, v6

    const/16 v6, 0x5dc

    if-le v5, v6, :cond_18

    .line 689
    iget v5, v10, Laurabuyfix/AiWordLyrics$ParsedLine;->start:I

    sub-int/2addr v5, v3

    add-int/lit16 v6, v2, 0x5dc

    if-le v5, v6, :cond_16

    goto :goto_c

    .line 692
    :cond_18
    iget-object v6, v10, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    if-eqz v6, :cond_16

    iget-object v6, v10, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    iget-object v6, v6, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    array-length v6, v6

    if-nez v6, :cond_19

    goto :goto_a

    .line 693
    :cond_19
    iget-object v6, v10, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-static {v6}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v15, v6}, Laurabuyfix/AiWordLyrics;->similarity(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v22

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    cmpg-double v6, v22, v17

    if-gez v6, :cond_1a

    move v6, v9

    goto :goto_b

    :cond_1a
    const-wide v24, 0x408f400000000000L    # 1000.0

    mul-double v22, v22, v24

    move v6, v9

    int-to-double v9, v5

    const-wide/high16 v24, 0x3fd0000000000000L    # 0.25

    mul-double v9, v9, v24

    sub-double v22, v22, v9

    cmpl-double v9, v22, v19

    if-lez v9, :cond_1b

    move/from16 v26, v5

    move v13, v11

    move-wide/from16 v19, v22

    :cond_1b
    :goto_b
    add-int/lit8 v11, v11, 0x1

    move v9, v6

    move/from16 v5, v28

    move-object/from16 v6, v29

    goto :goto_9

    :cond_1c
    move/from16 v28, v5

    move-object/from16 v29, v6

    :goto_c
    move v6, v9

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    if-gez v13, :cond_1d

    const/4 v5, 0x0

    .line 702
    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v5

    :goto_d
    move-object/from16 v11, v29

    goto :goto_f

    .line 704
    :cond_1d
    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/AiWordLyrics$ParsedLine;

    .line 705
    invoke-static {v0, v8}, Laurabuyfix/AiWordLyrics;->nextStrictlyLaterStart(Ljava/util/List;I)Ljava/lang/Integer;

    move-result-object v24

    move-object/from16 v19, v14

    move/from16 v20, v2

    move-object/from16 v22, v5

    move/from16 v23, v3

    move/from16 v25, v4

    .line 706
    invoke-static/range {v19 .. v25}, Laurabuyfix/AiWordLyrics;->remapTiming(Ljava/lang/String;IILaurabuyfix/AiWordLyrics$ParsedLine;ILjava/lang/Integer;I)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v2

    if-nez v2, :cond_1e

    const/4 v9, 0x0

    .line 707
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v9

    goto :goto_d

    :cond_1e
    add-int/lit8 v10, v13, 0x1

    add-int/lit8 v9, v6, 0x1

    .line 710
    iget-object v5, v5, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    add-int/lit8 v12, v12, 0x1

    .line 711
    :cond_1f
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v11, v29

    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 712
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto :goto_10

    :cond_20
    move/from16 v28, v5

    move-object v11, v6

    move v6, v9

    move/from16 v27, v10

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    const/4 v2, 0x0

    .line 675
    :goto_e
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_f
    move v9, v6

    move/from16 v10, v27

    :goto_10
    add-int/lit8 v8, v8, 0x1

    move-object v6, v11

    move/from16 v5, v28

    const v2, 0x7fffffff

    const/4 v11, 0x2

    goto/16 :goto_8

    :cond_21
    move/from16 v28, v5

    move-object v11, v6

    move v6, v9

    const/4 v2, 0x0

    mul-int/lit8 v9, v6, 0x2

    move/from16 v3, v28

    if-ge v9, v3, :cond_22

    return-object v2

    .line 715
    :cond_22
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_23

    .line 716
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 717
    :cond_23
    invoke-static {v1}, Ljava/util/Arrays;->sort([I)V

    if-nez v0, :cond_24

    const/4 v3, 0x0

    goto :goto_12

    :cond_24
    const/4 v2, 0x2

    .line 718
    div-int/2addr v0, v2

    aget v3, v1, v0

    .line 719
    :goto_12
    new-instance v0, Laurabuyfix/AiWordLyrics$BorrowResult;

    invoke-direct {v0, v7, v6, v12, v3}, Laurabuyfix/AiWordLyrics$BorrowResult;-><init>(Ljava/util/List;III)V

    return-object v0

    :cond_25
    :goto_13
    move-object v0, v2

    return-object v0
.end method

.method private static borrowFromNetwork(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation

    .line 881
    const-string v0, "ai_word_borrow_catalog"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 882
    :cond_0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v0

    .line 883
    iget-object v2, v0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iget-object v0, v0, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 884
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    return-object v1

    .line 886
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x2

    .line 888
    :try_start_0
    invoke-static {v2, v0, v4}, Laurabuyfix/AiWordLyrics;->fetchKugouCandidates(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v5

    .line 889
    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 892
    :catchall_0
    :try_start_1
    invoke-static {v2, v0, v4}, Laurabuyfix/AiWordLyrics;->searchNeteaseIds(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 893
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 894
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->fetchTtml(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 895
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 900
    :catchall_1
    :cond_3
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v1

    :catchall_2
    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 902
    :try_start_2
    invoke-static {p0, v3}, Laurabuyfix/AiWordLyrics;->borrowBestResult(Ljava/util/List;Ljava/util/List;)Laurabuyfix/AiWordLyrics$BorrowResult;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    if-eqz v2, :cond_7

    .line 904
    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    if-gt v4, v5, :cond_7

    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    if-ne v4, v5, :cond_6

    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->matched:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->matched:I

    if-gt v4, v5, :cond_7

    :cond_6
    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    if-ne v4, v5, :cond_4

    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->matched:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->matched:I

    if-ne v4, v5, :cond_4

    iget v4, v3, Laurabuyfix/AiWordLyrics$BorrowResult;->medianErr:I

    iget v5, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->medianErr:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ge v4, v5, :cond_4

    :cond_7
    move-object v2, v3

    goto :goto_1

    :cond_8
    if-eqz v2, :cond_9

    .line 912
    iget-object v1, v2, Laurabuyfix/AiWordLyrics$BorrowResult;->timings:Ljava/util/List;

    :cond_9
    return-object v1
.end method

.method public static borrowWordTiming(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;)",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation

    .line 621
    invoke-static {p0, p1}, Laurabuyfix/AiWordLyrics;->borrowBestResult(Ljava/util/List;Ljava/util/List;)Laurabuyfix/AiWordLyrics$BorrowResult;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 622
    iget-object p0, p0, Laurabuyfix/AiWordLyrics$BorrowResult;->timings:Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static decodeKrcEscapes(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 1187
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1188
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5c

    if-ne v2, v3, :cond_0

    add-int/lit8 v3, v1, 0x4

    .line 1189
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    add-int/lit8 v4, v1, 0x1

    add-int/lit8 v5, v1, 0x5

    .line 1191
    :try_start_0
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-char v4, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v1, v3

    goto :goto_1

    .line 1196
    :catchall_0
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1198
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static detectLanguage(Ljava/util/List;)I
    .locals 12

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    move v6, v5

    .line 358
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v1, v7, :cond_7

    .line 359
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 360
    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_3

    .line 361
    :cond_0
    sget-object v8, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {v7, v8}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v7

    move v8, v0

    .line 362
    :goto_1
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_6

    .line 363
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 364
    invoke-static {v9}, Ljava/lang/Character;->isLetter(C)Z

    move-result v10

    if-nez v10, :cond_1

    goto :goto_2

    .line 365
    :cond_1
    invoke-static {v9}, Laurabuyfix/AiWordLyrics;->isKana(C)Z

    move-result v10

    if-eqz v10, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    const/16 v10, 0x4e00

    if-lt v9, v10, :cond_3

    const v10, 0x9fff

    if-gt v9, v10, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 367
    :cond_3
    invoke-static {v9}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v10

    sget-object v11, Ljava/lang/Character$UnicodeBlock;->HANGUL_SYLLABLES:Ljava/lang/Character$UnicodeBlock;

    if-ne v10, v11, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    const/16 v10, 0x24f

    if-ge v9, v10, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_7
    add-int p0, v2, v3

    add-int/2addr p0, v4

    add-int/2addr p0, v5

    add-int/2addr p0, v6

    const/4 v1, 0x3

    if-nez p0, :cond_8

    return v1

    :cond_8
    const/4 v6, 0x1

    if-lez v2, :cond_9

    mul-int/lit8 v7, v2, 0x8

    if-lt v7, p0, :cond_9

    return v6

    :cond_9
    if-le v3, v4, :cond_a

    if-le v3, v5, :cond_a

    mul-int/lit8 v7, v3, 0x2

    if-lt v7, p0, :cond_a

    return v0

    :cond_a
    if-le v4, v3, :cond_b

    if-le v4, v5, :cond_b

    const/4 v0, 0x2

    mul-int/2addr v4, v0

    if-lt v4, p0, :cond_b

    return v0

    :cond_b
    if-lez v2, :cond_c

    return v6

    :cond_c
    return v1
.end method

.method private static detectLanguageForLine(Ljava/lang/String;)I
    .locals 7

    if-eqz p0, :cond_8

    .line 382
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    move v4, v3

    .line 384
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v1, v5, :cond_4

    .line 385
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 386
    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->isKana(C)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/16 v6, 0x4e00

    if-lt v5, v6, :cond_2

    const v6, 0x9fff

    if-gt v5, v6, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const/16 v6, 0x24f

    if-ge v5, v6, :cond_3

    .line 388
    invoke-static {v5}, Ljava/lang/Character;->isLetter(C)Z

    move-result v5

    if-eqz v5, :cond_3

    add-int/lit8 v4, v4, 0x1

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-lez v2, :cond_5

    mul-int/lit8 p0, v2, 0x4

    add-int/2addr v2, v3

    add-int/2addr v2, v4

    if-lt p0, v2, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    if-lt v3, v4, :cond_6

    return v0

    :cond_6
    if-lez v4, :cond_7

    const/4 v0, 0x2

    :cond_7
    return v0

    :cond_8
    :goto_2
    const/4 p0, 0x3

    return p0
.end method

.method private static diskFile(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 270
    new-instance v0, Ljava/io/File;

    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ai-word-lyrics"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 271
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 272
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Laurabuyfix/HubEnv;->md5Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static endOf(Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x0

    .line 111
    :try_start_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    sget-object v1, Laurabuyfix/AiWordLyrics;->fE:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static enrich(Ljava/util/List;)Ljava/util/List;
    .locals 6

    if-eqz p0, :cond_6

    .line 151
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 152
    :cond_0
    const-string v0, "ai_word_lyrics_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p0

    .line 153
    :cond_1
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->hasNativeWordTiming(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 154
    :cond_2
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->fingerprint(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 155
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->songCacheKey(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 156
    invoke-static {v1, v0, p0}, Laurabuyfix/AiWordLyrics;->lookupCache(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    return-object v2

    .line 160
    :cond_3
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->localTimings(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 161
    invoke-static {p0, v2}, Laurabuyfix/AiWordLyrics;->applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 162
    invoke-static {v1, v0, v2}, Laurabuyfix/AiWordLyrics;->remember(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 165
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ":"

    if-eqz v3, :cond_4

    .line 166
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    if-ne v3, v5, :cond_4

    .line 168
    invoke-static {v1, v0, p0}, Laurabuyfix/AiWordLyrics;->scheduleBorrow(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 170
    :cond_4
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->borrowFromNetwork(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 172
    invoke-static {p0, v3}, Laurabuyfix/AiWordLyrics;->applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 173
    invoke-static {v1, v0, v2}, Laurabuyfix/AiWordLyrics;->remember(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 174
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Laurabuyfix/AiWordLyrics;->writeDiskAsync(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object v2

    .line 178
    :cond_5
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Laurabuyfix/AiWordLyrics;->writeDiskAsync(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v2

    :catchall_0
    :cond_6
    :goto_1
    return-object p0
.end method

.method private static declared-synchronized ensureModel()Z
    .locals 14

    const-class v0, Laurabuyfix/AiWordLyrics;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-boolean v1, Laurabuyfix/AiWordLyrics;->modelTried:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    sget-object v1, Laurabuyfix/AiWordLyrics;->ctor:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    move v2, v3

    :cond_0
    monitor-exit v0

    return v2

    .line 74
    :cond_1
    :try_start_1
    sput-boolean v3, Laurabuyfix/AiWordLyrics;->modelTried:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 76
    :try_start_2
    const-string v1, "iy3"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 77
    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/lang/String;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v10, [I

    const-class v11, [I

    const-class v12, [I

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v4 .. v13}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->ctor:Ljava/lang/reflect/Constructor;

    .line 79
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 80
    const-string v4, "a"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fA:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 81
    const-string v4, "b"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fB:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 82
    const-string v4, "c"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fC:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 83
    const-string v4, "d"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fD:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 84
    const-string v4, "e"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fE:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 85
    const-string v4, "f"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fF:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 86
    const-string v4, "g"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fG:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 87
    const-string v4, "h"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fH:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 88
    const-string v4, "i"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fI:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 89
    const-string v4, "j"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AiWordLyrics;->fJ:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 90
    const-string v4, "k"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/AiWordLyrics;->fK:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 91
    monitor-exit v0

    return v3

    :catchall_0
    const/4 v1, 0x0

    .line 93
    :try_start_3
    sput-object v1, Laurabuyfix/AiWordLyrics;->ctor:Ljava/lang/reflect/Constructor;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 94
    monitor-exit v0

    return v2

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static evenTiming(Ljava/util/List;II)Laurabuyfix/AiWordLyrics$Timing;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;II)",
            "Laurabuyfix/AiWordLyrics$Timing;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 466
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move/from16 v3, p2

    int-to-long v3, v3

    move/from16 v5, p1

    int-to-long v5, v5

    sub-long/2addr v3, v5

    int-to-long v7, v1

    .line 467
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 468
    new-array v9, v1, [I

    new-array v10, v1, [I

    new-array v11, v1, [I

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v1, :cond_2

    int-to-long v14, v13

    mul-long/2addr v14, v3

    .line 470
    div-long/2addr v14, v7

    add-long/2addr v14, v5

    long-to-int v14, v14

    aput v14, v9, v13

    add-int/lit8 v14, v13, 0x1

    move v15, v13

    int-to-long v12, v14

    mul-long/2addr v12, v3

    .line 471
    div-long/2addr v12, v7

    add-long/2addr v12, v5

    long-to-int v12, v12

    aput v12, v10, v15

    .line 472
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v12

    move v13, v15

    if-ge v13, v12, :cond_0

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    aget v12, v12, v2

    goto :goto_1

    :cond_0
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v12, 0x0

    goto :goto_1

    :cond_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v12

    sub-int/2addr v12, v2

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    aget v12, v12, v2

    :goto_1
    aput v12, v11, v13

    move v13, v14

    goto :goto_0

    .line 474
    :cond_2
    new-instance v0, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v0, v9, v10, v11}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    return-object v0
.end method

.method private static fetchKugouCandidates(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;>;"
        }
    .end annotation

    .line 944
    const-string v0, "http://lyrics.kugou.com/"

    .line 0
    const-string v1, "http://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword="

    .line 944
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 946
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "UTF-8"

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 947
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0xbb8

    const/4 v3, 0x0

    invoke-static {p1, v1, v0, v3}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 948
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "info"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 949
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_4

    .line 950
    :cond_0
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 951
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move-object v7, v3

    move v6, v5

    .line 953
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    const/4 v9, 0x6

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v9, ""

    if-ge v6, v8, :cond_2

    .line 954
    :try_start_1
    invoke-virtual {p1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 955
    const-string v10, "songname"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 956
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v7, :cond_1

    move-object v7, v8

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 960
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_4

    move p0, v5

    .line 961
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge p0, v6, :cond_4

    .line 962
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 963
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 966
    :cond_4
    :goto_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p0

    if-ge v5, p0, :cond_8

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    if-ge p0, p2, :cond_8

    .line 967
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 968
    const-string p1, "id"

    invoke-virtual {p0, p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v6, "accesskey"

    invoke-virtual {p0, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 969
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v6, :cond_5

    goto :goto_3

    .line 971
    :cond_5
    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "http://lyrics.kugou.com/download?ver=1&client=pc&id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&accesskey="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&fmt=krc&charset=utf8"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1, v0, v3}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 972
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "content"

    invoke-virtual {p1, p0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 973
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6

    goto :goto_3

    .line 974
    :cond_6
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object p1

    const-string v6, "\n"

    invoke-virtual {p0, v6, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0

    .line 975
    new-instance p1, Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->inflate([B)[B

    move-result-object p0

    const-string v6, "GB18030"

    invoke-direct {p1, p0, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 976
    invoke-static {p1}, Laurabuyfix/AiWordLyrics;->parseKrc(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 977
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v6, 0x3

    if-lt p1, v6, :cond_7

    invoke-interface {v2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_7
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :catchall_1
    :cond_8
    :goto_4
    return-object v2
.end method

.method private static fetchKugouKrc(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;"
        }
    .end annotation

    .line 1093
    const-string v0, "http://lyrics.kugou.com/"

    .line 0
    const-string v1, "http://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword="

    .line 1093
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-static {p1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1094
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/16 v2, 0xbb8

    invoke-static {p1, v2, v0, v1}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1095
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "info"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1096
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 1097
    :cond_0
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    .line 1098
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1099
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x5

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, ""

    if-ge v3, v5, :cond_2

    .line 1100
    :try_start_1
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1101
    const-string v7, "songname"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v4, v5

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v4, :cond_3

    .line 1103
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1104
    :cond_3
    const-string p0, "id"

    invoke-virtual {v4, p0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "accesskey"

    invoke-virtual {v4, p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1105
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    .line 1106
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://lyrics.kugou.com/download?ver=1&client=pc&id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&accesskey="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&fmt=krc&charset=utf8"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1107
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "content"

    invoke-virtual {p1, p0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1108
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p0, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0

    .line 1109
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->inflate([B)[B

    move-result-object p0

    .line 1110
    new-instance p1, Ljava/lang/String;

    const-string v0, "GB18030"

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 1111
    invoke-static {p1}, Laurabuyfix/AiWordLyrics;->parseKrc(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 1105
    :cond_5
    :goto_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1096
    :cond_6
    :goto_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 1112
    :catchall_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static fetchTtml(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;"
        }
    .end annotation

    .line 1009
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://raw.githubusercontent.com/amll-dev/amll-ttml-db/main/ncm-lyrics/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".ttml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://cdn.jsdelivr.net/gh/amll-dev/amll-ttml-db@main/ncm-lyrics/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_2

    .line 1013
    aget-object v1, p0, v0

    const/16 v2, 0xdac

    const/4 v3, 0x0

    .line 1015
    :try_start_0
    invoke-static {v1, v2, v3, v3}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1016
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x28

    if-ge v2, v3, :cond_0

    goto :goto_1

    .line 1017
    :cond_0
    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->parseTtml(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1018
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x3

    if-lt v2, v3, :cond_1

    return-object v1

    :catchall_0
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1021
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static fingerprint(Ljava/util/List;)Ljava/lang/String;
    .locals 3

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 342
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 343
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/HubEnv;->md5Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hasNativeWord(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    .line 116
    :try_start_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    sget-object v1, Laurabuyfix/AiWordLyrics;->fJ:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_1
    :goto_0
    return v0
.end method

.method public static hasNativeWordTiming(Ljava/util/List;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 122
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    move v2, v1

    move v3, v2

    .line 124
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    .line 125
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 126
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 128
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->hasNativeWord(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-lez v2, :cond_4

    mul-int/lit8 v3, v3, 0x2

    if-lt v3, v2, :cond_4

    const/4 v0, 0x1

    :cond_4
    :goto_2
    return v0
.end method

.method private static inflate([B)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1116
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 1117
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 1118
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x8

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p0, 0x1000

    .line 1119
    new-array p0, p0, [B

    .line 1120
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1121
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    if-nez v2, :cond_0

    .line 1122
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 1123
    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1125
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 1126
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static isAttachPunctuation(C)Z
    .locals 1

    .line 403
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isKana(C)Z
    .locals 1

    const/16 v0, 0x3040

    if-lt p0, v0, :cond_0

    const/16 v0, 0x309f

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x30a0

    if-lt p0, v0, :cond_2

    const/16 v0, 0x30ff

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isLatinWordChar(C)Z
    .locals 1

    .line 400
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24f

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x27

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2019

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isOpeningPunct(C)Z
    .locals 1

    .line 407
    const-string v0, "(\uff08[\uff3b{\uff5b<\uff1c\u300c\u300e\u300a\u3008\u3010\u3016\u201c\u2018\"\'\u00ab\u2039"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSungText(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 348
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 349
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 350
    :cond_1
    sget-object v1, Laurabuyfix/AiWordLyrics;->CREDIT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_4

    sget-object v1, Laurabuyfix/AiWordLyrics;->SECTION_LABEL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v0

    .line 351
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0
.end method

.method private static letters(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 477
    const-string p0, ""

    :cond_0
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 479
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 480
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 481
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 483
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static localTimings(Ljava/util/List;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 187
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_6

    .line 189
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 190
    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 191
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 192
    :cond_0
    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v5

    .line 193
    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->endOf(Ljava/lang/Object;)I

    move-result v3

    add-int/lit8 v6, v2, 0x1

    :goto_1
    const/16 v7, 0x320

    if-ge v6, v1, :cond_4

    .line 196
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v8

    if-le v8, v5, :cond_3

    if-le v3, v5, :cond_1

    sub-int v6, v3, v8

    if-le v6, v7, :cond_4

    :cond_1
    add-int/lit8 v3, v8, -0x1e

    if-le v3, v5, :cond_2

    goto :goto_2

    :cond_2
    move v3, v8

    goto :goto_2

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 202
    :cond_4
    :goto_2
    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->detectLanguageForLine(Ljava/lang/String;)I

    move-result v6

    invoke-static {v4, v6}, Laurabuyfix/AiWordLyrics;->tokenizeSpans(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v4

    if-le v3, v5, :cond_5

    goto :goto_3

    .line 203
    :cond_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    mul-int/lit16 v3, v3, 0xb4

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v3, v5

    :goto_3
    invoke-static {v4, v5, v3}, Laurabuyfix/AiWordLyrics;->evenTiming(Ljava/util/List;II)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method private static lookupCache(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 231
    sget-object v0, Laurabuyfix/AiWordLyrics;->memCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 232
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_0

    .line 233
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    :cond_0
    if-eqz v1, :cond_1

    .line 235
    invoke-static {p2, v1}, Laurabuyfix/AiWordLyrics;->reuseTimed(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 236
    monitor-exit v0

    return-object v1

    .line 238
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/AiWordLyrics;->readDiskTimings(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 241
    invoke-static {p2, v0}, Laurabuyfix/AiWordLyrics;->applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 242
    invoke-static {p0, p1, p2}, Laurabuyfix/AiWordLyrics;->remember(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object p2

    :cond_2
    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    .line 238
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static nextStrictlyLaterStart(Ljava/util/List;I)Ljava/lang/Integer;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-ltz p1, :cond_3

    .line 514
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_1

    .line 515
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v1

    :cond_1
    :goto_0
    add-int/lit8 p1, p1, 0x1

    .line 516
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_3

    .line 517
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 518
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 519
    :cond_2
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v2

    if-le v2, v1, :cond_1

    .line 520
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public static onHiSetLines(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 840
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->attachHi5View(Ljava/lang/Object;)V

    .line 841
    invoke-static {p1}, Laurabuyfix/AiWordLyrics;->enrich(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p1, p0

    .line 843
    :cond_0
    invoke-static {p1}, Laurabuyfix/IntroDots;->setLines(Ljava/util/List;)V

    return-object p0
.end method

.method static parseKrc(Ljava/lang/String;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;"
        }
    .end annotation

    .line 1130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1131
    const-string v1, "\r?\n"

    move-object/from16 v2, p0

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1132
    const-string v2, "<(\\d+),(\\d+),[^>]*>"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 1133
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_8

    aget-object v6, v1, v5

    .line 1134
    const-string v7, "["

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    :catchall_0
    :goto_1
    move-object/from16 v18, v1

    move-object/from16 v20, v2

    goto/16 :goto_6

    :cond_0
    const/16 v7, 0x5d

    .line 1135
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    const/4 v8, 0x1

    if-gt v7, v8, :cond_1

    goto :goto_1

    .line 1137
    :cond_1
    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 1138
    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1139
    array-length v10, v9

    const/4 v11, 0x3

    if-ge v10, v11, :cond_2

    goto :goto_1

    .line 1142
    :cond_2
    :try_start_0
    aget-object v10, v9, v4

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    aget-object v11, v9, v8

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    const/4 v12, 0x2

    aget-object v9, v9, v12

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v13, v10

    const-wide/32 v15, 0xea60

    mul-long/2addr v13, v15

    int-to-long v10, v11

    const-wide/16 v15, 0x3e8

    mul-long/2addr v10, v15

    add-long/2addr v13, v10

    int-to-long v9, v9

    add-long/2addr v13, v9

    .line 1146
    invoke-virtual {v2, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 1147
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1148
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    add-int/lit8 v7, v7, 0x1

    .line 1150
    :goto_2
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v16

    if-eqz v16, :cond_5

    .line 1151
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    .line 1152
    const-string v12, ""

    const-string v8, "<[^>]*>"

    if-le v4, v7, :cond_3

    .line 1153
    invoke-virtual {v6, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1154
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_3

    .line 1155
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v7

    const/16 v17, 0x1

    add-int/lit8 v7, v7, -0x1

    move-object/from16 v18, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v19

    move-object/from16 v20, v2

    add-int/lit8 v2, v19, -0x1

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->decodeKrcEscapes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v10, v7, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    move-object/from16 v18, v1

    move-object/from16 v20, v2

    :goto_3
    const/4 v1, 0x1

    .line 1158
    invoke-virtual {v9, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const/4 v4, 0x2

    invoke-virtual {v9, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v21

    .line 1159
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->end()I

    move-result v7

    const/16 v4, 0x3c

    .line 1160
    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 1161
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v19

    if-ltz v4, :cond_4

    goto :goto_4

    :cond_4
    move/from16 v4, v19

    .line 1163
    :goto_4
    invoke-virtual {v6, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v8, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->decodeKrcEscapes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1164
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-long/2addr v1, v13

    .line 1165
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-long v1, v1, v21

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v4

    move-object/from16 v1, v18

    move-object/from16 v2, v20

    const/4 v4, 0x0

    const/4 v8, 0x1

    const/4 v12, 0x2

    goto/16 :goto_2

    :cond_5
    move-object/from16 v18, v1

    move-object/from16 v20, v2

    .line 1168
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_6

    .line 1169
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1170
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [I

    const/4 v7, 0x0

    .line 1171
    :goto_5
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 1172
    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->intValue()I

    move-result v8

    aput v8, v2, v7

    .line 1173
    invoke-interface {v15, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->intValue()I

    move-result v8

    aput v8, v4, v7

    .line 1174
    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1175
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    aput v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 1177
    :cond_7
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-interface {v15, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->intValue()I

    move-result v7

    .line 1178
    new-instance v8, Laurabuyfix/AiWordLyrics$ParsedLine;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    long-to-int v9, v13

    add-int/lit16 v10, v9, 0x12c

    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-direct {v8, v1, v9, v7}, Laurabuyfix/AiWordLyrics$ParsedLine;-><init>(Ljava/lang/String;II)V

    .line 1179
    new-instance v1, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v1, v2, v4, v6}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    iput-object v1, v8, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    .line 1180
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v18

    move-object/from16 v2, v20

    const/4 v4, 0x0

    goto/16 :goto_0

    :cond_8
    return-object v0
.end method

.method private static parseTimeSec(Ljava/lang/String;)D
    .locals 9

    const-wide/16 v0, 0x0

    .line 1082
    :try_start_0
    const-string v2, "ms"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0

    .line 1083
    :cond_0
    const-string v2, "s"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1084
    :cond_1
    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1086
    array-length v2, p0

    move-wide v4, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v6, p0, v3

    const-wide/high16 v7, 0x404e000000000000L    # 60.0

    mul-double/2addr v4, v7

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-double/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-wide v4

    :catchall_0
    return-wide v0
.end method

.method static parseTtml(Ljava/lang/String;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$ParsedLine;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1025
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1026
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    const/4 v2, 0x1

    .line 1027
    invoke-virtual {v1, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    .line 1028
    const-string v3, "http://apache.org/xml/features/nonvalidating/load-external-dtd"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V

    .line 1029
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const-string v5, "UTF-8"

    move-object/from16 v6, p0

    invoke-virtual {v6, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v1

    .line 1030
    const-string v3, "*"

    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    move v3, v4

    .line 1031
    :goto_0
    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-ge v3, v5, :cond_e

    .line 1032
    invoke-interface {v1, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    check-cast v5, Lorg/w3c/dom/Element;

    .line 1033
    invoke-interface {v5}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_0
    invoke-interface {v5}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v6

    .line 1034
    :goto_1
    const-string v7, "p"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    :goto_2
    move-object/from16 p0, v1

    move v6, v2

    goto/16 :goto_a

    .line 1035
    :cond_1
    const-string v6, "begin"

    invoke-interface {v5, v6}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    .line 1036
    :cond_2
    invoke-interface {v5, v6}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/AiWordLyrics;->parseTimeSec(Ljava/lang/String;)D

    move-result-wide v7

    const-wide v9, 0x408f400000000000L    # 1000.0

    mul-double/2addr v7, v9

    double-to-int v7, v7

    .line 1037
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1038
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1039
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1040
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 1041
    invoke-interface {v5}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v14

    move v15, v4

    .line 1042
    :goto_3
    invoke-interface {v14}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    const-string v9, "end"

    if-ge v15, v4, :cond_8

    .line 1043
    invoke-interface {v14, v15}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    .line 1044
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v10

    if-eq v10, v2, :cond_4

    :cond_3
    :goto_4
    move-object/from16 p0, v1

    move-object/from16 v18, v6

    goto/16 :goto_6

    .line 1045
    :cond_4
    check-cast v4, Lorg/w3c/dom/Element;

    .line 1046
    invoke-interface {v4}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v10

    .line 1047
    const-string v2, "span"

    invoke-virtual {v10, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "s"

    invoke-virtual {v10, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_4

    .line 1048
    :cond_5
    invoke-interface {v4, v6}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1049
    invoke-interface {v4}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v4

    .line 1050
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_3

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_6

    goto :goto_4

    .line 1051
    :cond_6
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->parseTimeSec(Ljava/lang/String;)D

    move-result-wide v18

    move-object/from16 p0, v1

    const-wide v16, 0x408f400000000000L    # 1000.0

    mul-double v1, v18, v16

    double-to-long v1, v1

    .line 1052
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_7

    invoke-static {v9}, Laurabuyfix/AiWordLyrics;->parseTimeSec(Ljava/lang/String;)D

    move-result-wide v9

    mul-double v9, v9, v16

    double-to-long v9, v9

    goto :goto_5

    :cond_7
    const-wide/16 v9, 0xfa

    add-long/2addr v9, v1

    :goto_5
    move-object/from16 v18, v6

    .line 1053
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    .line 1054
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1055
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    .line 1056
    filled-new-array {v6, v4}, [I

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1057
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p0

    move-object/from16 v6, v18

    const/4 v2, 0x1

    const-wide v9, 0x408f400000000000L    # 1000.0

    goto/16 :goto_3

    :cond_8
    move-object/from16 p0, v1

    .line 1059
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1060
    invoke-interface {v5}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 1061
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_a

    .line 1062
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1063
    invoke-interface {v5, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9

    invoke-interface {v5, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->parseTimeSec(Ljava/lang/String;)D

    move-result-wide v4

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, v8

    double-to-long v4, v4

    goto :goto_7

    :cond_9
    int-to-long v4, v7

    const-wide/16 v8, 0x7d0

    add-long/2addr v4, v8

    .line 1064
    :goto_7
    new-instance v2, Laurabuyfix/AiWordLyrics$ParsedLine;

    long-to-int v4, v4

    invoke-direct {v2, v1, v7, v4}, Laurabuyfix/AiWordLyrics$ParsedLine;-><init>(Ljava/lang/String;II)V

    .line 1065
    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->detectLanguageForLine(Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v5}, Laurabuyfix/AiWordLyrics;->tokenizeSpans(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v7, v4}, Laurabuyfix/AiWordLyrics;->evenTiming(Ljava/util/List;II)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v1

    iput-object v1, v2, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    .line 1066
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const/4 v6, 0x1

    goto/16 :goto_a

    .line 1070
    :cond_b
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [I

    const/4 v6, 0x0

    .line 1071
    :goto_8
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_c

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    long-to-int v10, v14

    aput v10, v1, v6

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    long-to-int v10, v14

    aput v10, v2, v6

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [I

    const/4 v14, 0x1

    aget v10, v10, v14

    aput v10, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 1072
    :cond_c
    invoke-interface {v5, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_d

    invoke-interface {v5, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->parseTimeSec(Ljava/lang/String;)D

    move-result-wide v5

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v5, v8

    double-to-long v5, v5

    move-wide v8, v5

    const/4 v6, 0x1

    goto :goto_9

    :cond_d
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 1073
    :goto_9
    new-instance v5, Laurabuyfix/AiWordLyrics$ParsedLine;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    long-to-int v8, v8

    invoke-direct {v5, v10, v7, v8}, Laurabuyfix/AiWordLyrics$ParsedLine;-><init>(Ljava/lang/String;II)V

    .line 1074
    new-instance v7, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v7, v1, v2, v4}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    iput-object v7, v5, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    .line 1075
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, p0

    move v2, v6

    const/4 v4, 0x0

    goto/16 :goto_0

    :cond_e
    return-object v0
.end method

.method private static readDiskTimings(Ljava/lang/String;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation

    .line 314
    const-string v0, "ce"

    const-string v1, "se"

    const-string v2, "ss"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->diskFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 315
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_0

    return-object v3

    .line 316
    :cond_0
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/HubEnv;->readFileBytes(Ljava/io/File;)[B

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 317
    const-string v5, "v"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object v3

    .line 318
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string v7, "savedAt"

    const-wide/16 v8, 0x0

    invoke-virtual {v4, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    sub-long/2addr v5, v10

    cmp-long v7, v5, v8

    if-ltz v7, :cond_6

    const-wide v7, 0x9a7ec800L

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    goto :goto_3

    .line 320
    :cond_2
    const-string p0, "lines"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 321
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    .line 322
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 323
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 324
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 325
    :cond_3
    new-instance v7, Laurabuyfix/AiWordLyrics$Timing;

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->readInts(Lorg/json/JSONArray;)[I

    move-result-object v8

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-static {v9}, Laurabuyfix/AiWordLyrics;->readInts(Lorg/json/JSONArray;)[I

    move-result-object v9

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/AiWordLyrics;->readInts(Lorg/json/JSONArray;)[I

    move-result-object v6

    invoke-direct {v7, v8, v9, v6}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 324
    :cond_4
    :goto_1
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    return-object v4

    .line 319
    :cond_6
    :goto_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v3
.end method

.method private static readInts(Lorg/json/JSONArray;)[I
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 333
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 334
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private static remapTiming(Ljava/lang/String;IILaurabuyfix/AiWordLyrics$ParsedLine;ILjava/lang/Integer;I)Laurabuyfix/AiWordLyrics$Timing;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p6

    const/4 v3, 0x0

    .line 724
    :try_start_0
    iget-object v4, v1, Laurabuyfix/AiWordLyrics$ParsedLine;->timing:Laurabuyfix/AiWordLyrics$Timing;

    if-eqz v4, :cond_14

    .line 725
    iget-object v5, v4, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    array-length v5, v5

    if-nez v5, :cond_0

    goto/16 :goto_b

    .line 726
    :cond_0
    iget-object v5, v4, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    array-length v5, v5

    iget-object v6, v4, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    array-length v6, v6

    iget-object v7, v4, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    array-length v7, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-nez v5, :cond_1

    return-object v3

    .line 728
    :cond_1
    new-array v6, v5, [I

    new-array v7, v5, [I

    new-array v8, v5, [I

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v11, 0x1

    if-ge v10, v5, :cond_2

    .line 730
    iget-object v12, v4, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    aget v12, v12, v10

    sub-int v12, v12, p4

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    aput v12, v6, v10

    .line 731
    iget-object v12, v4, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    aget v12, v12, v10

    sub-int v12, v12, p4

    aget v13, v6, v10

    add-int/2addr v13, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v11

    aput v11, v7, v10

    .line 732
    iget-object v11, v4, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    aget v11, v11, v10

    aput v11, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_2
    move/from16 v4, p1

    .line 734
    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-eqz p5, :cond_3

    .line 735
    invoke-virtual/range {p5 .. p5}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_1

    :cond_3
    add-int/lit8 v10, v5, -0x1

    aget v10, v7, v10

    move/from16 v12, p2

    invoke-static {v12, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 737
    :goto_1
    iget-object v12, v1, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 738
    new-array v1, v5, [I

    :goto_2
    if-ge v9, v5, :cond_4

    .line 739
    aget v2, v8, v9

    aput v2, v1, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 740
    :cond_4
    new-instance v2, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v2, v6, v7, v1}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v10, v4, :cond_5

    .line 741
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_3

    :cond_5
    move-object v1, v3

    .line 740
    :goto_3
    invoke-static {v2, v0, v4, v1}, Laurabuyfix/AiWordLyrics;->sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v0

    return-object v0

    .line 744
    :cond_6
    invoke-static/range {p0 .. p0}, Laurabuyfix/AiWordLyrics;->detectLanguageForLine(Ljava/lang/String;)I

    move-result v12

    const/4 v13, 0x3

    if-eq v12, v13, :cond_7

    if-gez v12, :cond_a

    :cond_7
    if-ne v2, v11, :cond_8

    move v12, v11

    goto :goto_4

    :cond_8
    const/4 v12, 0x2

    if-ne v2, v12, :cond_9

    goto :goto_4

    :cond_9
    move v12, v9

    .line 746
    :cond_a
    :goto_4
    invoke-static {v0, v12}, Laurabuyfix/AiWordLyrics;->tokenizeSpans(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    .line 747
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_b

    return-object v3

    .line 749
    :cond_b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v12

    if-ne v12, v5, :cond_e

    .line 750
    new-array v1, v5, [I

    :goto_5
    if-ge v9, v5, :cond_c

    .line 751
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    aget v8, v8, v11

    aput v8, v1, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 752
    :cond_c
    new-instance v2, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v2, v6, v7, v1}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v10, v4, :cond_d

    .line 753
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_6

    :cond_d
    move-object v1, v3

    .line 752
    :goto_6
    invoke-static {v2, v0, v4, v1}, Laurabuyfix/AiWordLyrics;->sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v0

    return-object v0

    .line 756
    :cond_e
    new-array v12, v5, [I

    move v13, v9

    :goto_7
    if-ge v13, v5, :cond_f

    .line 757
    aget v14, v8, v13

    aput v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    .line 758
    :cond_f
    new-instance v5, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v5, v6, v7, v12}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    iget-object v6, v1, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-le v10, v4, :cond_10

    .line 759
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    goto :goto_8

    :cond_10
    move-object v7, v3

    .line 758
    :goto_8
    invoke-static {v5, v6, v4, v7}, Laurabuyfix/AiWordLyrics;->sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v5

    if-nez v5, :cond_11

    return-object v3

    .line 762
    :cond_11
    iget-object v1, v1, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v6, v1

    .line 763
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v12, v1

    .line 764
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    .line 765
    new-array v8, v1, [I

    new-array v14, v1, [I

    new-array v15, v1, [I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v3, v9

    :goto_9
    if-ge v3, v1, :cond_12

    .line 767
    :try_start_1
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [I

    .line 768
    aget v11, v16, v9

    move/from16 p1, v10

    int-to-double v9, v11

    div-double/2addr v9, v12

    const/4 v11, 0x1

    aget v0, v16, v11

    move/from16 p2, v1

    int-to-double v0, v0

    div-double/2addr v0, v12

    .line 769
    invoke-static {v5, v6, v7, v9, v10}, Laurabuyfix/AiWordLyrics;->timeAtMs(Laurabuyfix/AiWordLyrics$Timing;DD)I

    move-result v9

    .line 770
    invoke-static {v5, v6, v7, v0, v1}, Laurabuyfix/AiWordLyrics;->timeAtMs(Laurabuyfix/AiWordLyrics$Timing;DD)I

    move-result v0

    .line 771
    aput v9, v8, v3

    add-int/lit8 v9, v9, 0x1

    .line 772
    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v14, v3

    const/4 v0, 0x1

    .line 773
    aget v1, v16, v0

    aput v1, v15, v3

    add-int/lit8 v3, v3, 0x1

    move/from16 v10, p1

    move/from16 v1, p2

    move v11, v0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    goto :goto_9

    :cond_12
    move/from16 p1, v10

    .line 775
    new-instance v0, Laurabuyfix/AiWordLyrics$Timing;

    invoke-direct {v0, v8, v14, v15}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v1

    move/from16 v10, p1

    if-le v10, v4, :cond_13

    .line 776
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_a

    :cond_13
    const/4 v2, 0x0

    .line 775
    :goto_a
    invoke-static {v0, v1, v4, v2}, Laurabuyfix/AiWordLyrics;->sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    goto :goto_c

    :cond_14
    :goto_b
    move-object v0, v3

    return-object v0

    :catchall_1
    move-object v0, v3

    :goto_c
    return-object v0
.end method

.method private static remember(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 224
    sget-object v0, Laurabuyfix/AiWordLyrics;->memCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 225
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    invoke-virtual {v0, p0, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static reuseTimed(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 249
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 250
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 252
    :goto_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 253
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object v0

    .line 254
    :cond_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 255
    invoke-static {v3}, Laurabuyfix/AiWordLyrics;->hasNativeWord(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 256
    new-instance v4, Laurabuyfix/AiWordLyrics$Timing;

    sget-object v5, Laurabuyfix/AiWordLyrics;->fG:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    invoke-virtual {v5}, [I->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    sget-object v6, Laurabuyfix/AiWordLyrics;->fH:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    invoke-virtual {v6}, [I->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    sget-object v7, Laurabuyfix/AiWordLyrics;->fI:Ljava/lang/reflect/Field;

    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    invoke-direct {v4, v5, v6, v3}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 257
    :cond_2
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 260
    :cond_3
    invoke-static {p0, v1}, Laurabuyfix/AiWordLyrics;->applyTimings(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :catchall_0
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static sameWords(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 607
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 608
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_1

    move-object v0, p0

    goto :goto_0

    :cond_1
    move-object v0, p1

    .line 609
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v2, v3, :cond_2

    move-object p0, p1

    .line 610
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x4

    if-lt p1, v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt p1, v2, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private static sanitizeTiming(Laurabuyfix/AiWordLyrics$Timing;IILjava/lang/Integer;)Laurabuyfix/AiWordLyrics$Timing;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    if-gtz v1, :cond_0

    goto/16 :goto_c

    .line 529
    :cond_0
    :try_start_0
    iget-object v3, v0, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    array-length v3, v3

    iget-object v4, v0, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    array-length v4, v4

    iget-object v5, v0, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    array-length v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-gtz v3, :cond_1

    return-object v2

    .line 531
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 532
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 533
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    :goto_0
    if-ge v8, v3, :cond_5

    .line 536
    iget-object v10, v0, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    aget v10, v10, v8

    if-gez v10, :cond_2

    move v10, v7

    :cond_2
    if-le v10, v1, :cond_3

    move v10, v1

    :cond_3
    if-gt v10, v9, :cond_4

    goto :goto_1

    .line 540
    :cond_4
    iget-object v9, v0, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    aget v9, v9, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 541
    iget-object v11, v0, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    aget v11, v11, v8

    add-int/lit8 v12, v9, 0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 542
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 543
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 544
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v9, v10

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 547
    :cond_5
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    return-object v2

    .line 548
    :cond_6
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 550
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    .line 551
    new-array v1, v0, [I

    new-array v3, v0, [I

    new-array v8, v0, [I

    move v9, v7

    :goto_2
    if-ge v9, v0, :cond_7

    .line 552
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    aput v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_7
    move/from16 v6, p2

    .line 554
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    move v9, v7

    :goto_3
    if-ge v9, v0, :cond_b

    .line 556
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-nez v9, :cond_8

    move v11, v6

    goto :goto_4

    :cond_8
    aget v11, v1, v9

    :goto_4
    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 557
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    add-int/lit8 v12, v10, 0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    if-lez v9, :cond_a

    add-int/lit8 v12, v9, -0x1

    .line 558
    aget v13, v3, v12

    if-ge v10, v13, :cond_a

    .line 559
    aget v14, v1, v12

    if-le v10, v14, :cond_9

    .line 560
    aput v10, v3, v12

    .line 561
    aput v10, v1, v9

    goto :goto_5

    .line 563
    :cond_9
    aput v13, v1, v9

    goto :goto_5

    .line 566
    :cond_a
    aput v10, v1, v9

    .line 568
    :goto_5
    aget v10, v1, v9

    add-int/lit8 v10, v10, 0x1

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    aput v10, v3, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_b
    if-eqz p3, :cond_12

    .line 571
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-le v4, v6, :cond_12

    add-int/lit8 v4, v0, -0x1

    aget v5, v3, v4

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-le v5, v9, :cond_12

    .line 572
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int v9, v5, v6

    int-to-long v9, v9

    int-to-long v11, v0

    cmp-long v11, v9, v11

    if-ltz v11, :cond_11

    .line 575
    aget v11, v1, v7

    .line 576
    aget v12, v3, v4

    int-to-long v12, v12

    int-to-long v14, v11

    sub-long/2addr v12, v14

    const-wide/16 v14, 0x1

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    :goto_6
    if-ge v7, v0, :cond_12

    if-nez v7, :cond_c

    move v14, v6

    goto :goto_7

    :cond_c
    add-int/lit8 v14, v7, -0x1

    .line 578
    aget v14, v3, v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_7
    sub-int v15, v0, v7

    sub-int v15, v5, v15

    move-object/from16 p0, v3

    int-to-long v2, v6

    .line 580
    :try_start_1
    aget v16, v1, v7

    move/from16 p1, v6

    sub-int v6, v16, v11

    move/from16 v16, v0

    move-object/from16 v17, v1

    int-to-long v0, v6

    mul-long/2addr v0, v9

    div-long/2addr v0, v12

    add-long/2addr v0, v2

    long-to-int v0, v0

    .line 581
    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ge v0, v14, :cond_d

    goto :goto_8

    :cond_d
    if-le v0, v1, :cond_e

    move v14, v1

    goto :goto_8

    :cond_e
    move v14, v0

    :goto_8
    sub-int v0, v4, v7

    sub-int v0, v5, v0

    .line 584
    aget v1, p0, v7

    sub-int/2addr v1, v11

    move/from16 p2, v4

    move/from16 p3, v5

    int-to-long v4, v1

    mul-long/2addr v4, v9

    div-long/2addr v4, v12

    add-long/2addr v2, v4

    long-to-int v1, v2

    add-int/lit8 v2, v14, 0x1

    .line 586
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-ge v1, v2, :cond_f

    move v1, v2

    goto :goto_9

    :cond_f
    if-le v1, v0, :cond_10

    move v1, v0

    .line 588
    :cond_10
    :goto_9
    aput v14, v17, v7

    .line 589
    aput v1, p0, v7

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, p0

    move/from16 v6, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v0, v16

    move-object/from16 v1, v17

    const/4 v2, 0x0

    goto :goto_6

    :cond_11
    move/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 p0, v3

    move/from16 p3, v5

    sub-int v5, p3, v16

    .line 592
    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    move/from16 v1, v16

    :goto_a
    if-ge v7, v1, :cond_13

    add-int v2, v0, v7

    .line 594
    aput v2, v17, v7

    add-int/lit8 v2, v2, 0x1

    .line 595
    aput v2, p0, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_12
    move-object/from16 v17, v1

    move-object/from16 p0, v3

    .line 599
    :cond_13
    new-instance v0, Laurabuyfix/AiWordLyrics$Timing;

    move-object/from16 v2, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1, v2, v8}, Laurabuyfix/AiWordLyrics$Timing;-><init>([I[I[I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    goto :goto_b

    :catchall_1
    move-object v0, v2

    :goto_b
    return-object v0

    :cond_14
    :goto_c
    move-object v0, v2

    return-object v0
.end method

.method private static scheduleBorrow(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 3

    .line 807
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 808
    sget-object v1, Laurabuyfix/AiWordLyrics;->bgLock:Ljava/lang/Object;

    monitor-enter v1

    .line 809
    :try_start_0
    sget-object v2, Laurabuyfix/AiWordLyrics;->bgRunningKey:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    monitor-exit v1

    return-void

    .line 810
    :cond_0
    sput-object v0, Laurabuyfix/AiWordLyrics;->bgRunningKey:Ljava/lang/String;

    .line 811
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 812
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Laurabuyfix/AiWordLyrics$3;

    invoke-direct {v2, p2, p0, p1, v0}, Laurabuyfix/AiWordLyrics$3;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p0

    .line 811
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static searchNeteaseId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 986
    const-string v0, "name"

    const-string v1, "ar"

    const-string v2, ""

    .line 0
    const-string v3, "https://music.163.com/api/cloudsearch/pc?s="

    .line 986
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 987
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&type=1&limit=6"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://music.163.com/"

    const/4 v5, 0x0

    const/16 v6, 0xdac

    invoke-static {v3, v6, v4, v5}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 988
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "result"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 989
    const-string v4, "songs"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    :cond_0
    if-nez v5, :cond_1

    return-object v2

    .line 991
    :cond_1
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    move v4, v3

    .line 992
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "id"

    if-ge v4, v6, :cond_7

    .line 993
    :try_start_1
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_2

    goto :goto_2

    .line 995
    :cond_2
    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 996
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {v8, p0}, Laurabuyfix/AiWordLyrics;->sameWords(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 997
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_4

    .line 998
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_4
    move-object v8, v2

    .line 997
    :goto_1
    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 998
    invoke-virtual {v8, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_6

    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 999
    :cond_6
    :goto_3
    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1003
    :cond_7
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_8

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    :cond_8
    return-object v2
.end method

.method private static searchNeteaseIds(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 916
    const-string v0, "name"

    const-string v1, ""

    .line 0
    const-string v2, "https://music.163.com/api/cloudsearch/pc?s="

    .line 916
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 918
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 919
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&type=1&limit=6"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "https://music.163.com/"

    const/4 v5, 0x0

    const/16 v6, 0xdac

    invoke-static {v2, v6, v4, v5}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 920
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "result"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 921
    const-string v4, "songs"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    :cond_0
    if-nez v5, :cond_1

    return-object v3

    .line 923
    :cond_1
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    move v4, v2

    :goto_0
    const/4 v6, 0x2

    if-ge v4, v6, :cond_8

    .line 925
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, p2, :cond_8

    move v6, v2

    .line 926
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_7

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v7, p2, :cond_7

    .line 927
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_2

    goto/16 :goto_3

    .line 929
    :cond_2
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v4, :cond_3

    .line 930
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {v8, p0}, Laurabuyfix/AiWordLyrics;->similarity(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v8

    const-wide v10, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double v8, v8, v10

    if-ltz v8, :cond_6

    .line 932
    :cond_3
    const-string v8, "ar"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 933
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_4

    invoke-virtual {v8, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_4

    invoke-virtual {v8, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_4
    move-object v8, v1

    .line 934
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_5

    if-nez v4, :cond_5

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_5

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_5

    invoke-static {v8}, Laurabuyfix/AiWordLyrics;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    .line 935
    :cond_5
    const-string v8, "id"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 936
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_6

    invoke-interface {v3, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catchall_0
    :cond_8
    return-object v3
.end method

.method private static similarity(Ljava/lang/String;Ljava/lang/String;)D
    .locals 9

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    .line 487
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 488
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    if-eqz v2, :cond_1

    return-wide v3

    .line 489
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-gt v2, v5, :cond_2

    move-object v2, p0

    goto :goto_0

    :cond_2
    move-object v2, p1

    .line 490
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-gt v5, v6, :cond_3

    move-object v5, p1

    goto :goto_1

    :cond_3
    move-object v5, p0

    .line 491
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x4

    const/4 v8, 0x2

    if-lt v6, v7, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    mul-int/2addr v6, v8

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v6, v7, :cond_4

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 492
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    int-to-double p0, p0

    mul-double/2addr p0, v3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr p0, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    mul-double/2addr p0, v0

    add-double/2addr p0, v0

    return-wide p0

    .line 494
    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v8, :cond_a

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v8, :cond_5

    goto :goto_5

    .line 495
    :cond_5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 496
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_7

    add-int/lit8 v3, v2, 0x2

    .line 497
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 498
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_6

    goto :goto_3

    .line 499
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v4, v5

    :goto_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    move v2, v1

    .line 502
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v4

    if-ge v1, v3, :cond_9

    add-int/lit8 v3, v1, 0x2

    .line 503
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 504
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_8

    .line 505
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lez v6, :cond_8

    add-int/lit8 v2, v2, 0x1

    .line 507
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_9
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    int-to-double v2, v2

    mul-double/2addr v2, v0

    .line 510
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v4

    add-int/2addr p0, p1

    int-to-double p0, p0

    div-double/2addr v2, p0

    return-wide v2

    :cond_a
    :goto_5
    return-wide v0
.end method

.method private static songCacheKey(Ljava/util/List;)Ljava/lang/String;
    .locals 4

    .line 264
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v0

    .line 265
    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "song:"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, v0, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 266
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lyric:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const-string v1, "0"

    goto :goto_0

    :cond_1
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v2

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static startOf(Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x0

    .line 107
    :try_start_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    sget-object v1, Laurabuyfix/AiWordLyrics;->fD:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static statusSummary()Ljava/lang/String;
    .locals 5

    .line 1203
    const-string v0, "ai_word_lyrics_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    .line 1206
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "ai-word-lyrics"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1207
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1208
    array-length v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1210
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v2

    .line 1211
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_1

    const-string v0, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v0, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u591a\u6e90\u66f2\u5e93\u62e9\u4f18\u501f\u8f74+\u667a\u80fd\u9632\u91cd\u53e0\u5bf9\u9f50 \u00b7 \u5df2\u7f13\u5b58 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9996"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1212
    iget-object v0, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n\u5f53\u524d\uff1a "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static textOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 100
    const-string v0, ""

    :try_start_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    sget-object v1, Laurabuyfix/AiWordLyrics;->fA:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p0

    :catchall_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static timeAtMs(Laurabuyfix/AiWordLyrics$Timing;DD)I
    .locals 9

    const-wide/16 v0, 0x0

    cmpg-double v2, p3, v0

    if-gez v2, :cond_0

    move-wide p3, v0

    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, p3, v2

    if-lez v4, :cond_1

    move-wide p3, v2

    :cond_1
    mul-double/2addr p3, p1

    .line 788
    iget-object p1, p0, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x0

    move-wide v4, v0

    :goto_0
    if-gt p2, p1, :cond_7

    .line 790
    iget-object v6, p0, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    aget v6, v6, p2

    int-to-double v6, v6

    cmpg-double v8, p3, v6

    if-lez v8, :cond_3

    if-ne p2, p1, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 p2, p2, 0x1

    move-wide v4, v6

    goto :goto_0

    :cond_3
    :goto_1
    sub-double/2addr v6, v4

    cmpg-double p1, v6, v2

    if-gez p1, :cond_4

    move-wide v6, v2

    :cond_4
    sub-double/2addr p3, v4

    div-double/2addr p3, v6

    cmpg-double p1, p3, v0

    if-gez p1, :cond_5

    goto :goto_2

    :cond_5
    move-wide v0, p3

    :goto_2
    cmpl-double p1, v0, v2

    if-lez p1, :cond_6

    goto :goto_3

    :cond_6
    move-wide v2, v0

    .line 797
    :goto_3
    iget-object p1, p0, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    aget p1, p1, p2

    iget-object p3, p0, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    aget p3, p3, p2

    iget-object p0, p0, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    aget p0, p0, p2

    sub-int/2addr p3, p0

    int-to-double p2, p3

    mul-double/2addr p2, v2

    double-to-int p0, p2

    add-int/2addr p1, p0

    return p1

    .line 801
    :cond_7
    iget-object p0, p0, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    aget p0, p0, p1

    return p0
.end method

.method private static toJson([I)Lorg/json/JSONArray;
    .locals 4

    .line 307
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 308
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static tokenizeSpans(Ljava/lang/String;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 421
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_11

    .line 422
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_c

    .line 423
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne p1, v2, :cond_6

    move p1, v3

    :goto_0
    if-ge p1, v1, :cond_4

    :goto_1
    if-ge p1, v1, :cond_1

    .line 427
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    if-lt p1, v1, :cond_2

    goto :goto_3

    :cond_2
    move v2, p1

    :goto_2
    if-ge v2, v1, :cond_3

    .line 430
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 431
    :cond_3
    filled-new-array {p1, v2}, [I

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p1, v2

    goto :goto_0

    .line 433
    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    filled-new-array {v3, v1}, [I

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object v0

    :cond_6
    :goto_4
    if-ge v3, v1, :cond_11

    :goto_5
    if-ge v3, v1, :cond_7

    .line 437
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_7

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_7
    if-lt v3, v1, :cond_8

    goto/16 :goto_c

    :cond_8
    move v2, v3

    :goto_6
    if-ge v2, v1, :cond_9

    .line 440
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isOpeningPunct(C)Z

    move-result v4

    if-eqz v4, :cond_9

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_9
    if-lt v2, v1, :cond_a

    .line 442
    invoke-static {v0, v3, v2}, Laurabuyfix/AiWordLyrics;->appendOpeningTail(Ljava/util/List;II)V

    goto/16 :goto_c

    .line 445
    :cond_a
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v4

    .line 446
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 447
    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->isLatinWordChar(C)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 448
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    :goto_7
    if-ge v2, v1, :cond_b

    .line 449
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isLatinWordChar(C)Z

    move-result v4

    if-eqz v4, :cond_b

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_b
    :goto_8
    if-ge v2, v1, :cond_c

    .line 450
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isAttachPunctuation(C)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isOpeningPunct(C)Z

    move-result v4

    if-nez v4, :cond_c

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 451
    :cond_c
    filled-new-array {v3, v2}, [I

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 454
    :cond_d
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    const/4 v4, 0x1

    if-ne p1, v4, :cond_f

    :goto_9
    if-ge v2, v1, :cond_10

    .line 456
    const-string v4, "\u3041\u3043\u3045\u3047\u3049\u3083\u3085\u3087\u308e\u30a1\u30a3\u30a5\u30a7\u30a9\u30e3\u30e5\u30e7\u30ee\u30f5\u30f6\u3063\u30c3"

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_e

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30fc

    if-eq v4, v5, :cond_e

    .line 457
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isAttachPunctuation(C)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isOpeningPunct(C)Z

    move-result v4

    if-nez v4, :cond_10

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_f
    :goto_a
    if-ge v2, v1, :cond_10

    .line 459
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isAttachPunctuation(C)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Laurabuyfix/AiWordLyrics;->isOpeningPunct(C)Z

    move-result v4

    if-nez v4, :cond_10

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 461
    :cond_10
    filled-new-array {v3, v2}, [I

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_b
    move v3, v2

    goto/16 :goto_4

    :cond_11
    :goto_c
    return-object v0
.end method

.method private static upgradeVisibleLyrics(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 848
    new-instance v0, Laurabuyfix/AiWordLyrics$4;

    invoke-direct {v0, p0}, Laurabuyfix/AiWordLyrics$4;-><init>(Ljava/util/List;)V

    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static withTiming(Ljava/lang/Object;Laurabuyfix/AiWordLyrics$Timing;)Ljava/lang/Object;
    .locals 12

    .line 135
    :try_start_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->ensureModel()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    sget-object v0, Laurabuyfix/AiWordLyrics;->fA:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    .line 137
    sget-object v0, Laurabuyfix/AiWordLyrics;->fB:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 138
    sget-object v0, Laurabuyfix/AiWordLyrics;->fC:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 139
    sget-object v0, Laurabuyfix/AiWordLyrics;->fD:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sget-object v4, Laurabuyfix/AiWordLyrics;->fE:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 140
    sget-object v5, Laurabuyfix/AiWordLyrics;->fF:Ljava/lang/reflect/Field;

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v5

    .line 141
    sget-object v11, Laurabuyfix/AiWordLyrics;->ctor:Ljava/lang/reflect/Constructor;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget-object v8, p1, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    iget-object v9, p1, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    iget-object p1, p1, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object v4, v0

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, p1

    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v11, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 143
    :try_start_1
    sget-object v0, Laurabuyfix/AiWordLyrics;->fK:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-object p1

    :catchall_1
    :cond_1
    :goto_0
    return-object p0
.end method

.method private static writeDisk(Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 285
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 286
    const-string v1, "v"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 287
    const-string v1, "savedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 288
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 289
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 290
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 291
    const-string v4, "t"

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 292
    const-string v4, "s"

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 293
    const-string v4, "e"

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->endOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 294
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->hasNativeWord(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 295
    const-string v4, "ss"

    sget-object v5, Laurabuyfix/AiWordLyrics;->fG:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->toJson([I)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 296
    const-string v4, "se"

    sget-object v5, Laurabuyfix/AiWordLyrics;->fH:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    invoke-static {v5}, Laurabuyfix/AiWordLyrics;->toJson([I)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 297
    const-string v4, "ce"

    sget-object v5, Laurabuyfix/AiWordLyrics;->fI:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->toJson([I)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 299
    :cond_0
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 301
    :cond_1
    const-string p1, "lines"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 302
    invoke-static {p0}, Laurabuyfix/AiWordLyrics;->diskFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/HubEnv;->writeFileBytesAtomic(Ljava/io/File;[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static writeDiskAsync(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 276
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Laurabuyfix/AiWordLyrics$2;

    invoke-direct {v1, p0, p2, p1}, Laurabuyfix/AiWordLyrics$2;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
