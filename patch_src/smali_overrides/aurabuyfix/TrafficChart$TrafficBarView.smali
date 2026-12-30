.class public final Laurabuyfix/TrafficChart$TrafficBarView;
.super Landroid/view/View;
.source "TrafficChart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/TrafficChart;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TrafficBarView"
.end annotation


# instance fields
.field private cPrimary:I

.field private cSub:I

.field private cText:I

.field private cTrack:I

.field private final curFrac:[F

.field private final d:F

.field private mAttached:Z

.field private volatile mData:Laurabuyfix/TrafficChart$CatSnap;

.field private mHasDrawn:Z

.field private mLastLoadTs:J

.field private mLoading:Z

.field private final mTicker:Ljava/lang/Runnable;

.field private final pBold:Landroid/graphics/Paint;

.field private final pFill:Landroid/graphics/Paint;

.field private final pLine:Landroid/graphics/Paint;

.field private final pText:Landroid/graphics/Paint;

.field private final pTrack:Landroid/graphics/Paint;

.field private final rf:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;[I)V
    .locals 3

    .line 642
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 619
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    .line 620
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->pBold:Landroid/graphics/Paint;

    .line 621
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->pTrack:Landroid/graphics/Paint;

    .line 622
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->pFill:Landroid/graphics/Paint;

    .line 623
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->pLine:Landroid/graphics/Paint;

    .line 624
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->rf:Landroid/graphics/RectF;

    const v0, -0xc28101

    .line 626
    iput v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cPrimary:I

    const v0, -0xdfdbd4

    iput v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    const v0, -0x857d71

    iput v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    const v0, -0x16120d

    iput v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cTrack:I

    const/4 v0, 0x0

    .line 627
    iput-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mData:Laurabuyfix/TrafficChart$CatSnap;

    const/4 v0, 0x7

    new-array v0, v0, [F

    .line 628
    iput-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->curFrac:[F

    const/4 v0, 0x0

    .line 629
    iput-boolean v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mHasDrawn:Z

    .line 630
    new-instance v1, Laurabuyfix/TrafficChart$TrafficBarView$1;

    invoke-direct {v1, p0}, Laurabuyfix/TrafficChart$TrafficBarView$1;-><init>(Laurabuyfix/TrafficChart$TrafficBarView;)V

    iput-object v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mTicker:Ljava/lang/Runnable;

    .line 637
    iput-boolean v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mAttached:Z

    const-wide/16 v1, 0x0

    .line 638
    iput-wide v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLastLoadTs:J

    .line 639
    iput-boolean v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLoading:Z

    .line 643
    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->d:F

    .line 644
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 645
    invoke-virtual {p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView;->setClickable(Z)V

    .line 646
    invoke-virtual {p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView;->setBackgroundColor(I)V

    .line 647
    invoke-virtual {p0, p2}, Laurabuyfix/TrafficChart$TrafficBarView;->updateTheme([I)V

    return-void
.end method

.method static synthetic access$1200(Laurabuyfix/TrafficChart$TrafficBarView;)Z
    .locals 0

    .line 617
    iget-boolean p0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mAttached:Z

    return p0
.end method

.method static synthetic access$1802(Laurabuyfix/TrafficChart$TrafficBarView;Z)Z
    .locals 0

    .line 617
    iput-boolean p1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLoading:Z

    return p1
.end method

.method static synthetic access$1902(Laurabuyfix/TrafficChart$TrafficBarView;Laurabuyfix/TrafficChart$CatSnap;)Laurabuyfix/TrafficChart$CatSnap;
    .locals 0

    .line 617
    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mData:Laurabuyfix/TrafficChart$CatSnap;

    return-object p1
.end method

.method private contentHeightPx()F
    .locals 3

    const/high16 v0, 0x41000000    # 8.0f

    .line 709
    invoke-direct {p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v0

    const/4 v1, 0x0

    add-float/2addr v0, v1

    const/high16 v1, 0x41b00000    # 22.0f

    .line 710
    invoke-direct {p0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    const/high16 v2, 0x42000000    # 32.0f

    .line 711
    invoke-direct {p0, v2}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    .line 712
    invoke-direct {p0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x41600000    # 14.0f

    .line 713
    invoke-direct {p0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    const v2, 0x43a48000    # 329.0f

    .line 714
    invoke-direct {p0, v2}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    .line 715
    invoke-direct {p0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    .line 716
    invoke-direct {p0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result p0

    add-float/2addr v0, p0

    return v0
.end method

.method private dp(F)F
    .locals 0

    .line 704
    iget p0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->d:F

    mul-float/2addr p1, p0

    return p1
.end method


# virtual methods
.method loadAsync()V
    .locals 8

    .line 663
    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 665
    :cond_1
    invoke-static {}, Laurabuyfix/TrafficChart;->access$1300()I

    move-result v1

    .line 666
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 667
    iget-boolean v4, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLoading:Z

    if-eqz v4, :cond_2

    iget-wide v4, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLastLoadTs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x5dc

    cmp-long v4, v4, v6

    if-gez v4, :cond_2

    return-void

    :cond_2
    const/4 v4, 0x1

    .line 668
    iput-boolean v4, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLoading:Z

    .line 669
    iput-wide v2, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mLastLoadTs:J

    .line 670
    invoke-static {}, Laurabuyfix/TrafficChart;->access$1400()V

    .line 671
    invoke-static {}, Laurabuyfix/TrafficChart;->access$1500()Landroid/os/Handler;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-static {}, Laurabuyfix/TrafficChart;->access$1500()Landroid/os/Handler;

    move-result-object v2

    goto :goto_1

    :cond_3
    invoke-static {}, Laurabuyfix/TrafficChart;->access$1600()Landroid/os/Handler;

    move-result-object v2

    .line 672
    :goto_1
    new-instance v3, Laurabuyfix/TrafficChart$TrafficBarView$2;

    invoke-direct {v3, p0, v0, v1}, Laurabuyfix/TrafficChart$TrafficBarView$2;-><init>(Laurabuyfix/TrafficChart$TrafficBarView;Landroid/content/Context;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 691
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 692
    iput-boolean v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mAttached:Z

    .line 693
    invoke-static {p0}, Laurabuyfix/TrafficChart;->access$802(Laurabuyfix/TrafficChart$TrafficBarView;)Laurabuyfix/TrafficChart$TrafficBarView;

    .line 694
    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->loadAsync()V

    .line 695
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mTicker:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Laurabuyfix/TrafficChart$TrafficBarView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 699
    iput-boolean v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mAttached:Z

    .line 700
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->mTicker:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 701
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 726
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 727
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/TrafficChart$TrafficBarView;->getWidth()I

    move-result v2

    if-gtz v2, :cond_0

    return-void

    :cond_0
    const/high16 v3, 0x41a00000    # 20.0f

    .line 729
    invoke-direct {v0, v3}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v4

    int-to-float v2, v2

    sub-float/2addr v2, v4

    .line 731
    iget-object v5, v0, Laurabuyfix/TrafficChart$TrafficBarView;->mData:Laurabuyfix/TrafficChart$CatSnap;

    const/high16 v6, 0x41000000    # 8.0f

    .line 733
    invoke-direct {v0, v6}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v6

    .line 736
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 737
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-direct {v0, v8}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v9

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 738
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    iget v9, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 739
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 740
    invoke-direct {v0, v8}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v7

    add-float/2addr v7, v6

    iget-object v9, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const-string v10, "\u5404\u529f\u80fd\u6d41\u91cf\u5408\u8ba1\uff08\u63a5\u6536\uff09"

    invoke-virtual {v1, v10, v4, v7, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 742
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pBold:Landroid/graphics/Paint;

    const/high16 v9, 0x41c80000    # 25.0f

    invoke-direct {v0, v9}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v9

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 743
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pBold:Landroid/graphics/Paint;

    iget v9, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 744
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pBold:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz v5, :cond_1

    .line 745
    iget-wide v11, v5, Laurabuyfix/TrafficChart$CatSnap;->sumCat:J

    goto :goto_0

    :cond_1
    const-wide/16 v11, 0x0

    :goto_0
    invoke-static {v11, v12}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v7

    const/high16 v11, 0x41b00000    # 22.0f

    .line 746
    invoke-direct {v0, v11}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v12

    add-float/2addr v12, v6

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-direct {v0, v13}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v13

    add-float/2addr v12, v13

    iget-object v13, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pBold:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 747
    invoke-direct {v0, v11}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v7

    const/high16 v12, 0x42000000    # 32.0f

    invoke-direct {v0, v12}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v12

    add-float/2addr v7, v12

    add-float/2addr v6, v7

    .line 750
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v12}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v13

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 751
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    iget v13, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 752
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "\u7cfb\u7edf\u603b\u6d41\u91cf\uff1a\u63a5\u6536 "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v5, :cond_2

    iget-wide v13, v5, Laurabuyfix/TrafficChart$CatSnap;->totalRx:J

    goto :goto_1

    :cond_2
    const-wide/16 v13, 0x0

    :goto_1
    invoke-static {v13, v14}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " \u00b7 \u53d1\u9001 "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_3

    iget-wide v13, v5, Laurabuyfix/TrafficChart$CatSnap;->totalTx:J

    goto :goto_2

    :cond_3
    const-wide/16 v13, 0x0

    .line 753
    :goto_2
    invoke-static {v13, v14}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v13, 0x41600000    # 14.0f

    .line 754
    invoke-direct {v0, v13}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v14

    add-float/2addr v14, v6

    iget-object v15, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 755
    invoke-direct {v0, v11}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v7

    invoke-direct {v0, v13}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v11

    add-float/2addr v7, v11

    add-float/2addr v6, v7

    if-eqz v5, :cond_4

    .line 758
    iget-wide v13, v5, Laurabuyfix/TrafficChart$CatSnap;->sumCat:J

    goto :goto_3

    :cond_4
    const-wide/16 v13, 0x0

    :goto_3
    const-wide/16 v7, 0x0

    if-eqz v5, :cond_5

    const/4 v11, 0x0

    .line 760
    :goto_4
    iget-object v15, v5, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    array-length v15, v15

    if-ge v11, v15, :cond_5

    iget-object v15, v5, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    aget-wide v9, v15, v11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_5
    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v10, v2, v4

    .line 761
    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const-wide/16 v10, 0x0

    cmp-long v15, v13, v10

    if-lez v15, :cond_7

    cmp-long v15, v7, v10

    if-gtz v15, :cond_6

    goto :goto_5

    :cond_6
    const/4 v10, 0x0

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v10, 0x1

    :goto_6
    const/4 v11, 0x0

    const/16 v16, 0x0

    :goto_7
    const/4 v15, 0x7

    if-ge v11, v15, :cond_f

    if-eqz v5, :cond_8

    .line 766
    iget-object v15, v5, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    aget-wide v19, v15, v11

    move-wide/from16 v25, v13

    move-wide/from16 v12, v19

    move-wide/from16 v20, v25

    goto :goto_8

    :cond_8
    move-wide/from16 v20, v13

    const-wide/16 v12, 0x0

    :goto_8
    if-eqz v10, :cond_9

    const/4 v15, 0x0

    goto :goto_9

    :cond_9
    long-to-float v15, v12

    long-to-float v14, v7

    div-float/2addr v15, v14

    .line 768
    :goto_9
    iget-boolean v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->mHasDrawn:Z

    if-eqz v14, :cond_a

    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->curFrac:[F

    aget v14, v14, v11

    goto :goto_a

    :cond_a
    const/4 v14, 0x0

    :goto_a
    sub-float v22, v15, v14

    const v23, 0x3e6147ae    # 0.22f

    mul-float v22, v22, v23

    add-float v14, v14, v22

    sub-float v22, v15, v14

    .line 770
    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v22

    const v23, 0x3b03126f    # 0.002f

    cmpg-float v22, v22, v23

    if-gez v22, :cond_b

    goto :goto_b

    :cond_b
    move v15, v14

    const/16 v16, 0x1

    .line 772
    :goto_b
    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->curFrac:[F

    aput v15, v14, v11

    .line 775
    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 776
    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const/high16 v15, 0x41580000    # 13.5f

    invoke-direct {v0, v15}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v15

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 777
    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    iget v15, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 778
    iget-object v14, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 779
    invoke-static {}, Laurabuyfix/TrafficChart;->access$2100()[Ljava/lang/String;

    move-result-object v14

    aget-object v14, v14, v11

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v0, v15}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v17

    add-float v15, v6, v17

    iget-object v3, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v4, v15, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 781
    invoke-static {v12, v13}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v3

    if-nez v10, :cond_d

    long-to-double v12, v12

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    mul-double/2addr v12, v14

    move-wide/from16 v14, v20

    move-wide/from16 v20, v7

    long-to-double v7, v14

    div-double/2addr v12, v7

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    cmpl-double v7, v12, v7

    if-ltz v7, :cond_c

    .line 784
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v12, "%.0f%%"

    invoke-static {v7, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_c

    :cond_c
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 785
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v12, "%.1f%%"

    invoke-static {v7, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 786
    :goto_c
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_d

    :cond_d
    move-wide/from16 v14, v20

    move-wide/from16 v20, v7

    .line 788
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 0%"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 790
    :goto_d
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v12

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 791
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    iget v12, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 792
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 793
    invoke-direct {v0, v7}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v12

    add-float/2addr v12, v6

    iget-object v13, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 794
    iget-object v3, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 797
    invoke-direct {v0, v3}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v12

    add-float/2addr v12, v6

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v13

    add-float/2addr v12, v13

    const/high16 v13, 0x40e00000    # 7.0f

    .line 798
    invoke-direct {v0, v13}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v13

    const/high16 v18, 0x40000000    # 2.0f

    div-float v3, v13, v18

    .line 800
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pTrack:Landroid/graphics/Paint;

    iget v8, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cTrack:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 801
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->rf:Landroid/graphics/RectF;

    add-float v8, v12, v13

    invoke-virtual {v7, v4, v12, v2, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 802
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->rf:Landroid/graphics/RectF;

    move/from16 v23, v2

    iget-object v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pTrack:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 804
    iget-object v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->curFrac:[F

    aget v2, v2, v11

    mul-float/2addr v2, v9

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v7, v2, v7

    if-lez v7, :cond_e

    .line 806
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pFill:Landroid/graphics/Paint;

    move/from16 v24, v9

    iget v9, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cPrimary:I

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 807
    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->rf:Landroid/graphics/RectF;

    invoke-static {v2, v13}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v2, v4

    invoke-virtual {v7, v4, v12, v2, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 808
    iget-object v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->rf:Landroid/graphics/RectF;

    iget-object v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_e

    :cond_e
    move/from16 v24, v9

    :goto_e
    const/high16 v2, 0x423c0000    # 47.0f

    .line 811
    invoke-direct {v0, v2}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v2

    add-float/2addr v6, v2

    add-int/lit8 v11, v11, 0x1

    move-wide v13, v14

    move-wide/from16 v7, v20

    move/from16 v2, v23

    move/from16 v9, v24

    const/high16 v12, 0x41400000    # 12.0f

    goto/16 :goto_7

    :cond_f
    const/4 v2, 0x1

    .line 813
    iput-boolean v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->mHasDrawn:Z

    .line 816
    iget-object v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v3}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 817
    iget-object v2, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    iget v7, v0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v5, :cond_10

    .line 819
    iget-boolean v2, v5, Laurabuyfix/TrafficChart$CatSnap;->perm:Z

    if-eqz v2, :cond_10

    iget-wide v7, v5, Laurabuyfix/TrafficChart$CatSnap;->wifi:J

    iget-wide v9, v5, Laurabuyfix/TrafficChart$CatSnap;->mobile:J

    add-long/2addr v7, v9

    const-wide/16 v9, 0x0

    cmp-long v2, v7, v9

    if-lez v2, :cond_10

    .line 820
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "Wi-Fi "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v7, v5, Laurabuyfix/TrafficChart$CatSnap;->wifi:J

    invoke-static {v7, v8}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 \u79fb\u52a8\u6570\u636e "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v5, Laurabuyfix/TrafficChart$CatSnap;->mobile:J

    invoke-static {v7, v8}, Laurabuyfix/TrafficChart;->access$2000(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_10
    if-eqz v5, :cond_11

    .line 821
    iget v2, v5, Laurabuyfix/TrafficChart$CatSnap;->range:I

    const/4 v5, 0x2

    if-eq v2, v5, :cond_11

    const-string v2, "\u5206\u7c7b\u4ece\u672c\u6b21\u66f4\u65b0\u540e\u8d77\u7d2f\u8ba1\uff0c\u79bb\u7ebf\u7f13\u5b58\u4e0d\u8ba1"

    goto :goto_f

    :cond_11
    const-string v2, "\u6309\u5b9e\u9645\u7f51\u7edc\u5b57\u8282\u7edf\u8ba1\uff0c\u79bb\u7ebf\u7f13\u5b58\u8bfb\u53d6\u4e0d\u8ba1"

    .line 824
    :goto_f
    invoke-direct {v0, v3}, Laurabuyfix/TrafficChart$TrafficBarView;->dp(F)F

    move-result v3

    add-float/2addr v6, v3

    iget-object v3, v0, Laurabuyfix/TrafficChart$TrafficBarView;->pText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v16, :cond_12

    .line 826
    iget-boolean v1, v0, Laurabuyfix/TrafficChart$TrafficBarView;->mAttached:Z

    if-eqz v1, :cond_12

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/TrafficChart$TrafficBarView;->postInvalidateOnAnimation()V

    :cond_12
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 721
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 722
    invoke-direct {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->contentHeightPx()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/TrafficChart$TrafficBarView;->setMeasuredDimension(II)V

    return-void
.end method

.method updateTheme([I)V
    .locals 3

    if-eqz p1, :cond_1

    .line 651
    array-length v0, p1

    const/4 v1, 0x4

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    .line 652
    aget v0, p1, v0

    iput v0, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cPrimary:I

    const/4 v0, 0x1

    .line 653
    aget v1, p1, v0

    iput v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    const/4 v2, 0x2

    .line 654
    aget v2, p1, v2

    iput v2, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cSub:I

    const/4 v2, 0x3

    .line 656
    aget p1, p1, v2

    if-ne p1, v0, :cond_0

    const/16 p1, 0x2e

    goto :goto_0

    :cond_0
    const/16 p1, 0x1a

    .line 657
    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iget v1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    iget v2, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cText:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {p1, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    iput p1, p0, Laurabuyfix/TrafficChart$TrafficBarView;->cTrack:I

    .line 659
    :cond_1
    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->invalidate()V

    return-void
.end method
