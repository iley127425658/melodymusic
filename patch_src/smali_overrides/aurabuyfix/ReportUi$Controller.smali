.class final Laurabuyfix/ReportUi$Controller;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Laurabuyfix/ReportData$DataUpdated;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Controller"
.end annotation


# instance fields
.field final accent:I

.field final act:Landroid/app/Activity;

.field final artistsCardBox:Landroid/widget/LinearLayout;

.field final backdropView:Landroid/view/View;

.field final cardBg:I

.field final content:Landroid/widget/LinearLayout;

.field final ctx:Landroid/content/Context;

.field final dark:Z

.field disposed:Z

.field final divider:I

.field entrancePlayed:Z

.field final entranceViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field firstLoaded:Z

.field final genreCardBox:Landroid/widget/LinearLayout;

.field final inline:Z

.field inlineBack:Ljava/lang/Runnable;

.field lastStats:Laurabuyfix/ReportData$Stats;

.field final liquidTabs:Laurabuyfix/LiquidGlassTabs;

.field private loadToken:I

.field loadingBox:Landroid/widget/LinearLayout;

.field manualPicked:Z

.field final pageBg:I

.field rangeMode:I

.field final recentCardBox:Landroid/widget/LinearLayout;

.field refreshSpinAnim:Landroid/animation/ValueAnimator;

.field final rhythmPeakTv:Landroid/widget/TextView;

.field final rhythmSubTv:Landroid/widget/TextView;

.field final rhythmView:Laurabuyfix/ReportUi$RhythmChartView;

.field final root:Landroid/view/View;

.field final secLabel:I

.field shownPlays:J

.field shownSecs:J

.field summaryAnim:Landroid/animation/ValueAnimator;

.field final summaryTv:Landroid/widget/TextView;

.field final tabModes:[I

.field final tabTvs:[Landroid/widget/TextView;

.field final textPri:I

.field final textSec:I

.field final wordSubTv:Landroid/widget/TextView;

.field final wordView:Laurabuyfix/ReportUi$WordCloudView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 182
    invoke-direct {p0, p1, v0, v1, v1}, Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V
    .locals 43

    move-object/from16 v6, p0

    move-object/from16 v1, p1

    move/from16 v0, p2

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    .line 185
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v15, 0x1

    .line 150
    iput v15, v6, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    const/4 v5, 0x0

    .line 151
    iput-boolean v5, v6, Laurabuyfix/ReportUi$Controller;->firstLoaded:Z

    .line 152
    iput-boolean v5, v6, Laurabuyfix/ReportUi$Controller;->manualPicked:Z

    .line 153
    iput-boolean v5, v6, Laurabuyfix/ReportUi$Controller;->disposed:Z

    .line 160
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    .line 161
    iput-boolean v5, v6, Laurabuyfix/ReportUi$Controller;->entrancePlayed:Z

    const/4 v3, 0x0

    .line 162
    iput-object v3, v6, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v7, 0x0

    .line 163
    iput-wide v7, v6, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    .line 164
    iput-wide v7, v6, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    .line 165
    iput-object v3, v6, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    const/4 v4, 0x3

    new-array v7, v4, [Landroid/widget/TextView;

    .line 168
    iput-object v7, v6, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    const/4 v7, 0x2

    .line 169
    filled-new-array {v15, v7, v4}, [I

    move-result-object v8

    iput-object v8, v6, Laurabuyfix/ReportUi$Controller;->tabModes:[I

    .line 179
    iput v5, v6, Laurabuyfix/ReportUi$Controller;->loadToken:I

    .line 186
    iput-object v1, v6, Laurabuyfix/ReportUi$Controller;->act:Landroid/app/Activity;

    .line 187
    iput-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    .line 188
    iput-boolean v0, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    .line 189
    iput-object v2, v6, Laurabuyfix/ReportUi$Controller;->backdropView:Landroid/view/View;

    .line 190
    iput-object v14, v6, Laurabuyfix/ReportUi$Controller;->inlineBack:Ljava/lang/Runnable;

    .line 191
    invoke-static/range {p1 .. p1}, Laurabuyfix/ReportUi;->access$000(Landroid/content/Context;)Z

    move-result v13

    iput-boolean v13, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    .line 192
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->pageBg(Z)I

    move-result v8

    iput v8, v6, Laurabuyfix/ReportUi$Controller;->pageBg:I

    .line 193
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->cardBg(Z)I

    move-result v9

    iput v9, v6, Laurabuyfix/ReportUi$Controller;->cardBg:I

    .line 194
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->textPrimary(Z)I

    move-result v12

    iput v12, v6, Laurabuyfix/ReportUi$Controller;->textPri:I

    .line 195
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->textSecondary(Z)I

    move-result v9

    iput v9, v6, Laurabuyfix/ReportUi$Controller;->textSec:I

    .line 196
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->sectionLabel(Z)I

    move-result v10

    iput v10, v6, Laurabuyfix/ReportUi$Controller;->secLabel:I

    .line 197
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->divider(Z)I

    move-result v10

    iput v10, v6, Laurabuyfix/ReportUi$Controller;->divider:I

    .line 198
    invoke-static {v13}, Laurabuyfix/AuraUiKit;->accent(Z)I

    move-result v11

    iput v11, v6, Laurabuyfix/ReportUi$Controller;->accent:I

    if-nez v0, :cond_1

    .line 201
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v10

    .line 202
    invoke-virtual {v10, v5}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 203
    invoke-virtual {v10, v8}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 204
    invoke-virtual {v10}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v3

    if-eqz v13, :cond_0

    and-int/lit16 v3, v3, -0x2011

    goto :goto_0

    :cond_0
    or-int/lit16 v3, v3, 0x2010

    .line 207
    :goto_0
    invoke-virtual {v10}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 208
    invoke-virtual {v10}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 211
    :cond_1
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_2

    move v8, v5

    .line 212
    :cond_2
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    if-eqz v0, :cond_3

    .line 215
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 216
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 217
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 218
    iput-object v3, v6, Laurabuyfix/ReportUi$Controller;->root:Landroid/view/View;

    goto :goto_1

    .line 220
    :cond_3
    iput-object v4, v6, Laurabuyfix/ReportUi$Controller;->root:Landroid/view/View;

    const/4 v3, 0x0

    .line 224
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v10, "dimen"

    const-string v7, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v8, v5, v10, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_4

    .line 225
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    int-to-float v5, v5

    .line 226
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 228
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_5

    goto :goto_3

    :cond_5
    move-object v2, v10

    .line 231
    :goto_3
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 232
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v15, 0x0

    .line 234
    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    move/from16 v20, v12

    .line 236
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {v12, v15}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 239
    new-instance v15, Laurabuyfix/NativeGlassView;

    invoke-direct {v15, v1, v13}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    .line 240
    invoke-virtual {v15, v2}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    move-object/from16 p3, v2

    const/4 v2, 0x2

    .line 241
    invoke-virtual {v15, v2, v11}, Laurabuyfix/NativeGlassView;->setIcon(II)V

    const/4 v2, 0x1

    .line 242
    invoke-virtual {v15, v2}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    const-string v2, "\u5237\u65b0"

    .line 243
    invoke-virtual {v15, v2}, Laurabuyfix/NativeGlassView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 244
    new-instance v2, Laurabuyfix/ReportUi$Controller$1;

    invoke-direct {v2, v6, v15}, Laurabuyfix/ReportUi$Controller$1;-><init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V

    invoke-virtual {v15, v2}, Laurabuyfix/NativeGlassView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v17, v12

    const-string v12, "\u6b63\u5728\u7edf\u8ba1\u4f60\u7684\u542c\u6b4c\u8db3\u8ff9\u2026"

    move-object/from16 v21, v7

    const/16 v7, 0x10

    move-object/from16 v22, v10

    const-string v10, "\u4eca\u5e74"

    move-object/from16 v23, v10

    const-string v10, "\u8fd17\u5929"

    move-object/from16 v24, v10

    const-string v10, "\u4eca\u5929"

    const/high16 v2, 0x41b00000    # 22.0f

    move-object/from16 v27, v10

    const/high16 v10, 0x41400000    # 12.0f

    move-object/from16 v28, v8

    if-eqz v0, :cond_7

    .line 254
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 255
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 256
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 257
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 258
    invoke-direct {v6, v12, v10, v9, v8}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v6, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    const/4 v9, 0x1

    .line 259
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 260
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 261
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v12, v8, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u6536\u8d77"

    const/high16 v10, 0x41500000    # 13.0f

    .line 262
    invoke-direct {v6, v2, v10, v11, v9}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v7, 0x11

    .line 263
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    const-string v7, "\u6536\u8d77\u542c\u6b4c\u7edf\u8ba1"

    .line 264
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 265
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 266
    new-instance v7, Laurabuyfix/ReportUi$Controller$2;

    invoke-direct {v7, v6}, Laurabuyfix/ReportUi$Controller$2;-><init>(Laurabuyfix/ReportUi$Controller;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42400000    # 48.0f

    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x42000000    # 32.0f

    invoke-static {v1, v10}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v7, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 272
    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 273
    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v10}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v10}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v2, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 275
    invoke-static {v1, v7}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 276
    invoke-virtual {v0, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, -0x1

    const/4 v2, -0x2

    const/4 v9, 0x0

    const/16 v10, 0xc

    const/4 v12, 0x0

    const/4 v15, 0x0

    move-object/from16 v29, v21

    move/from16 v17, v8

    move-object/from16 v30, v28

    move v8, v2

    move-object/from16 v2, v23

    move-object/from16 v31, v24

    move-object/from16 v32, v27

    move/from16 v33, v11

    move v11, v12

    move/from16 v34, v20

    move v12, v15

    move v15, v13

    move-object/from16 v13, p1

    .line 277
    invoke-static/range {v7 .. v13}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    move-object/from16 v13, v29

    invoke-virtual {v13, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    new-instance v7, Laurabuyfix/LiquidGlassTabs;

    move-object/from16 v0, v31

    move-object/from16 v11, v32

    filled-new-array {v11, v0, v2}, [Ljava/lang/String;

    move-result-object v8

    new-instance v9, Laurabuyfix/ReportUi$Controller$3;

    invoke-direct {v9, v6}, Laurabuyfix/ReportUi$Controller$3;-><init>(Laurabuyfix/ReportUi$Controller;)V

    move-object v0, v7

    move-object/from16 v1, p1

    move-object/from16 v11, p3

    move-object/from16 v10, v22

    move v2, v15

    move-object v12, v3

    move-object v3, v11

    move-object v11, v4

    const/4 v15, 0x3

    move-object v4, v8

    move-object/from16 p1, v12

    move/from16 v8, v17

    move v12, v5

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Laurabuyfix/LiquidGlassTabs;-><init>(Landroid/content/Context;ZLandroid/view/View;[Ljava/lang/String;Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;)V

    iput-object v7, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    move/from16 v4, v33

    move/from16 v5, v34

    .line 286
    invoke-virtual {v7, v4, v5}, Laurabuyfix/LiquidGlassTabs;->setColors(II)V

    move v5, v8

    :goto_4
    if-ge v5, v15, :cond_6

    .line 287
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    invoke-virtual {v1}, Laurabuyfix/LiquidGlassTabs;->getTabViews()[Landroid/widget/TextView;

    move-result-object v1

    aget-object v1, v1, v5

    aput-object v1, v0, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 288
    :cond_6
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    const/16 v20, -0x1

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v21

    const/16 v22, 0x0

    const/16 v23, 0x4

    const/16 v24, 0x0

    const/16 v25, 0x6

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v26, v1

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v37, p1

    move-object/from16 v35, v10

    move-object/from16 v38, v11

    move/from16 v40, v12

    const/high16 v2, 0x41400000    # 12.0f

    move v12, v8

    goto/16 :goto_7

    :cond_7
    move-object/from16 v36, p3

    move-object/from16 v37, v3

    move-object v9, v4

    move v4, v11

    move-object/from16 v16, v12

    move v3, v13

    move-object/from16 v13, v21

    move-object/from16 v35, v22

    move-object/from16 v2, v23

    move-object/from16 v0, v24

    move-object/from16 v11, v27

    move-object/from16 v30, v28

    const/4 v8, 0x0

    const/high16 v10, 0x41500000    # 13.0f

    move v12, v5

    move/from16 v5, v20

    const/16 v18, -0x1

    move-object/from16 v32, v11

    const/high16 v11, 0x42300000    # 44.0f

    .line 290
    invoke-static {v1, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v20

    const/16 v21, 0x0

    add-int/lit8 v22, v12, 0x8

    const/16 v23, 0x0

    const/16 v24, 0x0

    move/from16 v7, v18

    move/from16 v8, v20

    move-object/from16 v38, v9

    move/from16 v9, v21

    move/from16 v18, v10

    move/from16 v10, v22

    move-object/from16 v39, v32

    move/from16 v11, v23

    move/from16 v40, v12

    move-object/from16 v42, v16

    move-object/from16 v41, v17

    move/from16 v12, v24

    move/from16 v33, v4

    move-object v4, v13

    move-object/from16 v13, p1

    invoke-static/range {v7 .. v13}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    move-object/from16 v8, v41

    invoke-virtual {v4, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v7, Laurabuyfix/NativeGlassView;

    invoke-direct {v7, v1, v3}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    move-object/from16 v10, v36

    .line 292
    invoke-virtual {v7, v10}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    const/4 v9, 0x1

    .line 293
    invoke-virtual {v7, v9, v5}, Laurabuyfix/NativeGlassView;->setIcon(II)V

    .line 294
    invoke-virtual {v7, v9}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    const-string v9, "\u8fd4\u56de"

    .line 295
    invoke-virtual {v7, v9}, Laurabuyfix/NativeGlassView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 296
    new-instance v9, Laurabuyfix/ReportUi$Controller$4;

    invoke-direct {v9, v6, v14, v1}, Laurabuyfix/ReportUi$Controller$4;-><init>(Laurabuyfix/ReportUi$Controller;Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {v7, v9}, Laurabuyfix/NativeGlassView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v1, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v9, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41b00000    # 22.0f

    .line 300
    invoke-static {v1, v12}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v13

    const/4 v12, 0x0

    invoke-virtual {v9, v13, v12, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 301
    invoke-virtual {v8, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v7, "\u542c\u6b4c\u7edf\u8ba1"

    const/high16 v9, 0x41a00000    # 20.0f

    const/4 v13, 0x1

    .line 303
    invoke-direct {v6, v7, v9, v5, v13}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v9, -0x435c28f6    # -0.02f

    .line 304
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v9, 0x11

    .line 305
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 306
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v9, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x42a00000    # 80.0f

    .line 308
    invoke-static {v1, v13}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v13}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v9, v11, v12, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 309
    invoke-virtual {v8, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x42300000    # 44.0f

    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v13

    const/16 v9, 0x35

    invoke-direct {v7, v11, v13, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v9, 0x41b00000    # 22.0f

    .line 312
    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v9

    iput v9, v7, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 313
    invoke-virtual {v8, v15, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    new-instance v7, Laurabuyfix/LiquidGlassTabs;

    move-object/from16 v8, v39

    filled-new-array {v8, v0, v2}, [Ljava/lang/String;

    move-result-object v8

    new-instance v9, Laurabuyfix/ReportUi$Controller$5;

    invoke-direct {v9, v6}, Laurabuyfix/ReportUi$Controller$5;-><init>(Laurabuyfix/ReportUi$Controller;)V

    move-object v0, v7

    move-object/from16 v1, p1

    move/from16 v11, v18

    move v2, v3

    move-object v3, v10

    move-object v13, v4

    move/from16 v10, v33

    move-object v4, v8

    move v8, v5

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Laurabuyfix/LiquidGlassTabs;-><init>(Landroid/content/Context;ZLandroid/view/View;[Ljava/lang/String;Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;)V

    iput-object v7, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    .line 323
    invoke-virtual {v7, v10, v8}, Laurabuyfix/LiquidGlassTabs;->setColors(II)V

    move v5, v12

    const/4 v0, 0x3

    :goto_5
    if-ge v5, v0, :cond_8

    .line 324
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    iget-object v2, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    invoke-virtual {v2}, Laurabuyfix/LiquidGlassTabs;->getTabViews()[Landroid/widget/TextView;

    move-result-object v2

    aget-object v2, v2, v5

    aput-object v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 325
    :cond_8
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    const/16 v20, -0x1

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x42300000    # 44.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v21

    const/16 v22, 0x14

    const/16 v23, 0xc

    const/16 v24, 0x14

    const/16 v25, 0x0

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v26, v1

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    iget v0, v6, Laurabuyfix/ReportUi$Controller;->accent:I

    move-object/from16 v1, v42

    invoke-direct {v6, v1, v11, v0, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    const/4 v1, 0x1

    .line 328
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 329
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v1, 0x10

    .line 330
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 331
    iget-boolean v1, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v1, :cond_9

    const v1, 0x2662a0ff

    goto :goto_6

    :cond_9
    const v1, 0x1a3482ff

    :goto_6
    const/high16 v2, 0x41700000    # 15.0f

    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Laurabuyfix/ReportUi;->access$400(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 332
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v12, v3, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v20, -0x2

    .line 333
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v1, v3}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v21

    const/16 v22, 0x14

    const/16 v23, 0xa

    const/16 v24, 0x14

    const/16 v25, 0x0

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v26, v1

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    :goto_7
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v6, Laurabuyfix/ReportUi$Controller;->content:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    .line 337
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 338
    iget-boolean v0, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v0, :cond_a

    move v5, v12

    goto :goto_8

    :cond_a
    const/16 v5, 0x12

    :goto_8
    if-eqz v0, :cond_b

    move v0, v12

    goto :goto_9

    :cond_b
    const/16 v0, 0x18

    :goto_9
    const-string v1, "\u542c\u6b4c\u98ce\u683c"

    .line 341
    invoke-direct {v6, v1}, Laurabuyfix/ReportUi$Controller;->makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v23, 0x4

    iget-boolean v3, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v3, :cond_c

    const/16 v25, 0x6

    goto :goto_a

    :cond_c
    const/16 v25, 0x8

    :goto_a
    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v0

    move/from16 v24, v0

    move-object/from16 v26, v3

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->makeCard()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v6, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v23, 0x0

    const/16 v25, 0x2

    .line 343
    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v5

    move/from16 v24, v5

    move-object/from16 v26, v3

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u542c\u6b4c\u65f6\u95f4"

    .line 345
    invoke-direct {v6, v3}, Laurabuyfix/ReportUi$Controller;->makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    iget-boolean v9, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v9, :cond_d

    const/16 v23, 0x8

    goto :goto_b

    :cond_d
    const/16 v23, 0xa

    :goto_b
    if-eqz v9, :cond_e

    const/16 v25, 0x6

    goto :goto_c

    :cond_e
    const/16 v25, 0x8

    :goto_c
    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v0

    move/from16 v24, v0

    move-object/from16 v26, v9

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->makeCard()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 347
    iget-boolean v9, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v9, :cond_f

    const/high16 v9, 0x41600000    # 14.0f

    goto :goto_d

    :cond_f
    const/high16 v9, 0x41800000    # 16.0f

    :goto_d
    iget v11, v6, Laurabuyfix/ReportUi$Controller;->textPri:I

    const-string v15, "\u4ec0\u4e48\u65f6\u95f4\u6bb5\u6700\u7231\u542c\u6b4c"

    const/4 v4, 0x1

    invoke-direct {v6, v15, v9, v11, v4}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/ReportUi$Controller;->rhythmPeakTv:Landroid/widget/TextView;

    .line 348
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, ""

    .line 349
    iget v9, v6, Laurabuyfix/ReportUi$Controller;->textSec:I

    invoke-direct {v6, v4, v2, v9, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/ReportUi$Controller;->rhythmSubTv:Landroid/widget/TextView;

    const/4 v15, -0x1

    const/16 v16, -0x2

    const/16 v17, 0x0

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 350
    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v21, v9

    invoke-static/range {v15 .. v21}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v4, Laurabuyfix/ReportUi$RhythmChartView;

    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget v11, v6, Laurabuyfix/ReportUi$Controller;->textSec:I

    iget v15, v6, Laurabuyfix/ReportUi$Controller;->divider:I

    iget v10, v6, Laurabuyfix/ReportUi$Controller;->accent:I

    iget-boolean v8, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    move/from16 v18, v15

    move-object v15, v4

    move-object/from16 v16, v9

    move/from16 v17, v11

    move/from16 v19, v10

    move/from16 v20, v8

    invoke-direct/range {v15 .. v20}, Laurabuyfix/ReportUi$RhythmChartView;-><init>(Landroid/content/Context;IIIZ)V

    iput-object v4, v6, Laurabuyfix/ReportUi$Controller;->rhythmView:Laurabuyfix/ReportUi$RhythmChartView;

    const/16 v19, -0x1

    .line 352
    iget-object v8, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v9, 0x43320000    # 178.0f

    invoke-static {v8, v9}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v20

    const/16 v21, 0x0

    const/16 v22, 0xc

    const/16 v23, 0x0

    const/16 v24, 0x0

    iget-object v8, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v25, v8

    invoke-static/range {v19 .. v25}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v25, 0x2

    .line 353
    iget-object v4, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v5

    move/from16 v24, v5

    move-object/from16 v26, v4

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "\u5e38\u542c\u6b4c\u624b"

    .line 355
    invoke-direct {v6, v4}, Laurabuyfix/ReportUi$Controller;->makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v4

    iget-boolean v8, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v8, :cond_10

    const/16 v23, 0x8

    goto :goto_e

    :cond_10
    const/16 v23, 0xa

    :goto_e
    if-eqz v8, :cond_11

    const/16 v25, 0x6

    goto :goto_f

    :cond_11
    const/16 v25, 0x8

    :goto_f
    iget-object v8, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v0

    move/from16 v24, v0

    move-object/from16 v26, v8

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->makeCard()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/ReportUi$Controller;->artistsCardBox:Landroid/widget/LinearLayout;

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v23, 0x0

    const/16 v25, 0x2

    .line 357
    iget-object v8, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v5

    move/from16 v24, v5

    move-object/from16 v26, v8

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v8, "\u6700\u8fd1"

    .line 359
    invoke-direct {v6, v8}, Laurabuyfix/ReportUi$Controller;->makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    iget-boolean v9, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v9, :cond_12

    const/16 v23, 0x8

    goto :goto_10

    :cond_12
    const/16 v23, 0xa

    :goto_10
    if-eqz v9, :cond_13

    const/16 v25, 0x6

    goto :goto_11

    :cond_13
    const/16 v25, 0x8

    :goto_11
    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v0

    move/from16 v24, v0

    move-object/from16 v26, v9

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->makeCard()Landroid/widget/LinearLayout;

    move-result-object v8

    iput-object v8, v6, Laurabuyfix/ReportUi$Controller;->recentCardBox:Landroid/widget/LinearLayout;

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v23, 0x0

    const/16 v25, 0x2

    .line 361
    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v5

    move/from16 v24, v5

    move-object/from16 v26, v9

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "\u4f60\u7684\u8bcd\u4e91"

    .line 363
    invoke-direct {v6, v9}, Laurabuyfix/ReportUi$Controller;->makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    iget-boolean v10, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v10, :cond_14

    const/16 v23, 0x8

    goto :goto_12

    :cond_14
    const/16 v23, 0xa

    :goto_12
    if-eqz v10, :cond_15

    const/16 v25, 0x6

    goto :goto_13

    :cond_15
    const/16 v25, 0x8

    :goto_13
    iget-object v10, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v0

    move/from16 v24, v0

    move-object/from16 v26, v10

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->makeCard()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v9, "\u6765\u81ea\u5e38\u542c\u6b4c\u66f2\u7684\u6b4c\u8bcd\uff0c\u542c\u5f97\u8d8a\u591a\u7684\u8bcd\u8d8a\u5927"

    .line 365
    iget v10, v6, Laurabuyfix/ReportUi$Controller;->textSec:I

    invoke-direct {v6, v9, v2, v10, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v6, Laurabuyfix/ReportUi$Controller;->wordSubTv:Landroid/widget/TextView;

    .line 366
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    new-instance v9, Laurabuyfix/ReportUi$WordCloudView;

    iget-object v10, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v11, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    invoke-direct {v9, v10, v11}, Laurabuyfix/ReportUi$WordCloudView;-><init>(Landroid/content/Context;Z)V

    iput-object v9, v6, Laurabuyfix/ReportUi$Controller;->wordView:Laurabuyfix/ReportUi$WordCloudView;

    const/4 v15, -0x1

    .line 368
    iget-object v10, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v11, 0x439b0000    # 310.0f

    invoke-static {v10, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x8

    const/16 v19, 0x0

    const/16 v20, 0x0

    iget-object v10, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v21, v10

    invoke-static/range {v15 .. v21}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v20, -0x1

    const/16 v21, -0x2

    const/16 v23, 0x0

    .line 369
    iget-boolean v9, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v9, :cond_16

    const/16 v25, 0x8

    goto :goto_14

    :cond_16
    const/16 v9, 0x1a

    move/from16 v25, v9

    :goto_14
    iget-object v9, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v22, v5

    move/from16 v24, v5

    move-object/from16 v26, v9

    invoke-static/range {v20 .. v26}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    iget-object v5, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 372
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 373
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 374
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 375
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 377
    iget-boolean v0, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v0, :cond_17

    move-object/from16 v3, v37

    .line 378
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 379
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_16

    .line 381
    :cond_17
    new-instance v3, Laurabuyfix/NativeGlassView;

    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v1, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    invoke-direct {v3, v0, v1}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    move-object/from16 v4, v35

    .line 382
    invoke-virtual {v3, v4}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 383
    invoke-virtual {v3, v0}, Laurabuyfix/NativeGlassView;->setCornerRadiusPx(F)V

    .line 384
    invoke-virtual {v3, v12}, Laurabuyfix/NativeGlassView;->setDrawRim(Z)V

    .line 385
    invoke-virtual {v3, v12}, Laurabuyfix/NativeGlassView;->setPressScaleEnabled(Z)V

    .line 386
    invoke-virtual {v3, v0}, Laurabuyfix/NativeGlassView;->setBlurDp(F)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 387
    invoke-virtual {v3, v0, v2}, Laurabuyfix/NativeGlassView;->setRefractionDp(FF)V

    .line 388
    iget-boolean v0, v6, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v0, :cond_18

    const/high16 v0, 0x4a000000    # 2097152.0f

    goto :goto_15

    :cond_18
    const v0, 0x3dffffff    # 0.12499999f

    :goto_15
    invoke-virtual {v3, v0}, Laurabuyfix/NativeGlassView;->setTintColor(I)V

    .line 389
    invoke-virtual {v3, v12}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    if-eqz v14, :cond_19

    const/16 v0, 0x8

    .line 390
    invoke-virtual {v3, v0}, Laurabuyfix/NativeGlassView;->setVisibility(I)V

    .line 391
    :cond_19
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x430c0000    # 140.0f

    .line 392
    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v8, v30

    .line 391
    invoke-virtual {v8, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    invoke-virtual {v4, v12}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 397
    invoke-virtual {v4, v12}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 398
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move/from16 v1, v40

    add-int/lit16 v5, v1, 0x98

    int-to-float v1, v5

    invoke-static {v0, v1}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v4, v12, v0, v12, v12}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 399
    invoke-virtual {v4, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 400
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v38

    invoke-virtual {v2, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v0, v1, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    new-instance v9, Laurabuyfix/ReportUi$Controller$6;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v13

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller$6;-><init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;Landroid/widget/FrameLayout;)V

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 416
    :goto_16
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->buildLoadingSkeleton()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Laurabuyfix/ReportUi$Controller;->loadingBox:Landroid/widget/LinearLayout;

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/16 v13, 0x12

    .line 417
    iget-object v14, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v8 .. v14}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->loadingBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 420
    invoke-direct/range {p0 .. p0}, Laurabuyfix/ReportUi$Controller;->refreshTabStyles()V

    .line 421
    invoke-static/range {p0 .. p0}, Laurabuyfix/ReportData;->setListener(Laurabuyfix/ReportData$DataUpdated;)V

    .line 422
    iget v0, v6, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    invoke-virtual {v6, v0}, Laurabuyfix/ReportUi$Controller;->switchRange(I)V

    return-void
.end method

.method static synthetic access$100(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Laurabuyfix/ReportUi$Controller;->spinRefreshIcon(Laurabuyfix/NativeGlassView;)V

    return-void
.end method

.method static synthetic access$600(Laurabuyfix/ReportUi$Controller;)I
    .locals 0

    .line 144
    iget p0, p0, Laurabuyfix/ReportUi$Controller;->loadToken:I

    return p0
.end method

.method private addBar(Landroid/widget/LinearLayout;IIII)V
    .locals 4

    .line 465
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v1, p0, Laurabuyfix/ReportUi$Controller;->dark:Z

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v0, v1, v2}, Laurabuyfix/AuraUiKit;->shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v0

    .line 466
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v2, v3}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    int-to-float p3, p3

    invoke-static {v2, p3}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p3

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 467
    iget-object p2, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    int-to-float p3, p4

    invoke-static {p2, p3}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p2

    iput p2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 468
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    int-to-float p2, p5

    invoke-static {p0, p2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 469
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private animateSummary(Ljava/lang/String;JJ)V
    .locals 16

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-wide/from16 v13, p2

    .line 638
    :try_start_0
    iget-object v0, v11, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 639
    iput-object v0, v11, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x0

    cmp-long v2, v13, v0

    if-gtz v2, :cond_1

    .line 641
    iput-wide v0, v11, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    iput-wide v0, v11, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    .line 642
    iget-object v0, v11, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u8fd8\u6ca1\u6709\u542c\u6b4c\u8bb0\u5f55\uff0c\u64ad\u653e\u51e0\u9996\u6b4c\u540e\u518d\u6765\u770b\u770b\u5427"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 645
    :cond_1
    iget-boolean v2, v11, Laurabuyfix/ReportUi$Controller;->entrancePlayed:Z

    if-eqz v2, :cond_2

    iget-wide v3, v11, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    goto :goto_0

    :cond_2
    move-wide v3, v0

    :goto_0
    if-eqz v2, :cond_3

    .line 646
    iget-wide v0, v11, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    :cond_3
    move-wide v6, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 647
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v15

    .line 648
    iput-object v15, v11, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x2f8

    .line 649
    invoke-virtual {v15, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 650
    sget-object v0, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v15, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v0, 0x1

    new-array v10, v0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v10, v0

    .line 652
    new-instance v8, Laurabuyfix/ReportUi$Controller$10;

    move-object v0, v8

    move-object/from16 v1, p0

    move-wide v2, v3

    move-wide/from16 v4, p2

    move-object v13, v8

    move-wide/from16 v8, p4

    move-object v14, v10

    move-object/from16 v10, p1

    invoke-direct/range {v0 .. v10}, Laurabuyfix/ReportUi$Controller$10;-><init>(Laurabuyfix/ReportUi$Controller;JJJJLjava/lang/String;)V

    invoke-virtual {v15, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 660
    new-instance v9, Laurabuyfix/ReportUi$Controller$11;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move-wide/from16 v4, p2

    move-wide/from16 v6, p4

    move-object/from16 v8, p1

    invoke-direct/range {v0 .. v8}, Laurabuyfix/ReportUi$Controller$11;-><init>(Laurabuyfix/ReportUi$Controller;[ZLandroid/animation/ValueAnimator;JJLjava/lang/String;)V

    invoke-virtual {v15, v9}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 670
    invoke-virtual {v15}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 672
    :catchall_0
    iget-object v0, v11, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u5171\u542c\u6b4c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, p2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u6b21 \u00b7 \u7d2f\u8ba1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p5}, Laurabuyfix/ReportData;->formatDurationZh(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildLoadingSkeleton()Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v6, p0

    .line 427
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 428
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 429
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 430
    iget v1, v6, Laurabuyfix/ReportUi$Controller;->cardBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 431
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v2, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    const/high16 v9, 0x41800000    # 16.0f

    const/high16 v10, 0x41c00000    # 24.0f

    if-eqz v2, :cond_0

    move v2, v9

    goto :goto_0

    :cond_0
    move v2, v10

    :goto_0
    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$500(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 432
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 433
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v0, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v1, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v2, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v3, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 435
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 436
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v2, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    const/16 v12, 0xe

    if-eqz v2, :cond_1

    move v2, v12

    goto :goto_1

    :cond_1
    const/16 v2, 0x16

    :goto_1
    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x28

    int-to-float v2, v2

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    .line 437
    iget-object v2, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v2, v3}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v14, v13

    const v0, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, v14

    .line 439
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0x12

    const/4 v4, 0x0

    const/16 v5, 0xe

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const/16 v3, 0xd

    const/16 v5, 0xa

    move v2, v13

    .line 440
    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v14

    .line 441
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v5, 0x16

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const/16 v3, 0x84

    move v2, v13

    .line 443
    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const v0, 0x3ee147ae    # 0.44f

    mul-float/2addr v0, v14

    .line 444
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0xf

    const/16 v5, 0xe

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const/16 v3, 0xd

    const/16 v5, 0xa

    move v2, v13

    .line 445
    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    const v0, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, v14

    .line 446
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    .line 449
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 450
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 451
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 452
    iget v1, v6, Laurabuyfix/ReportUi$Controller;->cardBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 453
    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget-boolean v2, v6, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v9, v10

    :goto_2
    invoke-static {v1, v9}, Laurabuyfix/ReportUi;->access$500(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 454
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 455
    iget-object v0, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v0, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v3, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v4, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v15, v0, v1, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v9, 0x0

    move v10, v9

    :goto_3
    const/4 v0, 0x3

    if-ge v10, v0, :cond_5

    const/16 v3, 0xd

    if-nez v10, :cond_3

    move v4, v9

    goto :goto_4

    :cond_3
    move v4, v12

    :goto_4
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move v2, v13

    .line 457
    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    if-ne v10, v8, :cond_4

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_5

    :cond_4
    const v0, 0x3f3851ec    # 0.72f

    :goto_5
    mul-float/2addr v0, v14

    .line 458
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0xb

    const/16 v4, 0x8

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    invoke-direct/range {v0 .. v5}, Laurabuyfix/ReportUi$Controller;->addBar(Landroid/widget/LinearLayout;IIII)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_5
    const/4 v0, -0x1

    const/4 v1, -0x2

    const/4 v2, 0x0

    const/16 v3, 0xe

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 460
    iget-object v6, v6, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v0 .. v6}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v7
.end method

.method private makeCard()Landroid/widget/LinearLayout;
    .locals 6

    .line 535
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 536
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 537
    iget-boolean v2, p0, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v2, :cond_1

    .line 538
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 539
    iget-boolean v3, p0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v3, :cond_0

    const v3, 0x66161c26

    goto :goto_0

    :cond_0
    const v3, -0x40000001    # -1.9999999f

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 540
    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Laurabuyfix/ReportUi;->access$500(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 541
    iget v3, p0, Laurabuyfix/ReportUi$Controller;->divider:I

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 542
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 543
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v5, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {p0, v4}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_1

    .line 545
    :cond_1
    iget v1, p0, Laurabuyfix/ReportUi$Controller;->cardBg:I

    const/high16 v2, 0x41c00000    # 24.0f

    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Laurabuyfix/ReportUi;->access$400(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 546
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v3, v4}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v5, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v2

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {p0, v4}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    :goto_1
    return-object v0
.end method

.method private makeSectionHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 4

    .line 528
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 529
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 530
    iget-boolean v1, p0, Laurabuyfix/ReportUi$Controller;->inline:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x41580000    # 13.5f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41700000    # 15.0f

    :goto_0
    iget v2, p0, Laurabuyfix/ReportUi$Controller;->secLabel:I

    const/4 v3, 0x1

    invoke-direct {p0, p1, v1, v2, v3}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 519
    new-instance v0, Landroid/widget/TextView;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 520
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 522
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 523
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private maybePlayEntrance()V
    .locals 8

    .line 677
    iget-boolean v0, p0, Laurabuyfix/ReportUi$Controller;->entrancePlayed:Z

    if-eqz v0, :cond_0

    return-void

    .line 678
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->lastStats:Laurabuyfix/ReportData$Stats;

    if-eqz v0, :cond_6

    iget v0, v0, Laurabuyfix/ReportData$Stats;->totalPlays:I

    if-gtz v0, :cond_1

    goto/16 :goto_3

    :cond_1
    const/4 v0, 0x1

    .line 679
    iput-boolean v0, p0, Laurabuyfix/ReportUi$Controller;->entrancePlayed:Z

    .line 680
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/AuraUiKit;->animationsEnabled(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_4

    .line 681
    :goto_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 682
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void

    .line 686
    :cond_4
    :goto_1
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    .line 688
    :try_start_1
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_5

    goto :goto_2

    .line 690
    :cond_5
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 691
    iget-object v4, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v4, v5}, Laurabuyfix/ReportUi;->access$500(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 692
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0x1a4

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-long v4, v2

    const-wide/16 v6, 0x32

    mul-long/2addr v4, v6

    .line 693
    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v4, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    return-void
.end method

.method private refreshTabStyles()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_4

    .line 560
    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->tabModes:[I

    aget v3, v3, v1

    iget v4, p0, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    if-eqz v3, :cond_1

    move v2, v1

    .line 562
    :cond_1
    iget-object v4, p0, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    aget-object v4, v4, v1

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 563
    iget-object v4, p0, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    aget-object v4, v4, v1

    if-eqz v3, :cond_2

    iget v5, p0, Laurabuyfix/ReportUi$Controller;->accent:I

    goto :goto_2

    :cond_2
    iget v5, p0, Laurabuyfix/ReportUi$Controller;->textPri:I

    :goto_2
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 564
    iget-object v4, p0, Laurabuyfix/ReportUi$Controller;->tabTvs:[Landroid/widget/TextView;

    aget-object v4, v4, v1

    if-eqz v3, :cond_3

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_3
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 566
    :cond_4
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->liquidTabs:Laurabuyfix/LiquidGlassTabs;

    if-eqz p0, :cond_5

    invoke-virtual {p0, v2}, Laurabuyfix/LiquidGlassTabs;->setSelectedIndex(I)V

    :cond_5
    return-void
.end method

.method private renderArtistsCard(Laurabuyfix/ReportData$Stats;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 717
    iget-object v2, v0, Laurabuyfix/ReportUi$Controller;->artistsCardBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 718
    iget-object v2, v1, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 719
    iget-object v1, v0, Laurabuyfix/ReportUi$Controller;->artistsCardBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41600000    # 14.0f

    iget v4, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    const-string v5, "\u6682\u65e0\u5e38\u542c\u6b4c\u624b\u6570\u636e"

    invoke-direct {v0, v5, v2, v4, v3}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    move v2, v3

    .line 722
    :goto_0
    iget-object v4, v1, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_e

    .line 723
    iget-object v4, v1, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/ReportData$ArtistAgg;

    .line 724
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 725
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 726
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-lez v2, :cond_1

    .line 728
    new-instance v6, Landroid/view/View;

    iget-object v7, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 729
    iget v7, v0, Laurabuyfix/ReportUi$Controller;->divider:I

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 730
    iget-object v7, v0, Laurabuyfix/ReportUi$Controller;->artistsCardBox:Landroid/widget/LinearLayout;

    const/4 v8, -0x1

    const/4 v9, 0x1

    const/16 v10, 0x5a

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v14, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v8 .. v14}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const/4 v6, 0x1

    if-nez v2, :cond_2

    .line 733
    iget v7, v0, Laurabuyfix/ReportUi$Controller;->accent:I

    goto :goto_1

    :cond_2
    if-ne v2, v6, :cond_4

    iget-boolean v7, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v7, :cond_3

    const v7, -0x805810

    goto :goto_1

    :cond_3
    const v7, -0xb07c2a

    goto :goto_1

    :cond_4
    const/4 v7, 0x2

    if-ne v2, v7, :cond_6

    iget-boolean v7, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v7, :cond_5

    const v7, -0x1a5f94

    goto :goto_1

    :cond_5
    const v7, -0x2b7bb9

    goto :goto_1

    :cond_6
    iget v7, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    :goto_1
    add-int/lit8 v8, v2, 0x1

    .line 734
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x41800000    # 16.0f

    invoke-direct {v0, v9, v10, v7, v6}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v9, 0x11

    .line 735
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 736
    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v11, 0x41c00000    # 24.0f

    invoke-static {v10, v11}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xa

    const/16 v17, 0x0

    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v18, v10

    invoke-static/range {v12 .. v18}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 739
    iget-object v10, v4, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_7

    iget-object v10, v4, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-virtual {v10, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_7
    const-string v10, "\u266a"

    :goto_2
    const/high16 v11, 0x41880000    # 17.0f

    .line 740
    iget v12, v0, Laurabuyfix/ReportUi$Controller;->accent:I

    invoke-direct {v0, v10, v11, v12, v6}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 741
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 742
    iget-boolean v9, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v9, :cond_8

    const v9, -0xe0d2bc

    goto :goto_3

    :cond_8
    const v9, -0x170d01

    :goto_3
    const/high16 v11, 0x42480000    # 50.0f

    iget-object v12, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v9, v11, v12}, Laurabuyfix/ReportUi;->access$400(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 743
    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setClipToOutline(Z)V

    .line 744
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 747
    new-instance v9, Landroid/widget/ImageView;

    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 748
    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 749
    invoke-virtual {v9, v6}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 750
    new-instance v10, Laurabuyfix/ReportUi$Controller$12;

    invoke-direct {v10, v0}, Laurabuyfix/ReportUi$Controller$12;-><init>(Laurabuyfix/ReportUi$Controller;)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 755
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 758
    iget-object v10, v4, Laurabuyfix/ReportData$ArtistAgg;->avatarUrl:Ljava/lang/String;

    if-nez v10, :cond_9

    const-string v10, ""

    goto :goto_4

    :cond_9
    iget-object v10, v4, Laurabuyfix/ReportData$ArtistAgg;->avatarUrl:Ljava/lang/String;

    .line 759
    :goto_4
    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 760
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_a

    invoke-static {v10, v9}, Laurabuyfix/ReportUi;->access$900(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 761
    :cond_a
    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-static {v9, v10}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v11

    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v9, v10}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xc

    const/16 v16, 0x0

    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v17, v9

    invoke-static/range {v11 .. v17}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 763
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 764
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 765
    iget-object v9, v4, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    const/high16 v10, 0x41700000    # 15.0f

    iget v11, v0, Laurabuyfix/ReportUi$Controller;->textPri:I

    invoke-direct {v0, v9, v10, v11, v6}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 766
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 767
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 768
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 769
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u542c\u8fc7 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v4, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u6b21"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 770
    iget v10, v4, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    const/16 v11, 0x3c

    if-lt v10, v11, :cond_b

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v4, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    int-to-long v11, v9

    invoke-static {v11, v12}, Laurabuyfix/ReportData;->formatDurationZh(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 771
    :cond_b
    iget v10, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v9, v11, v10, v3}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x0

    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v18, v10

    invoke-static/range {v12 .. v18}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 772
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v3, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 774
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v4, v4, Laurabuyfix/ReportData$ArtistAgg;->share:F

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v9, "%.1f%%"

    invoke-static {v7, v9, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget v7, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    invoke-direct {v0, v4, v11, v7, v3}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/4 v9, -0x2

    const/16 v11, 0xa

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 775
    iget-object v15, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v9 .. v15}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    iget-object v4, v0, Laurabuyfix/ReportUi$Controller;->artistsCardBox:Landroid/widget/LinearLayout;

    const/4 v9, -0x1

    const/4 v11, 0x0

    const/16 v7, 0x9

    if-nez v2, :cond_c

    move v12, v3

    goto :goto_5

    :cond_c
    move v12, v7

    :goto_5
    const/4 v13, 0x0

    iget-object v14, v1, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    sub-int/2addr v14, v6

    if-ne v2, v14, :cond_d

    move v14, v3

    goto :goto_6

    :cond_d
    move v14, v7

    :goto_6
    iget-object v15, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v9 .. v15}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v2, v8

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method private renderGenreCard(Laurabuyfix/ReportData$Stats;)V
    .locals 11

    .line 699
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 700
    iget v0, p1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Laurabuyfix/ReportData$Stats;->genreLoading:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 704
    :cond_0
    iget-object v0, p1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u4f60\u7684\u672c\u547d\u98ce\u683c\u662f\u300c"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Laurabuyfix/ReportData$Stats;->topGenreLabel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Laurabuyfix/ReportUi$Controller;->textPri:I

    const/4 v3, 0x1

    const/high16 v4, 0x41880000    # 17.0f

    invoke-direct {p0, v0, v4, v2, v3}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 706
    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xa

    iget-object v9, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v3 .. v9}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    new-instance v0, Laurabuyfix/ReportUi$GenrePieView;

    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget v3, p0, Laurabuyfix/ReportUi$Controller;->textPri:I

    iget v4, p0, Laurabuyfix/ReportUi$Controller;->textSec:I

    iget-boolean v5, p0, Laurabuyfix/ReportUi$Controller;->dark:Z

    invoke-direct {v0, v2, v3, v4, v5}, Laurabuyfix/ReportUi$GenrePieView;-><init>(Landroid/content/Context;IIZ)V

    .line 708
    iget-object v2, p1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Laurabuyfix/ReportUi$GenrePieView;->setGenres(Ljava/util/List;)V

    .line 709
    iget-object v2, p1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    mul-int/lit8 v2, v2, 0x1e

    add-int/lit8 v2, v2, 0xc

    const/16 v3, 0xa8

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 710
    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    const/4 v4, -0x1

    iget-object v5, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    int-to-float v2, v2

    invoke-static {v5, v2}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v5

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget-object v10, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v4 .. v10}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    :cond_1
    iget-boolean v0, p1, Laurabuyfix/ReportData$Stats;->genreLoading:Z

    if-eqz v0, :cond_2

    const-string v0, "\u90e8\u5206\u6b4c\u66f2\u6d41\u6d3e\u6b63\u5728\u8865\u5145\u7edf\u8ba1\u4e2d\u2026"

    goto :goto_0

    :cond_2
    const-string v0, "\u57fa\u4e8e\u4f60\u5e38\u542c\u6b4c\u66f2\u7684 QQ \u97f3\u4e50\u6d41\u6d3e\u6807\u7b7e\u7edf\u8ba1\uff08\u5355\u6b21\u542c\u6ee1 2 \u5206\u949f\u8ba1\u5165\uff09"

    :goto_0
    const/high16 v2, 0x41400000    # 12.0f

    iget v3, p0, Laurabuyfix/ReportUi$Controller;->textSec:I

    invoke-direct {p0, v0, v2, v3, v1}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 713
    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    iget-object p1, p1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/16 v1, 0xa

    :goto_1
    move v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static/range {v3 .. v9}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 701
    :cond_4
    :goto_2
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller;->genreCardBox:Landroid/widget/LinearLayout;

    const/high16 v0, 0x41600000    # 14.0f

    iget v2, p0, Laurabuyfix/ReportUi$Controller;->textSec:I

    const-string v3, "\u6682\u65e0\u542c\u6b4c\u98ce\u683c\u6570\u636e\uff0c\u591a\u64ad\u653e\u51e0\u9996\u540e\u4f1a\u81ea\u52a8\u5206\u6790\u6d41\u6d3e"

    invoke-direct {p0, v3, v0, v2, v1}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private renderRecentCard(Laurabuyfix/ReportData$Stats;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 782
    iget-object v2, v0, Laurabuyfix/ReportUi$Controller;->recentCardBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 783
    iget-object v2, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0xa

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, 0x0

    if-nez v2, :cond_0

    .line 785
    iget-object v1, v0, Laurabuyfix/ReportUi$Controller;->recentCardBox:Landroid/widget/LinearLayout;

    const-string v2, "\u6682\u65e0\u6700\u8fd1\u5e38\u542c\u5355\u66f2\uff0c\u64ad\u653e\u6b4c\u66f2\u6ee1 2 \u5206\u949f\u540e\u4f1a\u51fa\u73b0\u5728\u8fd9\u91cc"

    iget v5, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    invoke-direct {v0, v2, v3, v5, v4}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    add-int/lit8 v5, v2, 0x1

    const/4 v6, 0x2

    .line 788
    div-int/2addr v5, v6

    move v7, v4

    :goto_0
    if-ge v7, v5, :cond_10

    if-lez v7, :cond_1

    .line 791
    new-instance v8, Landroid/view/View;

    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 792
    iget v9, v0, Laurabuyfix/ReportUi$Controller;->divider:I

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 793
    iget-object v9, v0, Laurabuyfix/ReportUi$Controller;->recentCardBox:Landroid/widget/LinearLayout;

    const/4 v10, -0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    iget-object v3, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v16, v3

    invoke-static/range {v10 .. v16}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v9, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 795
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 796
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 797
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v9, v4

    :goto_1
    if-ge v9, v6, :cond_d

    mul-int/lit8 v10, v7, 0x2

    add-int/2addr v10, v9

    .line 801
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v9, :cond_2

    .line 802
    iget-object v14, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v14, v15}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v11, v4, v4, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    :cond_2
    if-lt v10, v2, :cond_3

    .line 805
    new-instance v10, Landroid/view/View;

    iget-object v12, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v10, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 806
    invoke-virtual {v3, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v12, v4

    goto/16 :goto_6

    .line 810
    :cond_3
    iget-object v14, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Laurabuyfix/ReportData$SongAgg;

    .line 811
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v12, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v15, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 812
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 813
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v12, 0x1

    if-nez v10, :cond_4

    .line 815
    iget v8, v0, Laurabuyfix/ReportUi$Controller;->accent:I

    goto :goto_2

    :cond_4
    if-ne v10, v12, :cond_6

    iget-boolean v8, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v8, :cond_5

    const v8, -0x805810

    goto :goto_2

    :cond_5
    const v8, -0xb07c2a

    goto :goto_2

    :cond_6
    if-ne v10, v6, :cond_8

    iget-boolean v8, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v8, :cond_7

    const v8, -0x1a5f94

    goto :goto_2

    :cond_7
    const v8, -0x2b7bb9

    goto :goto_2

    :cond_8
    iget v8, v0, Laurabuyfix/ReportUi$Controller;->textSec:I

    :goto_2
    add-int/lit8 v10, v10, 0x1

    .line 816
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v10, v6, v8, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v8, 0x11

    .line 817
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 818
    iget-object v10, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v10, v4}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v18

    const/16 v19, -0x2

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x6

    const/16 v23, 0x0

    iget-object v4, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v24, v4

    invoke-static/range {v18 .. v24}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v15, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 820
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v6, "\u266a"

    .line 821
    iget v10, v0, Laurabuyfix/ReportUi$Controller;->accent:I

    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v6, v13, v10, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 822
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 823
    iget-boolean v8, v0, Laurabuyfix/ReportUi$Controller;->dark:Z

    if-eqz v8, :cond_9

    const v8, -0xe0d2bc

    goto :goto_3

    :cond_9
    const v8, -0x170d01

    :goto_3
    const/high16 v10, 0x41100000    # 9.0f

    iget-object v13, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v8, v10, v13}, Laurabuyfix/ReportUi;->access$400(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 824
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 827
    new-instance v6, Landroid/widget/ImageView;

    iget-object v8, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 828
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 829
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 830
    new-instance v8, Laurabuyfix/ReportUi$Controller$13;

    invoke-direct {v8, v0}, Laurabuyfix/ReportUi$Controller$13;-><init>(Laurabuyfix/ReportUi$Controller;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 835
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 837
    iget-object v8, v14, Laurabuyfix/ReportData$SongAgg;->artwork:Ljava/lang/String;

    const-string v10, ""

    if-nez v8, :cond_a

    move-object v8, v10

    goto :goto_4

    :cond_a
    iget-object v8, v14, Laurabuyfix/ReportData$SongAgg;->artwork:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 838
    :goto_4
    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const-string v13, "http"

    .line 839
    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-static {v8, v6}, Laurabuyfix/ReportUi;->access$900(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 840
    :cond_b
    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-static {v6, v8}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v19

    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v6, v8}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x8

    const/16 v24, 0x0

    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v25, v6

    invoke-static/range {v19 .. v25}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v15, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 842
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 843
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 844
    iget-object v6, v14, Laurabuyfix/ReportData$SongAgg;->title:Ljava/lang/String;

    if-nez v6, :cond_c

    goto :goto_5

    :cond_c
    iget-object v10, v14, Laurabuyfix/ReportData$SongAgg;->title:Ljava/lang/String;

    :goto_5
    const/high16 v6, 0x41500000    # 13.0f

    iget v8, v0, Laurabuyfix/ReportUi$Controller;->textPri:I

    invoke-direct {v0, v10, v6, v8, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 845
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 846
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 847
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 848
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\u542c\u8fc7 "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, v14, Laurabuyfix/ReportData$SongAgg;->plays:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " \u6b21"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41300000    # 11.0f

    iget v10, v0, Laurabuyfix/ReportUi$Controller;->accent:I

    invoke-direct {v0, v6, v8, v10, v12}, Laurabuyfix/ReportUi$Controller;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 849
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 850
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v19, -0x1

    const/16 v20, -0x2

    const/16 v21, 0x0

    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v24, 0x0

    .line 851
    iget-object v8, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v25, v8

    invoke-static/range {v19 .. v25}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    const/4 v12, 0x0

    invoke-direct {v6, v12, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    invoke-virtual {v3, v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_6
    add-int/lit8 v9, v9, 0x1

    move v4, v12

    const/4 v6, 0x2

    const/16 v8, 0x10

    goto/16 :goto_1

    :cond_d
    move v12, v4

    .line 857
    iget-object v4, v0, Laurabuyfix/ReportUi$Controller;->recentCardBox:Landroid/widget/LinearLayout;

    const/16 v17, -0x1

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v6, 0x8

    if-nez v7, :cond_e

    move/from16 v20, v12

    goto :goto_7

    :cond_e
    move/from16 v20, v6

    :goto_7
    const/16 v21, 0x0

    add-int/lit8 v8, v5, -0x1

    if-ne v7, v8, :cond_f

    move/from16 v22, v12

    goto :goto_8

    :cond_f
    move/from16 v22, v6

    :goto_8
    iget-object v6, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    move-object/from16 v23, v6

    invoke-static/range {v17 .. v23}, Laurabuyfix/ReportUi;->access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move v4, v12

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v6, 0x2

    goto/16 :goto_0

    :cond_10
    return-void
.end method

.method private spinRefreshIcon(Laurabuyfix/NativeGlassView;)V
    .locals 4

    .line 487
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 489
    :cond_0
    invoke-virtual {p1}, Laurabuyfix/NativeGlassView;->getIconAngle()F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    add-float/2addr v0, v1

    rem-float/2addr v0, v1

    .line 491
    invoke-virtual {p1, v0}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V

    .line 492
    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/AuraUiKit;->animationsEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 p0, 0x0

    .line 493
    invoke-virtual {p1, p0}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V

    return-void

    :cond_1
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v3, 0x1

    add-float/2addr v0, v1

    aput v0, v2, v3

    .line 496
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x1a4

    .line 497
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 498
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    sget-object v1, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 499
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/ReportUi$Controller$7;

    invoke-direct {v1, p0, p1}, Laurabuyfix/ReportUi$Controller$7;-><init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 504
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method disposeInline()V
    .locals 2

    const/4 v0, 0x1

    .line 509
    iput-boolean v0, p0, Laurabuyfix/ReportUi$Controller;->disposed:Z

    const/4 v0, 0x0

    .line 510
    invoke-static {v0}, Laurabuyfix/ReportData;->setListener(Laurabuyfix/ReportData$DataUpdated;)V

    .line 511
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 512
    :catchall_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->refreshSpinAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    const/4 v0, 0x0

    .line 513
    :goto_0
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 514
    :try_start_2
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->entranceViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method loadStatsAsync()V
    .locals 4

    .line 570
    iget v0, p0, Laurabuyfix/ReportUi$Controller;->loadToken:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Laurabuyfix/ReportUi$Controller;->loadToken:I

    .line 571
    iget v2, p0, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    .line 572
    invoke-virtual {p0, v1}, Laurabuyfix/ReportUi$Controller;->setLoading(Z)V

    .line 573
    invoke-static {}, Laurabuyfix/ReportUi;->access$800()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v3, Laurabuyfix/ReportUi$Controller$8;

    invoke-direct {v3, p0, v2, v0}, Laurabuyfix/ReportUi$Controller$8;-><init>(Laurabuyfix/ReportUi$Controller;II)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDataUpdated()V
    .locals 4

    .line 593
    iget-boolean v0, p0, Laurabuyfix/ReportUi$Controller;->disposed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 594
    :cond_0
    iget v0, p0, Laurabuyfix/ReportUi$Controller;->loadToken:I

    .line 595
    iget v1, p0, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    .line 596
    invoke-static {}, Laurabuyfix/ReportUi;->access$800()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    new-instance v3, Laurabuyfix/ReportUi$Controller$9;

    invoke-direct {v3, p0, v1, v0}, Laurabuyfix/ReportUi$Controller$9;-><init>(Laurabuyfix/ReportUi$Controller;II)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method renderStats(Laurabuyfix/ReportData$Stats;)V
    .locals 7

    .line 610
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller;->lastStats:Laurabuyfix/ReportData$Stats;

    const/4 v0, 0x0

    .line 611
    invoke-virtual {p0, v0}, Laurabuyfix/ReportUi$Controller;->setLoading(Z)V

    .line 612
    iget v0, p1, Laurabuyfix/ReportData$Stats;->rangeMode:I

    invoke-static {v0}, Laurabuyfix/ReportData;->rangeLabel(I)Ljava/lang/String;

    move-result-object v2

    .line 613
    iget v0, p1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    int-to-long v3, v0

    iget-wide v5, p1, Laurabuyfix/ReportData$Stats;->totalSeconds:J

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Laurabuyfix/ReportUi$Controller;->animateSummary(Ljava/lang/String;JJ)V

    .line 615
    invoke-direct {p0, p1}, Laurabuyfix/ReportUi$Controller;->renderGenreCard(Laurabuyfix/ReportData$Stats;)V

    .line 617
    iget v0, p1, Laurabuyfix/ReportData$Stats;->peakSlot:I

    if-ltz v0, :cond_0

    .line 618
    iget v0, p1, Laurabuyfix/ReportData$Stats;->peakSlot:I

    .line 619
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->rhythmPeakTv:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u4f60\u6700\u5e38\u5728 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Laurabuyfix/ReportData;->SLOT_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Laurabuyfix/ReportData;->SLOT_RANGES:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff09\u542c\u6b4c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 620
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->rhythmSubTv:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5404\u65f6\u95f4\u6bb5\u64ad\u653e\u6b21\u6570\u5206\u5e03 \u00b7 \u6536\u5f55 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Laurabuyfix/ReportData$Stats;->uniqueSongs:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u9996\u4e0d\u540c\u6b4c\u66f2"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 621
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller;->rhythmView:Laurabuyfix/ReportUi$RhythmChartView;

    iget-object v2, p1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    invoke-virtual {v1, v2, v0}, Laurabuyfix/ReportUi$RhythmChartView;->setData([JI)V

    goto :goto_0

    .line 623
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->rhythmPeakTv:Landroid/widget/TextView;

    const-string v1, "\u6682\u65e0\u542c\u6b4c\u65f6\u95f4\u5206\u5e03"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 624
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->rhythmSubTv:Landroid/widget/TextView;

    const-string v1, "\u5728 App \u5185\u64ad\u653e\u6b4c\u66f2\u540e\uff0c\u8fd9\u91cc\u4f1a\u7edf\u8ba1\u4f60\u6700\u5e38\u542c\u6b4c\u7684\u65f6\u95f4\u6bb5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->rhythmView:Laurabuyfix/ReportUi$RhythmChartView;

    iget-object v1, p1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Laurabuyfix/ReportUi$RhythmChartView;->setData([JI)V

    .line 628
    :goto_0
    invoke-direct {p0, p1}, Laurabuyfix/ReportUi$Controller;->renderArtistsCard(Laurabuyfix/ReportData$Stats;)V

    .line 629
    invoke-direct {p0, p1}, Laurabuyfix/ReportUi$Controller;->renderRecentCard(Laurabuyfix/ReportData$Stats;)V

    .line 631
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->wordSubTv:Landroid/widget/TextView;

    iget-boolean v1, p1, Laurabuyfix/ReportData$Stats;->lyricLoading:Z

    if-eqz v1, :cond_1

    const-string v1, "\u6765\u81ea\u5e38\u542c\u6b4c\u66f2\u7684\u6b4c\u8bcd \u00b7 \u90e8\u5206\u6b4c\u8bcd\u6b63\u5728\u52a0\u8f7d\u4e2d\u2026"

    goto :goto_1

    :cond_1
    const-string v1, "\u6765\u81ea\u5e38\u542c\u6b4c\u66f2\u7684\u6b4c\u8bcd\uff0c\u542c\u5f97\u8d8a\u591a\u7684\u8bcd\u8d8a\u5927"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->wordView:Laurabuyfix/ReportUi$WordCloudView;

    iget-object p1, p1, Laurabuyfix/ReportData$Stats;->words:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Laurabuyfix/ReportUi$WordCloudView;->setWords(Ljava/util/List;)V

    .line 633
    invoke-direct {p0}, Laurabuyfix/ReportUi$Controller;->maybePlayEntrance()V

    return-void
.end method

.method setLoading(Z)V
    .locals 5

    .line 475
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const-string v1, "\u6b63\u5728\u7edf\u8ba1\u4f60\u7684\u542c\u6b4c\u8db3\u8ff9\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 476
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->loadingBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->content:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    .line 477
    :goto_0
    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 478
    iget-object v2, p0, Laurabuyfix/ReportUi$Controller;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 479
    iget-object v3, p0, Laurabuyfix/ReportUi$Controller;->loadingBox:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    if-ne v2, v3, :cond_3

    if-eqz p1, :cond_2

    move v4, v0

    :cond_2
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_3
    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    move v4, v0

    .line 480
    :goto_1
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_5
    :goto_3
    return-void
.end method

.method switchRange(I)V
    .locals 0

    .line 552
    iput p1, p0, Laurabuyfix/ReportUi$Controller;->rangeMode:I

    .line 553
    invoke-direct {p0}, Laurabuyfix/ReportUi$Controller;->refreshTabStyles()V

    .line 554
    invoke-virtual {p0}, Laurabuyfix/ReportUi$Controller;->loadStatsAsync()V

    return-void
.end method
