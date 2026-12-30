.class public final Laurabuyfix/ReportPatch;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportPatch$SkinState;,
        Laurabuyfix/ReportPatch$ShareIconView;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x648120

.field private static final BRICK:I = -0x4aa4a9

.field private static final GREEN:I = -0xc47a0b

.field private static final INSTANCE:Laurabuyfix/ReportPatch;

.field private static final MAIN:Landroid/os/Handler;

.field private static final NEW_FOOTER:Ljava/lang/String; = "\u57fa\u4e8e\u672c\u97f3\u4e50\u7684\u542c\u6b4c\u6d41\u6d3e\u7edf\u8ba1"

.field private static final OLD_FOOTER_PREFIX:Ljava/lang/String; = "\u57fa\u4e8e\u4f60\u5e38\u542c\u6b4c\u66f2"

.field private static final PREDRAW_THROTTLE_MS:J = 0xc8L

.field private static final TAB_BLUR_DP:F = 20.0f

.field private static final TAG_DAILY_TV:I = 0x5a5a32e2

.field private static final TAG_DISCOVER_CARD:I = 0x5a5a32e3

.field private static final TAG_EXPORT_BAR:I = 0x5a5a31c3

.field private static final TAG_GUARD:I = 0x5a5a31c2

.field private static final TAG_OVERLAY_BAR:I = 0x5a5a32e5

.field private static final TAG_OVERLAY_PIE:I = 0x5a5a32e4

.field private static final TAG_SKIN_ACCENT:I = 0x5a5a31d1

.field private static final TAG_STAT_EXTRA:I = 0x5a5a32e1

.field private static final TASK:Ljava/lang/Runnable;

.field private static sActiveField:Ljava/lang/reflect/Field;

.field private static sBackdropSourceField:Ljava/lang/reflect/Field;

.field private static sBlurDpField:Ljava/lang/reflect/Field;

.field private static final sCtrls:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static sCurrentAccent:I

.field private static sLastPreDrawApplyMs:J

.field private static sPiePalDark:Ljava/lang/reflect/Field;

.field private static sPiePalLight:Ljava/lang/reflect/Field;

.field private static final sSkinStates:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Laurabuyfix/ReportPatch$SkinState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ReportPatch;->MAIN:Landroid/os/Handler;

    .line 50
    new-instance v0, Laurabuyfix/ReportPatch;

    invoke-direct {v0}, Laurabuyfix/ReportPatch;-><init>()V

    sput-object v0, Laurabuyfix/ReportPatch;->INSTANCE:Laurabuyfix/ReportPatch;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/ReportPatch;->sCtrls:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    .line 56
    sput-wide v0, Laurabuyfix/ReportPatch;->sLastPreDrawApplyMs:J

    .line 58
    new-instance v0, Laurabuyfix/ReportPatch$1;

    invoke-direct {v0}, Laurabuyfix/ReportPatch$1;-><init>()V

    sput-object v0, Laurabuyfix/ReportPatch;->TASK:Ljava/lang/Runnable;

    const v0, -0x648120

    .line 201
    sput v0, Laurabuyfix/ReportPatch;->sCurrentAccent:I

    .line 204
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accentColor()I
    .registers 1

    .line 212
    sget v0, Laurabuyfix/ReportPatch;->sCurrentAccent:I

    return v0
.end method

.method static synthetic access$000()V
    .registers 0

    .line 41
    invoke-static {}, Laurabuyfix/ReportPatch;->applySafe()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;)V
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->applyForControllerSafe(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1000(Ljava/lang/Object;IIZLandroid/view/View;Landroid/view/View;I)V
    .registers 7

    .line 41
    invoke-static/range {p0 .. p6}, Laurabuyfix/ReportPatch;->applyChartOverlays(Ljava/lang/Object;IIZLandroid/view/View;Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/Object;)Laurabuyfix/ReportPatch$SkinState;
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->ssOf(Ljava/lang/Object;)Laurabuyfix/ReportPatch$SkinState;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V
    .registers 5

    .line 41
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/ReportPatch;->playStagger(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/Throwable;)V
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1400(Ljava/lang/Object;Landroid/view/View;)V
    .registers 2

    .line 41
    invoke-static {p0, p1}, Laurabuyfix/ReportPatch;->openFullPoster(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200()Ljava/util/WeakHashMap;
    .registers 1

    .line 41
    sget-object v0, Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$300(Landroid/view/View;)Z
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->isOverlayManagedChart(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/Object;)Z
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->isDisposed(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 41
    invoke-static {p0, p1}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/Object;)I
    .registers 1

    .line 41
    invoke-static {p0}, Laurabuyfix/ReportPatch;->origAccentOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 7

    .line 41
    invoke-static/range {p0 .. p6}, Laurabuyfix/ReportPatch;->collectSkinViews(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$900(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 2

    .line 41
    invoke-static {p0, p1}, Laurabuyfix/ReportPatch;->findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static activeFromUi()Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 130
    :try_start_1
    const-string v1, "aurabuyfix.ReportUi"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 131
    sget-object v2, Laurabuyfix/ReportPatch;->sActiveField:Ljava/lang/reflect/Field;

    if-nez v2, :cond_17

    .line 132
    const-string v2, "active"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/ReportPatch;->sActiveField:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    .line 133
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 135
    :cond_17
    sget-object v1, Laurabuyfix/ReportPatch;->sActiveField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-object v0
.end method

.method private static applyChartOverlays(Ljava/lang/Object;IIZLandroid/view/View;Landroid/view/View;I)V
    .registers 27

    move-object/from16 v0, p4

    move-object/from16 v13, p5

    const/4 v1, 0x6

    .line 1069
    :try_start_5
    new-array v2, v1, [F

    fill-array-data v2, :array_d6

    .line 1070
    new-array v14, v1, [I

    const/4 v3, 0x0

    :goto_d
    const/4 v4, -0x1

    if-ge v3, v1, :cond_22

    if-eqz p3, :cond_15

    const v4, -0xddddd5

    .line 1071
    :cond_15
    aget v5, v2, v3

    move/from16 v15, p2

    invoke-static {v15, v4, v5}, Laurabuyfix/ReportPatch;->blendColor(IIF)I

    move-result v4

    aput v4, v14, v3
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_d1

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_22
    move/from16 v15, p2

    const/16 v16, 0x0

    if-eqz v13, :cond_2d

    .line 1073
    :try_start_28
    invoke-virtual/range {p5 .. p5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_36

    :cond_2d
    if-eqz v0, :cond_34

    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_36

    :cond_34
    move-object/from16 v1, v16

    :goto_36
    invoke-static {v1}, Laurabuyfix/DesignTokens;->cardBgForContext(Landroid/content/Context;)I

    move-result v1
    :try_end_3a
    .catchall {:try_start_28 .. :try_end_3a} :catchall_3d

    move/from16 v17, v1

    goto :goto_44

    :catchall_3d
    if-eqz p3, :cond_42

    const v4, -0xe1e1da

    :cond_42
    move/from16 v17, v4

    .line 1076
    :goto_44
    :try_start_44
    instance-of v1, v13, Landroid/view/ViewGroup;

    const v11, 0x5a5a32e4

    if-eqz v13, :cond_77

    .line 1079
    invoke-virtual/range {p5 .. p5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_77

    .line 1080
    invoke-virtual/range {p5 .. p5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    const-wide/16 v9, 0x50

    const-wide/16 v18, 0x3b6

    const/4 v4, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p5

    move-object v5, v14

    move/from16 v6, p2

    move/from16 v7, v17

    move/from16 v8, p3

    move v15, v11

    move-wide/from16 v11, v18

    .line 1082
    invoke-static/range {v1 .. v12}, Laurabuyfix/NumberFlip;->installOverlay(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/View;Z[IIIZJJ)Laurabuyfix/NumberFlip$ChartOverlay;

    move-result-object v1

    if-eqz v1, :cond_78

    .line 1083
    invoke-virtual {v13, v15, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_78

    :cond_77
    move v15, v11

    :cond_78
    :goto_78
    const v11, 0x5a5a32e5

    if-eqz v0, :cond_a9

    .line 1085
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_a9

    .line 1086
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    const-wide/16 v9, 0xdc

    const-wide/16 v18, 0x41a

    const/4 v4, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    move-object v5, v14

    move/from16 v6, p2

    move/from16 v7, v17

    move/from16 v8, p3

    move v14, v11

    move-wide/from16 v11, v18

    .line 1087
    invoke-static/range {v1 .. v12}, Laurabuyfix/NumberFlip;->installOverlay(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/View;Z[IIIZJJ)Laurabuyfix/NumberFlip$ChartOverlay;

    move-result-object v1

    if-eqz v1, :cond_aa

    .line 1088
    invoke-virtual {v0, v14, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_aa

    :cond_a9
    move v14, v11

    :cond_aa
    :goto_aa
    if-eqz v13, :cond_b2

    .line 1090
    invoke-virtual {v13, v15}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_ba

    :cond_b2
    if-eqz v0, :cond_d5

    invoke-virtual {v0, v14}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_d5

    :cond_ba
    if-eqz v13, :cond_c1

    .line 1091
    invoke-static/range {p5 .. p5}, Laurabuyfix/ReportPatch;->findTopGroup(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    goto :goto_c3

    :cond_c1
    move-object/from16 v0, v16

    :goto_c3
    if-eqz v13, :cond_c9

    invoke-static/range {p5 .. p5}, Laurabuyfix/ReportPatch;->findTopGroup(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v16

    :cond_c9
    move-object/from16 v2, p0

    move-object/from16 v1, v16

    invoke-static {v2, v0, v1}, Laurabuyfix/ReportChartTap;->attach(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    :try_end_d0
    .catchall {:try_start_44 .. :try_end_d0} :catchall_d1

    goto :goto_d5

    :catchall_d1
    move-exception v0

    .line 1094
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_d5
    :goto_d5
    return-void

    :array_d6
    .array-data 4
        0x0
        0x3e23d70a    # 0.16f
        0x3ea3d70a    # 0.32f
        0x3ef5c28f    # 0.48f
        0x3f23d70a    # 0.64f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method private static applyExtraStatsUI(Ljava/lang/Object;Landroid/view/ViewGroup;II)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1111
    const-string v2, "summaryTv"

    :try_start_6
    invoke-static/range {p0 .. p0}, Laurabuyfix/ListenStatEngine;->extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;

    move-result-object v3

    if-nez v3, :cond_d

    return-void

    .line 1113
    :cond_d
    const-string v4, "dark"

    invoke-static {v0, v4}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1114
    instance-of v5, v4, Ljava/lang/Boolean;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_23

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_23

    move v4, v7

    goto :goto_24

    :cond_23
    move v4, v6

    :goto_24
    const v5, 0x5a5a32e2

    .line 1117
    invoke-static {v1, v5}, Laurabuyfix/ReportPatch;->findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3e

    .line 1118
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v8, v8, Landroid/view/ViewGroup;

    if-eqz v8, :cond_3e

    .line 1119
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v8, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3e
    const v5, 0x5a5a32e3

    .line 1122
    invoke-static {v1, v5}, Laurabuyfix/ReportPatch;->findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v8

    .line 1124
    instance-of v9, v8, Landroid/view/ViewGroup;

    const v10, 0x5a5a32e7

    const v11, 0x5a5a32e6

    const/4 v12, -0x2

    if-eqz v9, :cond_53

    .line 1125
    check-cast v8, Landroid/view/ViewGroup;

    goto :goto_ac

    .line 1127
    :cond_53
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1128
    move-object v9, v8

    check-cast v9, Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1129
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v13, 0x5a5a32e1

    invoke-virtual {v8, v13, v9}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 1130
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v5, v9}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 1131
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v5, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1132
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v13, v9}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 1133
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v11, v9}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 1134
    new-instance v9, Landroid/widget/TextView;

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v9, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1135
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v9, v13, v14}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 1136
    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v9, v10, v13}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 1137
    invoke-virtual {v8, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1138
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1140
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v13, v14}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1141
    invoke-virtual {v8, v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_ac
    .catchall {:try_start_6 .. :try_end_ac} :catchall_2b0

    :goto_ac
    const/4 v9, -0x1

    if-eqz v4, :cond_b3

    const v13, -0xe3e3e2

    goto :goto_b4

    :cond_b3
    move v13, v9

    .line 1147
    :goto_b4
    :try_start_b4
    const-string v14, "cardBg"

    invoke-static {v0, v14}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 1148
    instance-of v15, v14, Ljava/lang/Integer;

    if-eqz v15, :cond_c4

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v13
    :try_end_c4
    .catchall {:try_start_b4 .. :try_end_c4} :catchall_c4

    .line 1150
    :catchall_c4
    :cond_c4
    :try_start_c4
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1151
    invoke-virtual {v14, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1152
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v13

    const/high16 v15, 0x41800000    # 16.0f

    invoke-static {v13, v15}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v14, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1153
    invoke-virtual {v8, v14}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1154
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v15}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v14, v5}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 1155
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v15}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-static {v15, v5}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1154
    invoke-virtual {v8, v13, v14, v10, v5}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 1159
    invoke-static {v0, v2}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    const/4 v10, 0x0

    if-eqz v5, :cond_112

    invoke-static {v0, v2}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_113

    :cond_112
    move-object v2, v10

    :goto_113
    if-eqz v2, :cond_13c

    :goto_115
    if-eqz v2, :cond_12e

    .line 1162
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-eq v5, v1, :cond_12e

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_12c

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_115

    :cond_12c
    move-object v2, v10

    goto :goto_115

    :cond_12e
    if-eqz v2, :cond_13c

    .line 1163
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-ne v5, v1, :cond_13c

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2
    :try_end_13a
    .catchall {:try_start_c4 .. :try_end_13a} :catchall_2b0

    add-int/2addr v2, v7

    goto :goto_13d

    :cond_13c
    move v2, v9

    .line 1165
    :goto_13d
    const-string v5, "artistsCardBox"

    if-gez v2, :cond_158

    .line 1166
    :try_start_141
    invoke-static {v0, v5}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 1167
    instance-of v10, v7, Landroid/view/View;

    if-eqz v10, :cond_158

    move-object v10, v7

    check-cast v10, Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    if-ne v10, v1, :cond_158

    check-cast v7, Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    :cond_158
    if-gez v2, :cond_15e

    .line 1169
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 1170
    :cond_15e
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1172
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1174
    invoke-static {v0, v5}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1175
    instance-of v5, v0, Landroid/view/View;

    if-eqz v5, :cond_19b

    move-object v5, v0

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-ne v5, v1, :cond_19b

    move-object v5, v0

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_19b

    .line 1176
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1177
    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1178
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v0, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1180
    :cond_19b
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v0, v5}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1181
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1183
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, v1, :cond_1bd

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v9

    .line 1184
    :cond_1bd
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1c7

    .line 1185
    invoke-virtual {v1, v8, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1f6

    :cond_1c7
    if-ltz v9, :cond_1e0

    if-eq v9, v2, :cond_1e0

    .line 1186
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1e0

    .line 1187
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1188
    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1189
    invoke-virtual {v1, v8, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1f6

    .line 1190
    :cond_1e0
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_1f6

    .line 1191
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1192
    iget v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1193
    iget v1, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1196
    :cond_1f6
    :goto_1f6
    invoke-static {v8}, Laurabuyfix/ReportPatch;->cardV_safe(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, v11}, Laurabuyfix/ReportPatch;->findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v0

    .line 1197
    invoke-static {v8}, Laurabuyfix/ReportPatch;->cardV_safe(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x5a5a32e7

    invoke-static {v1, v2}, Laurabuyfix/ReportPatch;->findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v1

    .line 1198
    instance-of v2, v0, Landroid/widget/TextView;

    if-eqz v2, :cond_257

    .line 1199
    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u672c\u671f\u65b0\u53d1\u73b0  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u9996\u65b0\u6b4c \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Laurabuyfix/ListenStatEngine$StatExtra;->newArtists:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u4f4d\u65b0\u6b4c\u624b"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1200
    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    const/high16 v5, 0x41680000    # 14.5f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1201
    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1202
    check-cast v0, Landroid/widget/TextView;

    if-eqz v4, :cond_251

    const v5, -0xd0d0b

    goto :goto_254

    :cond_251
    const v5, -0xe3e3e2

    :goto_254
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1204
    :cond_257
    instance-of v0, v1, Landroid/widget/TextView;

    if-eqz v0, :cond_2b4

    .line 1205
    move-object v0, v1

    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u65e5\u5747 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v3, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    invoke-static {v5, v6}, Laurabuyfix/ReportPatch;->durZhShort(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  \u6b4c\u624b "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u4f4d  \u00b7  \u4e13\u8f91 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Laurabuyfix/ListenStatEngine$StatExtra;->albumCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u5f20"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1206
    move-object v0, v1

    check-cast v0, Landroid/widget/TextView;

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1207
    move-object v0, v1

    check-cast v0, Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1208
    check-cast v1, Landroid/widget/TextView;

    if-eqz v4, :cond_2a9

    const v0, -0x65655e

    goto :goto_2ac

    :cond_2a9
    const v0, -0x999994

    :goto_2ac
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_2af
    .catchall {:try_start_141 .. :try_end_2af} :catchall_2b0

    goto :goto_2b4

    :catchall_2b0
    move-exception v0

    .line 1211
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_2b4
    :goto_2b4
    return-void
.end method

.method private static applyFooterAndStats(Ljava/lang/Object;)V
    .registers 5

    .line 584
    :try_start_0
    const-string v0, "lastStats"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    goto :goto_8

    :catchall_7
    const/4 v0, 0x0

    .line 589
    :goto_8
    :try_start_8
    invoke-static {v0}, Laurabuyfix/ReportPatch;->cleanStatsInternal(Ljava/lang/Object;)Z

    move-result v1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_d

    goto :goto_12

    :catchall_d
    move-exception v1

    .line 591
    invoke-static {v1}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    const/4 v1, 0x0

    .line 594
    :goto_12
    const-string v2, "genreCardBox"

    invoke-static {p0, v2}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 595
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_56

    .line 596
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Laurabuyfix/ReportPatch;->fixFooterTree(Landroid/view/ViewGroup;)V

    if-eqz v1, :cond_56

    .line 599
    const-string v1, "aurabuyfix.ReportUi$GenrePieView"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_56

    if-eqz v0, :cond_56

    .line 602
    :try_start_2d
    const-string v1, "genres"

    invoke-static {v0, v1}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 603
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setGenres"

    const-class v3, Ljava/util/List;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 604
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 605
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_51
    .catchall {:try_start_2d .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception p0

    .line 608
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_56
    :goto_56
    return-void
.end method

.method private static applyForControllerSafe(Ljava/lang/Object;)V
    .registers 6

    .line 166
    const-string v0, "root"

    if-eqz p0, :cond_98

    invoke-static {p0}, Laurabuyfix/ReportPatch;->isDisposed(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_98

    .line 168
    :cond_c
    :try_start_c
    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->attachOnFieldView(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    const-string v1, "genreCardBox"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->attachOnFieldView(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    const-string v1, "liquidTabs"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->attachOnFieldView(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    invoke-static {p0}, Laurabuyfix/ReportPatch;->applyFooterAndStats(Ljava/lang/Object;)V

    .line 172
    invoke-static {p0}, Laurabuyfix/ReportPatch;->applyTabBlur(Ljava/lang/Object;)V

    .line 173
    invoke-static {p0}, Laurabuyfix/ReportPatch;->ensureExportButton(Ljava/lang/Object;)V

    .line 174
    const-string v1, "content"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 175
    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_37

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    .line 176
    :goto_38
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_90

    .line 177
    const-string v2, "rangeMode"

    invoke-static {p0, v2}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 178
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_4d

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_51

    :cond_4d
    invoke-static {p0}, Laurabuyfix/ReportPatch;->currentMode(Ljava/lang/Object;)I

    move-result v2

    .line 179
    :goto_51
    const-string v3, "dark"

    invoke-static {p0, v3}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 180
    instance-of v4, v3, Ljava/lang/Boolean;

    if-eqz v4, :cond_65

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_65

    const/4 v3, 0x1

    goto :goto_66

    :cond_65
    const/4 v3, 0x0

    :goto_66
    invoke-static {v2, v3}, Laurabuyfix/ReportPatch;->mainForMode(IZ)I

    move-result v3

    .line 181
    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    invoke-static {p0, v4, v2, v3}, Laurabuyfix/ReportPatch;->applyExtraStatsUI(Ljava/lang/Object;Landroid/view/ViewGroup;II)V

    .line 182
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_77

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_7a

    :cond_77
    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    :goto_7a
    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {p0, v0, v2}, Laurabuyfix/ReportChartTap;->attach(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    .line 183
    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Laurabuyfix/ReportRowNav;->attach(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    .line 184
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {p0, v1, v3}, Laurabuyfix/ShareCardBuilder;->attachButtons(Ljava/lang/Object;Landroid/view/ViewGroup;I)V
    :try_end_8b
    .catchall {:try_start_c .. :try_end_8b} :catchall_8c

    goto :goto_90

    :catchall_8c
    move-exception v0

    .line 187
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    .line 190
    :cond_90
    :goto_90
    :try_start_90
    invoke-static {p0}, Laurabuyfix/ReportPatch;->applySkinAndMotion(Ljava/lang/Object;)V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_98

    :catchall_94
    move-exception p0

    .line 192
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_98
    :goto_98
    return-void
.end method

.method private static applySafe()V
    .registers 3

    .line 159
    invoke-static {}, Laurabuyfix/ReportPatch;->collectControllers()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    .line 160
    :goto_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_15

    .line 161
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/ReportPatch;->applyForControllerSafe(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_15
    return-void
.end method

.method private static applySkinAndMotion(Ljava/lang/Object;)V
    .registers 16

    .line 430
    :try_start_0
    invoke-static {p0}, Laurabuyfix/ReportPatch;->currentMode(Ljava/lang/Object;)I

    move-result v6

    .line 431
    const-string v0, "dark"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 432
    instance-of v1, v0, Ljava/lang/Boolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1a

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1a

    move v0, v2

    goto :goto_1b

    :cond_1a
    move v0, v3

    .line 433
    :goto_1b
    invoke-static {v6, v0}, Laurabuyfix/ReportPatch;->mainForMode(IZ)I

    move-result v5

    .line 434
    sput v5, Laurabuyfix/ReportPatch;->sCurrentAccent:I

    .line 435
    invoke-static {v6, v5, p0}, Laurabuyfix/ReportPatch;->updatePiePalette(IILjava/lang/Object;)V

    .line 438
    sget-object v0, Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;

    monitor-enter v0
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_14f

    .line 439
    :try_start_27
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/ReportPatch$SkinState;

    if-nez v1, :cond_38

    .line 441
    new-instance v1, Laurabuyfix/ReportPatch$SkinState;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Laurabuyfix/ReportPatch$SkinState;-><init>(Laurabuyfix/ReportPatch$1;)V

    .line 442
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    :cond_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_27 .. :try_end_39} :catchall_14c

    .line 446
    :try_start_39
    const-string v0, "root"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 447
    instance-of v4, v0, Landroid/view/View;

    if-nez v4, :cond_44

    return-void

    .line 448
    :cond_44
    move-object v14, v0

    check-cast v14, Landroid/view/View;

    .line 451
    const-string v0, "tabModes"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 452
    const-string v4, "tabTvs"

    invoke-static {p0, v4}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 453
    instance-of v7, v0, [I

    if-eqz v7, :cond_7d

    instance-of v7, v4, [Landroid/widget/TextView;

    if-eqz v7, :cond_7d

    .line 454
    check-cast v0, [I

    .line 455
    move-object v7, v4

    check-cast v7, [Landroid/widget/TextView;

    move v8, v3

    .line 456
    :goto_61
    array-length v9, v0

    if-ge v8, v9, :cond_7d

    array-length v9, v7

    if-ge v8, v9, :cond_7d

    .line 457
    aget v9, v0, v8

    if-ne v9, v6, :cond_7a

    aget-object v9, v7, v8

    if-eqz v9, :cond_7a

    invoke-virtual {v9}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v9

    if-eq v9, v5, :cond_7a

    .line 458
    aget-object v9, v7, v8

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_7a
    add-int/lit8 v8, v8, 0x1

    goto :goto_61

    .line 463
    :cond_7d
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 464
    instance-of v0, v4, [Landroid/widget/TextView;

    if-eqz v0, :cond_96

    .line 465
    check-cast v4, [Landroid/widget/TextView;

    array-length v0, v4

    move v7, v3

    :goto_8a
    if-ge v7, v0, :cond_96

    aget-object v8, v4, v7

    if-eqz v8, :cond_93

    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_93
    add-int/lit8 v7, v7, 0x1

    goto :goto_8a

    .line 467
    :cond_96
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 468
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 469
    invoke-static {p0}, Laurabuyfix/ReportPatch;->origAccentOf(Ljava/lang/Object;)I

    move-result v9

    const-string v0, "summaryTv"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    move-object v7, v14

    move v8, v5

    invoke-static/range {v7 .. v13}, Laurabuyfix/ReportPatch;->collectSkinViews(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 471
    const-string v0, "rhythmView"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 472
    instance-of v4, v0, Landroid/view/View;

    if-eqz v4, :cond_d6

    .line 473
    check-cast v0, Landroid/view/View;

    const v4, 0x5a5a31d1

    .line 474
    invoke-virtual {v0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_cc

    .line 475
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-eq v7, v5, :cond_d6

    .line 476
    :cond_cc
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 477
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 481
    :cond_d6
    const-string v0, "lastStats"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_df

    return-void

    .line 484
    :cond_df
    const-string v4, "loadingBox"

    invoke-static {p0, v4}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 485
    instance-of v7, v4, Landroid/view/View;

    if-eqz v7, :cond_f2

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_f2

    return-void

    .line 487
    :cond_f2
    const-string v4, "content"

    invoke-static {p0, v4}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 488
    instance-of v7, v4, Landroid/view/ViewGroup;

    if-eqz v7, :cond_102

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 489
    :cond_102
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 491
    sget-object v0, Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;

    monitor-enter v0
    :try_end_125
    .catchall {:try_start_39 .. :try_end_125} :catchall_14f

    .line 492
    :try_start_125
    iget-object v4, v1, Laurabuyfix/ReportPatch$SkinState;->lastSig:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12f

    monitor-exit v0

    return-void

    .line 493
    :cond_12f
    iput-object v3, v1, Laurabuyfix/ReportPatch$SkinState;->lastSig:Ljava/lang/String;

    .line 494
    iget v4, v1, Laurabuyfix/ReportPatch$SkinState;->gen:I

    add-int/2addr v4, v2

    iput v4, v1, Laurabuyfix/ReportPatch$SkinState;->gen:I

    .line 495
    iget v4, v1, Laurabuyfix/ReportPatch$SkinState;->gen:I

    .line 496
    monitor-exit v0
    :try_end_139
    .catchall {:try_start_125 .. :try_end_139} :catchall_149

    .line 497
    :try_start_139
    new-instance v7, Laurabuyfix/ReportPatch$6;

    move-object v0, v7

    move-object v1, p0

    move-object v2, v3

    move v3, v4

    move-object v4, v14

    invoke-direct/range {v0 .. v6}, Laurabuyfix/ReportPatch$6;-><init>(Ljava/lang/Object;Ljava/lang/String;ILandroid/view/View;II)V

    const-wide/16 v0, 0x5a

    invoke-virtual {v14, v7, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_148
    .catchall {:try_start_139 .. :try_end_148} :catchall_14f

    goto :goto_153

    :catchall_149
    move-exception p0

    .line 496
    :try_start_14a
    monitor-exit v0
    :try_end_14b
    .catchall {:try_start_14a .. :try_end_14b} :catchall_149

    :try_start_14b
    throw p0
    :try_end_14c
    .catchall {:try_start_14b .. :try_end_14c} :catchall_14f

    :catchall_14c
    move-exception p0

    .line 444
    :try_start_14d
    monitor-exit v0
    :try_end_14e
    .catchall {:try_start_14d .. :try_end_14e} :catchall_14c

    :try_start_14e
    throw p0
    :try_end_14f
    .catchall {:try_start_14e .. :try_end_14f} :catchall_14f

    :catchall_14f
    move-exception p0

    .line 538
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_153
    return-void
.end method

.method private static applyTabBlur(Ljava/lang/Object;)V
    .registers 9

    .line 798
    :try_start_0
    const-string v0, "liquidTabs"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 799
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_b

    return-void

    .line 801
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getBackgroundGlass"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 802
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getIndicatorGlass"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 803
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 804
    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 806
    const-string v2, "aurabuyfix.NativeGlassView"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 807
    const-string v4, "setBlurDp"

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 808
    const-string v5, "setBackdropSource"

    const-class v6, Landroid/view/View;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 809
    sget-object v6, Laurabuyfix/ReportPatch;->sBlurDpField:Ljava/lang/reflect/Field;

    const/4 v7, 0x1

    if-nez v6, :cond_56

    .line 810
    const-string v6, "blurDp"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    sput-object v6, Laurabuyfix/ReportPatch;->sBlurDpField:Ljava/lang/reflect/Field;

    .line 811
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 813
    :cond_56
    sget-object v6, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    if-nez v6, :cond_65

    .line 814
    const-string v6, "backdropSource"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    .line 815
    invoke-virtual {v2, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 819
    :cond_65
    const-string v2, "backdropView"

    invoke-static {p0, v2}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 820
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_72

    move-object v3, p0

    check-cast v3, Landroid/view/View;

    .line 822
    :cond_72
    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    :goto_77
    const/4 v1, 0x2

    if-ge v0, v1, :cond_c0

    .line 824
    aget-object v1, p0, v0

    instance-of v2, v1, Landroid/view/View;

    if-nez v2, :cond_81

    goto :goto_b9

    .line 825
    :cond_81
    check-cast v1, Landroid/view/View;

    .line 826
    sget-object v2, Laurabuyfix/ReportPatch;->sBlurDpField:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const/high16 v6, 0x41a00000    # 20.0f

    sub-float/2addr v2, v6

    .line 827
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v7, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v2, v7

    if-lez v2, :cond_a2

    .line 828
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a2
    if-eqz v3, :cond_b9

    .line 831
    sget-object v2, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v3, :cond_b9

    .line 832
    invoke-static {v1, v3}, Laurabuyfix/ReportPatch;->isAncestor(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_b9

    .line 833
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b9
    .catchall {:try_start_0 .. :try_end_b9} :catchall_bc

    :cond_b9
    :goto_b9
    add-int/lit8 v0, v0, 0x1

    goto :goto_77

    :catchall_bc
    move-exception p0

    .line 838
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_c0
    return-void
.end method

.method private static attachListener(Landroid/view/View;)V
    .registers 4

    const v0, 0x5a5a31c2

    .line 558
    :try_start_3
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_a

    return-void

    .line 559
    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 560
    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 561
    sget-object v2, Laurabuyfix/ReportPatch;->INSTANCE:Laurabuyfix/ReportPatch;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 562
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_20

    :catchall_20
    :cond_20
    return-void
.end method

.method private static attachOnFieldView(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    .line 550
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 551
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_d

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Laurabuyfix/ReportPatch;->attachListener(Landroid/view/View;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    return-void
.end method

.method public static barSoftColor()I
    .registers 2

    .line 216
    sget v0, Laurabuyfix/ReportPatch;->sCurrentAccent:I

    const v1, 0xffffff

    and-int/2addr v0, v1

    const/high16 v1, 0x55000000

    or-int/2addr v0, v1

    return v0
.end method

.method private static blendColor(IIF)I
    .registers 8

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    ushr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    .line 239
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    ushr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    .line 240
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    ushr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v1

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    .line 241
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, v1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    .line 242
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 p2, v2, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v3, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static cardV_safe(Landroid/view/View;)Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public static cleanStats(Ljava/lang/Object;)V
    .registers 1

    .line 668
    :try_start_0
    invoke-static {p0}, Laurabuyfix/ReportPatch;->cleanStatsInternal(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception p0

    .line 670
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    .line 673
    :goto_8
    :try_start_8
    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method private static cleanStatsInternal(Ljava/lang/Object;)Z
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 679
    :cond_6
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "genres"

    invoke-static {v2, v3}, Laurabuyfix/ReportPatch;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 680
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 681
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 682
    instance-of v4, v2, Ljava/util/ArrayList;

    if-nez v4, :cond_1d

    return v1

    .line 683
    :cond_1d
    check-cast v2, Ljava/util/ArrayList;

    .line 684
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_26

    return v1

    .line 686
    :cond_26
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 687
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, v1

    move v7, v6

    .line 689
    :goto_32
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_64

    .line 690
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    .line 691
    instance-of v10, v8, [Ljava/lang/String;

    if-eqz v10, :cond_61

    .line 692
    check-cast v8, [Ljava/lang/String;

    .line 693
    array-length v10, v8

    if-lez v10, :cond_4e

    aget-object v10, v8, v1

    if-eqz v10, :cond_4e

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    goto :goto_4f

    :cond_4e
    const/4 v9, 0x0

    .line 694
    :goto_4f
    invoke-static {v9}, Laurabuyfix/ReportPatch;->isOtherGenre(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_57

    move v7, v3

    goto :goto_61

    .line 698
    :cond_57
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 699
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_61
    :goto_61
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    :cond_64
    if-nez v7, :cond_67

    return v1

    .line 704
    :cond_67
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "genrePct"

    invoke-static {v6, v7}, Laurabuyfix/ReportPatch;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 705
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 706
    invoke-virtual {v6, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 707
    instance-of v7, v6, Ljava/util/ArrayList;

    if-eqz v7, :cond_80

    move-object v8, v6

    check-cast v8, Ljava/util/ArrayList;

    goto :goto_81

    :cond_80
    const/4 v8, 0x0

    .line 708
    :goto_81
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/16 v11, 0x64

    if-eqz v8, :cond_bf

    .line 710
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_bf

    .line 711
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_ab

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_ac

    :cond_ab
    move v12, v1

    :goto_ac
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    .line 712
    instance-of v13, v12, Ljava/lang/Number;

    if-eqz v13, :cond_bf

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_c0

    :cond_bf
    move v12, v11

    :goto_c0
    move v13, v1

    .line 714
    :goto_c1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/high16 v15, 0x42c80000    # 100.0f

    if-ge v13, v14, :cond_10b

    .line 715
    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-eqz v8, :cond_ee

    .line 717
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v14, v9, :cond_ee

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Ljava/lang/Number;

    if-eqz v9, :cond_ee

    .line 718
    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    goto :goto_ef

    :cond_ee
    move v9, v1

    :goto_ef
    int-to-float v9, v9

    mul-float/2addr v9, v15

    .line 720
    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v9, v14

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    if-gez v9, :cond_fe

    move v9, v1

    :cond_fe
    if-le v9, v11, :cond_101

    move v9, v11

    .line 723
    :cond_101
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_c1

    .line 727
    :cond_10b
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    new-array v9, v9, [I

    move v12, v1

    move v13, v12

    .line 729
    :goto_113
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v12, v14, :cond_161

    .line 731
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/String;

    .line 732
    array-length v1, v14

    if-le v1, v3, :cond_12f

    aget-object v1, v14, v3

    if-eqz v1, :cond_12f

    .line 733
    :try_start_126
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_12e
    .catchall {:try_start_126 .. :try_end_12e} :catchall_12f

    goto :goto_130

    :catchall_12f
    :cond_12f
    const/4 v1, 0x0

    :goto_130
    if-gtz v1, :cond_156

    if-eqz v8, :cond_156

    .line 736
    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 737
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v14, v3, :cond_156

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Number;

    if-eqz v3, :cond_156

    .line 738
    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    :cond_156
    if-gez v1, :cond_159

    const/4 v1, 0x0

    .line 742
    :cond_159
    aput v1, v9, v12

    add-int/2addr v13, v1

    add-int/lit8 v12, v12, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x1

    goto :goto_113

    .line 745
    :cond_161
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    if-lez v13, :cond_1ed

    .line 746
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1ed

    .line 747
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [F

    const/4 v4, 0x0

    const/4 v8, 0x0

    .line 749
    :goto_177
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v4, v12, :cond_193

    .line 750
    aget v12, v9, v4

    int-to-float v12, v12

    mul-float/2addr v12, v15

    int-to-float v14, v13

    div-float/2addr v12, v14

    aput v12, v3, v4

    float-to-double v11, v12

    .line 751
    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    aput v11, v1, v4

    add-int/2addr v8, v11

    add-int/lit8 v4, v4, 0x1

    const/16 v11, 0x64

    goto :goto_177

    :cond_193
    move v4, v11

    rsub-int/lit8 v11, v8, 0x64

    const/4 v4, 0x0

    :goto_197
    const/16 v8, 0x1f4

    if-lez v11, :cond_1c5

    add-int/lit8 v9, v4, 0x1

    if-ge v4, v8, :cond_1c5

    const/high16 v4, -0x40800000    # -1.0f

    const/4 v8, 0x0

    const/4 v12, 0x0

    .line 759
    :goto_1a3
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v8, v13, :cond_1bb

    .line 760
    aget v13, v3, v8

    float-to-double v14, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-float v14, v14

    sub-float/2addr v13, v14

    cmpl-float v14, v13, v4

    if-ltz v14, :cond_1b8

    move v12, v8

    move v4, v13

    :cond_1b8
    add-int/lit8 v8, v8, 0x1

    goto :goto_1a3

    .line 763
    :cond_1bb
    aget v4, v1, v12

    const/4 v8, 0x1

    add-int/2addr v4, v8

    aput v4, v1, v12

    add-int/lit8 v11, v11, -0x1

    move v4, v9

    goto :goto_197

    :cond_1c5
    const/4 v3, 0x0

    :goto_1c6
    if-gez v11, :cond_1ed

    add-int/lit8 v4, v3, 0x1

    if-ge v3, v8, :cond_1ed

    const/4 v3, -0x1

    move v9, v3

    const/4 v12, 0x0

    .line 769
    :goto_1cf
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_1de

    .line 770
    aget v13, v1, v12

    if-le v13, v9, :cond_1db

    move v3, v12

    move v9, v13

    :cond_1db
    add-int/lit8 v12, v12, 0x1

    goto :goto_1cf

    :cond_1de
    if-ltz v3, :cond_1ed

    .line 772
    aget v9, v1, v3

    if-gtz v9, :cond_1e5

    goto :goto_1ed

    :cond_1e5
    add-int/lit8 v9, v9, -0x1

    .line 773
    aput v9, v1, v3

    add-int/lit8 v11, v11, 0x1

    move v3, v4

    goto :goto_1c6

    .line 778
    :cond_1ed
    :goto_1ed
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    .line 779
    :goto_1f1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_20f

    .line 780
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 781
    array-length v8, v4

    const/4 v9, 0x1

    if-le v8, v9, :cond_209

    aget v8, v1, v3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v4, v9

    .line 782
    :cond_209
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f1

    :cond_20f
    if-eqz v7, :cond_219

    .line 785
    check-cast v6, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 786
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 789
    :cond_219
    :try_start_219
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "topGenreLabel"

    invoke-static {v1, v2}, Laurabuyfix/ReportPatch;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 790
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 791
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_22f

    const/4 v9, 0x0

    goto :goto_238

    :cond_22f
    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v9, v3, v2

    :goto_238
    invoke-virtual {v1, v0, v9}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_23b
    .catchall {:try_start_219 .. :try_end_23b} :catchall_23b

    :catchall_23b
    const/4 v0, 0x1

    return v0
.end method

.method private static collectControllers()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 113
    :try_start_5
    invoke-static {}, Laurabuyfix/ReportPatch;->activeFromUi()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 114
    invoke-static {v1}, Laurabuyfix/ReportPatch;->isDisposed(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_14

    .line 117
    :catchall_14
    :cond_14
    sget-object v1, Laurabuyfix/ReportPatch;->sCtrls:Ljava/util/ArrayList;

    monitor-enter v1

    .line 118
    :try_start_17
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 119
    :cond_1b
    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    .line 120
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3e

    .line 121
    invoke-static {v3}, Laurabuyfix/ReportPatch;->isDisposed(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    goto :goto_3e

    .line 122
    :cond_34
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1b

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 121
    :cond_3e
    :goto_3e
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1b

    .line 124
    :cond_42
    monitor-exit v1

    return-object v0

    :catchall_44
    move-exception v0

    monitor-exit v1
    :try_end_46
    .catchall {:try_start_17 .. :try_end_46} :catchall_44

    throw v0
.end method

.method private static collectSkinViews(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "II",
            "Ljava/util/HashSet<",
            "Landroid/view/View;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    const v0, 0x5a5a31c3

    .line 324
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_d

    return-void

    .line 325
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 326
    const-string v1, "aurabuyfix.ReportUi$RhythmChartView"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a9

    const-string v1, "aurabuyfix.ReportUi$GenrePieView"

    .line 327
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a9

    const-string v1, "aurabuyfix.ReportUi$WordCloudView"

    .line 328
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto/16 :goto_a9

    :cond_2f
    const v0, 0x5a5a32e1

    .line 332
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_39

    return-void

    .line 333
    :cond_39
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_8c

    .line 334
    invoke-virtual {p3, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_8b

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-nez p3, :cond_8b

    .line 335
    move-object p3, p0

    check-cast p3, Landroid/widget/TextView;

    .line 336
    invoke-virtual {p3}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p6

    .line 337
    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_66

    :cond_64
    const-string v0, ""

    :goto_66
    if-eq p6, p2, :cond_6e

    .line 338
    invoke-static {p6}, Laurabuyfix/ReportPatch;->isAnyMainColor(I)Z

    move-result p2

    if-eqz p2, :cond_6f

    :cond_6e
    const/4 v1, 0x1

    .line 339
    :cond_6f
    invoke-static {v0}, Laurabuyfix/ReportPatch;->isNumericLabel(Ljava/lang/String;)Z

    move-result p2

    if-nez v1, :cond_83

    if-eqz p2, :cond_78

    goto :goto_83

    :cond_78
    if-ne p0, p4, :cond_8b

    if-eq p6, p1, :cond_7f

    .line 344
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 345
    :cond_7f
    invoke-virtual {p5, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8b

    :cond_83
    :goto_83
    if-eq p6, p1, :cond_88

    .line 341
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 342
    :cond_88
    invoke-virtual {p5, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8b
    :goto_8b
    return-void

    .line 350
    :cond_8c
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a8

    .line 351
    check-cast p0, Landroid/view/ViewGroup;

    .line 352
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_96
    if-ge v1, v0, :cond_a8

    .line 354
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-static/range {v2 .. v8}, Laurabuyfix/ReportPatch;->collectSkinViews(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_96

    :cond_a8
    return-void

    .line 329
    :cond_a9
    :goto_a9
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b2

    invoke-virtual {p6, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b2
    return-void
.end method

.method private static currentMode(Ljava/lang/Object;)I
    .registers 2

    .line 291
    const-string v0, "rangeMode"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/ReportPatch;->toInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 292
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 1015
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static durZhShort(J)Ljava/lang/String;
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    .line 1261
    const-string p0, "0 \u5206\u949f"

    return-object p0

    :cond_9
    const-wide/16 v2, 0xe10

    .line 1262
    div-long v4, p0, v2

    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    cmp-long v6, v4, v0

    if-lez v6, :cond_3f

    cmp-long p0, v2, v0

    if-lez p0, :cond_2d

    .line 1263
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

    .line 1264
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5206\u949f"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_6c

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

    :goto_6c
    return-object p0
.end method

.method private static ensureExportButton(Ljava/lang/Object;)V
    .registers 17

    move-object/from16 v0, p0

    .line 845
    const-string v1, "backdropView"

    const-string v2, "\u5206\u4eab\u542c\u6b4c\u6d77\u62a5"

    :try_start_6
    const-string v3, "root"

    invoke-static {v0, v3}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 846
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_11

    return-void

    .line 849
    :cond_11
    const-string v4, "liquidTabs"

    invoke-static {v0, v4}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 850
    instance-of v5, v4, Landroid/view/View;

    const v6, 0x5a5a31c3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v5, :cond_4f

    move-object v5, v4

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup;

    if-eqz v5, :cond_4f

    .line 851
    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    move v5, v8

    .line 852
    :goto_34
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    if-ge v5, v9, :cond_4f

    .line 853
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 854
    invoke-virtual {v9, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4d

    instance-of v9, v9, Landroid/widget/FrameLayout;

    if-nez v9, :cond_4d

    .line 855
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeViewAt(I)V

    add-int/lit8 v5, v5, -0x1

    :cond_4d
    add-int/2addr v5, v7

    goto :goto_34

    .line 861
    :cond_4f
    check-cast v3, Landroid/view/ViewGroup;

    const-string v4, "\u5237\u65b0"

    invoke-static {v3, v4}, Laurabuyfix/ReportPatch;->findViewByContentDesc(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_5a

    return-void

    .line 863
    :cond_5a
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    .line 864
    instance-of v5, v4, Landroid/widget/FrameLayout;

    if-nez v5, :cond_63

    return-void

    .line 865
    :cond_63
    check-cast v4, Landroid/view/ViewGroup;

    .line 867
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v5, :cond_6e

    return-void

    .line 868
    :cond_6e
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 869
    iget v9, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-lez v9, :cond_7b

    iget v9, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_85

    :cond_7b
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x42300000    # 44.0f

    invoke-static {v9, v10}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 870
    :goto_85
    iget v10, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    add-int/2addr v10, v9

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v9, v11}, Laurabuyfix/ReportPatch;->dp(Landroid/content/Context;F)I

    move-result v9

    add-int/2addr v10, v9

    .line 873
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    move v11, v8

    :goto_98
    if-ge v11, v9, :cond_dc

    .line 875
    invoke-virtual {v4, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 876
    invoke-virtual {v12, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_d9

    .line 877
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_d8

    .line 878
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 879
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    if-ne v1, v10, :cond_ce

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v2, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v1, v2, :cond_ce

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v2, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v1, v2, :cond_ce

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v2, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v1, v2, :cond_ce

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget v1, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq v0, v1, :cond_d8

    .line 881
    :cond_ce
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    .line 882
    iput v10, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 883
    invoke-virtual {v12, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d8
    return-void

    :cond_d9
    add-int/lit8 v11, v11, 0x1

    goto :goto_98

    .line 890
    :cond_dc
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 891
    const-string v11, "dark"

    invoke-static {v0, v11}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 892
    instance-of v12, v11, Ljava/lang/Boolean;

    if-eqz v12, :cond_f4

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_f4

    move v11, v7

    goto :goto_f5

    :cond_f4
    move v11, v8

    .line 893
    :goto_f5
    const-string v12, "accent"

    invoke-static {v0, v12}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 894
    instance-of v13, v12, Ljava/lang/Integer;

    if-eqz v13, :cond_106

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_109

    :cond_106
    const v12, -0xd1730a

    .line 897
    :goto_109
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 898
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v13, v6, v14}, Landroid/widget/FrameLayout;->setTag(ILjava/lang/Object;)V

    .line 899
    invoke-virtual {v13, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 902
    const-string v6, "aurabuyfix.NativeGlassView"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 903
    const-class v14, Landroid/content/Context;

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15}, [Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v14

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v9, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v14, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    .line 904
    const-string v14, "setIcon"

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v15, v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v14, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 905
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v14, v15}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v7, v11, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_153
    .catchall {:try_start_6 .. :try_end_153} :catchall_1da

    const/4 v7, 0x0

    .line 910
    :try_start_154
    sget-object v14, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    if-nez v14, :cond_164

    .line 911
    const-string v14, "backdropSource"

    invoke-virtual {v6, v14}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    sput-object v14, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    const/4 v15, 0x1

    .line 912
    invoke-virtual {v14, v15}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 914
    :cond_164
    sget-object v14, Laurabuyfix/ReportPatch;->sBackdropSourceField:Ljava/lang/reflect/Field;

    invoke-virtual {v14, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 915
    instance-of v14, v3, Landroid/view/View;

    if-eqz v14, :cond_171

    check-cast v3, Landroid/view/View;
    :try_end_170
    .catchall {:try_start_154 .. :try_end_170} :catchall_171

    move-object v7, v3

    :catchall_171
    :cond_171
    if-nez v7, :cond_182

    .line 917
    :try_start_173
    invoke-static {v0, v1}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_182

    .line 918
    invoke-static {v0, v1}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/view/View;

    :cond_182
    if-eqz v7, :cond_197

    .line 921
    const-string v1, "setBackdropSource"

    const-class v3, Landroid/view/View;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v6, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 922
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v11, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_197
    const/4 v1, 0x1

    .line 925
    invoke-virtual {v11, v1}, Landroid/view/View;->setClickable(Z)V

    .line 926
    invoke-virtual {v11, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 927
    invoke-virtual {v11, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 930
    new-instance v1, Laurabuyfix/ReportPatch$7;

    invoke-direct {v1, v0, v11}, Laurabuyfix/ReportPatch$7;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    .line 935
    invoke-virtual {v11, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 936
    invoke-virtual {v13, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 938
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v11, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 942
    new-instance v0, Laurabuyfix/ReportPatch$ShareIconView;

    invoke-direct {v0, v9, v12}, Laurabuyfix/ReportPatch$ShareIconView;-><init>(Landroid/content/Context;I)V

    .line 943
    invoke-virtual {v0, v8}, Laurabuyfix/ReportPatch$ShareIconView;->setClickable(Z)V

    .line 944
    invoke-virtual {v0, v8}, Laurabuyfix/ReportPatch$ShareIconView;->setFocusable(Z)V

    const/4 v2, 0x2

    .line 945
    invoke-virtual {v0, v2}, Laurabuyfix/ReportPatch$ShareIconView;->setImportantForAccessibility(I)V

    .line 946
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 949
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    .line 950
    iput v10, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 951
    invoke-virtual {v4, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 952
    invoke-virtual {v13}, Landroid/widget/FrameLayout;->bringToFront()V
    :try_end_1d9
    .catchall {:try_start_173 .. :try_end_1d9} :catchall_1da

    goto :goto_1de

    :catchall_1da
    move-exception v0

    .line 954
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_1de
    return-void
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

    .line 1031
    :try_start_2
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    .line 1032
    :catch_7
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 1034
    :cond_c
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const/4 v1, 0x0

    .line 1221
    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 1222
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_12

    goto :goto_26

    .line 1224
    :cond_12
    invoke-virtual {v2, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_19

    return-object v2

    .line 1225
    :cond_19
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_26

    .line 1226
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, p1}, Laurabuyfix/ReportPatch;->findTagged(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_26

    return-object v2

    :cond_26
    :goto_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_29
    return-object v0
.end method

.method private static findTextViewContainsLocal(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 7

    const/4 v0, 0x0

    .line 1234
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3b

    .line 1235
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1236
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_2b

    .line 1237
    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_2b

    .line 1238
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0xa

    if-gt v3, v4, :cond_2b

    return-object v2

    .line 1240
    :cond_2b
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_38

    .line 1241
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Laurabuyfix/ReportPatch;->findTextViewContainsLocal(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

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

.method private static findTextViewExactLocal(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    const/4 v0, 0x0

    .line 1249
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 1250
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1251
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

    .line 1252
    :cond_1d
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2a

    .line 1253
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Laurabuyfix/ReportPatch;->findTextViewExactLocal(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/widget/TextView;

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

.method private static findTopGroup(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 4

    .line 1100
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 1101
    :cond_10
    :goto_10
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 1102
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 1103
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/16 v2, 0xc

    if-gt v1, v2, :cond_10

    move-object v0, p0

    goto :goto_10

    :cond_28
    return-object v0
.end method

.method private static findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 616
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_2a

    .line 618
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 619
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    return-object v2

    .line 620
    :cond_1a
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_27

    .line 621
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, p1}, Laurabuyfix/ReportPatch;->findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_27

    return-object v2

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_2a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findViewByContentDesc(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 959
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_28

    .line 961
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 962
    invoke-virtual {v2}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_18

    .line 963
    invoke-virtual {p1, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_18

    return-object v2

    .line 964
    :cond_18
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_25

    .line 965
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, p1}, Laurabuyfix/ReportPatch;->findViewByContentDesc(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_25

    return-object v2

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_28
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fixFooterTree(Landroid/view/ViewGroup;)V
    .registers 7

    .line 629
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    .line 630
    :goto_5
    const-string v2, "\u57fa\u4e8e\u4f60\u5e38\u542c\u6b4c\u66f2"

    const-string v3, "\u57fa\u4e8e\u672c\u97f3\u4e50\u7684\u542c\u6b4c\u6d41\u6d3e\u7edf\u8ba1"

    if-ge v1, v0, :cond_3b

    .line 631
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 632
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_2f

    .line 633
    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_38

    .line 635
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    .line 636
    invoke-virtual {v5, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 637
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_38

    .line 640
    :cond_2f
    instance-of v2, v4, Landroid/view/ViewGroup;

    if-eqz v2, :cond_38

    .line 641
    check-cast v4, Landroid/view/ViewGroup;

    invoke-static {v4}, Laurabuyfix/ReportPatch;->fixFooterTree(Landroid/view/ViewGroup;)V

    :cond_38
    :goto_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_3b
    add-int/lit8 v0, v0, -0x1

    :goto_3d
    if-ltz v0, :cond_6c

    .line 646
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 647
    instance-of v4, v1, Landroid/widget/TextView;

    if-eqz v4, :cond_69

    .line 648
    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_6c

    .line 650
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 651
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5f

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 652
    :cond_5f
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6c

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6c

    :cond_69
    add-int/lit8 v0, v0, -0x1

    goto :goto_3d

    :cond_6c
    :goto_6c
    return-void
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1023
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/ReportPatch;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 1024
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1025
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 1019
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasDigit(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 305
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_17

    .line 306
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    return v0
.end method

.method private static isAncestor(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 1006
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_8
    if-eqz p0, :cond_12

    if-ne p0, p1, :cond_d

    return v0

    .line 1009
    :cond_d
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_8

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private static isAnyMainColor(I)Z
    .registers 2

    const v0, -0x648120

    if-eq p0, v0, :cond_21

    const v0, -0xc47a0b

    if-eq p0, v0, :cond_21

    const v0, -0x4aa4a9

    if-eq p0, v0, :cond_21

    const v0, -0x748b37

    if-eq p0, v0, :cond_21

    const v0, -0xc29248

    if-eq p0, v0, :cond_21

    const v0, -0x65b1b5

    if-ne p0, v0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 p0, 0x1

    :goto_22
    return p0
.end method

.method private static isDisposed(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    .line 143
    :try_start_1
    const-string v1, "disposed"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 144
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_14

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_14

    if-eqz v1, :cond_14

    return v0

    .line 148
    :catchall_14
    :cond_14
    :try_start_14
    const-string v1, "act"

    invoke-static {p0, v1}, Laurabuyfix/ReportPatch;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 149
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_2d

    .line 150
    check-cast p0, Landroid/app/Activity;

    .line 151
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_2d

    if-eqz p0, :cond_2d

    :cond_2c
    return v0

    :catchall_2d
    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private static isNumericLabel(Ljava/lang/String;)Z
    .registers 5

    .line 312
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xc

    if-gt v0, v2, :cond_3b

    invoke-static {p0}, Laurabuyfix/ReportPatch;->hasDigit(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_3b

    :cond_16
    move v0, v1

    .line 313
    :goto_17
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_39

    .line 314
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_29

    const/16 v3, 0x39

    if-le v2, v3, :cond_36

    :cond_29
    const/16 v3, 0x2e

    if-eq v2, v3, :cond_36

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_36

    const/16 v3, 0x25

    if-eq v2, v3, :cond_36

    return v1

    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_39
    const/4 p0, 0x1

    return p0

    :cond_3b
    :goto_3b
    return v1
.end method

.method private static isOtherGenre(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 662
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 663
    const-string v1, "Other"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "Others"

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

.method private static isOverlayManagedChart(Landroid/view/View;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 1052
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 1053
    const-string v1, "aurabuyfix.ReportUi$GenrePieView"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "aurabuyfix.ReportUi$RhythmChartView"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    :cond_1c
    const/4 v0, 0x1

    :cond_1d
    return v0
.end method

.method private static logErr(Ljava/lang/Throwable;)V
    .registers 1

    .line 1039
    :try_start_0
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private static mainForMode(I)I
    .registers 2

    const/4 v0, 0x0

    .line 231
    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->mainForMode(IZ)I

    move-result p0

    return p0
.end method

.method public static mainForMode(IZ)I
    .registers 3

    const/4 v0, 0x2

    if-eqz p1, :cond_14

    if-ne p0, v0, :cond_9

    const p0, -0xc29248

    return p0

    :cond_9
    const/4 p1, 0x3

    if-ne p0, p1, :cond_10

    const p0, -0x65b1b5

    return p0

    :cond_10
    const p0, -0x748b37

    return p0

    :cond_14
    const/4 p1, 0x1

    if-ne p0, p1, :cond_1b

    const p0, -0x648120

    return p0

    :cond_1b
    if-ne p0, v0, :cond_21

    const p0, -0xc47a0b

    return p0

    :cond_21
    const p0, -0x4aa4a9

    return p0
.end method

.method private static openFullPoster(Ljava/lang/Object;Landroid/view/View;)V
    .registers 6

    .line 1058
    :try_start_0
    const-string v0, "aurabuyfix.AuraPoster"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1059
    const-string v1, "export"

    const-class v2, Ljava/lang/Object;

    const-class v3, Landroid/view/View;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1060
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    goto :goto_25

    .line 1062
    :catchall_1d
    :try_start_1d
    invoke-static {p0, p1}, Laurabuyfix/ReportPoster;->export(Ljava/lang/Object;Landroid/view/View;)V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    goto :goto_25

    :catchall_21
    move-exception p0

    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_25
    return-void
.end method

.method private static origAccentOf(Ljava/lang/Object;)I
    .registers 2

    .line 296
    const-string v0, "accent"

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/ReportPatch;->toInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 297
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_14

    :cond_11
    const p0, -0xd1730a

    :goto_14
    return p0
.end method

.method private static playStagger(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            "Laurabuyfix/ReportPatch$SkinState;",
            "I)V"
        }
    .end annotation

    .line 371
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 372
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 373
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_e

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 374
    :cond_26
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2a
    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_2a

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_2a

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 375
    :cond_42
    invoke-static {v0}, Laurabuyfix/ReportPatch;->sortByScreenTop(Ljava/util/ArrayList;)V

    .line 376
    invoke-static {v1}, Laurabuyfix/ReportPatch;->sortByScreenTop(Ljava/util/ArrayList;)V

    .line 378
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 379
    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3f47ae14    # 0.78f

    const/high16 v5, 0x3e800000    # 0.25f

    const v6, 0x3e4ccccd    # 0.2f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5, v7}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    const/4 v4, 0x0

    move v5, v4

    .line 382
    :goto_63
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    if-ge v5, v6, :cond_92

    .line 383
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Landroid/view/View;

    int-to-long v10, v5

    const-wide/16 v12, 0x41

    mul-long/2addr v10, v12

    const-wide/16 v12, 0x208

    .line 384
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 385
    invoke-virtual {v9}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 386
    invoke-virtual {v9, v7}, Landroid/view/View;->setAlpha(F)V

    .line 387
    invoke-virtual {v9, v8}, Landroid/view/View;->setTranslationY(F)V

    const-wide/16 v12, 0x1cc

    move/from16 v14, p4

    .line 388
    invoke-static/range {v9 .. v14}, Laurabuyfix/NumberFlip;->flip(Landroid/view/View;JJI)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_63

    :cond_92
    move v5, v4

    .line 392
    :goto_93
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_db

    .line 393
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 394
    invoke-static {v6}, Laurabuyfix/ReportPatch;->isOverlayManagedChart(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_a6

    goto :goto_d8

    :cond_a6
    int-to-long v9, v5

    const-wide/16 v11, 0x96

    mul-long/2addr v9, v11

    const-wide/16 v11, 0xaa

    add-long/2addr v9, v11

    add-int/lit8 v5, v5, 0x1

    .line 397
    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 398
    invoke-virtual {v6, v8}, Landroid/view/View;->setAlpha(F)V

    const/high16 v11, 0x41e00000    # 28.0f

    mul-float/2addr v11, v2

    .line 399
    invoke-virtual {v6, v11}, Landroid/view/View;->setTranslationY(F)V

    .line 400
    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 401
    invoke-virtual {v6, v9, v10}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    const-wide/16 v9, 0x1e0

    invoke-virtual {v6, v9, v10}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    :goto_d8
    add-int/lit8 v4, v4, 0x1

    goto :goto_93

    .line 404
    :cond_db
    new-instance v2, Laurabuyfix/ReportPatch$5;

    move-object/from16 v3, p3

    move/from16 v4, p4

    invoke-direct {v2, v3, v4, v0, v1}, Laurabuyfix/ReportPatch$5;-><init>(Laurabuyfix/ReportPatch$SkinState;ILjava/util/ArrayList;Ljava/util/ArrayList;)V

    const-wide/16 v0, 0x640

    move-object/from16 v3, p2

    invoke-virtual {v3, v2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static registerController(Ljava/lang/Object;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 72
    :cond_3
    :try_start_3
    sget-object v0, Laurabuyfix/ReportPatch;->sCtrls:Ljava/util/ArrayList;

    monitor-enter v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_4f

    .line 74
    :try_start_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    .line 75
    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 76
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_21

    .line 77
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_b

    :cond_21
    if-ne v3, p0, :cond_b

    const/4 v2, 0x1

    goto :goto_b

    :cond_25
    if-nez v2, :cond_31

    .line 80
    sget-object v1, Laurabuyfix/ReportPatch;->sCtrls:Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_4c

    .line 82
    :try_start_32
    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V

    .line 83
    sget-object v0, Laurabuyfix/ReportPatch;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/ReportPatch$2;

    invoke-direct {v1, p0}, Laurabuyfix/ReportPatch$2;-><init>(Ljava/lang/Object;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 86
    new-instance v1, Laurabuyfix/ReportPatch$3;

    invoke-direct {v1, p0}, Laurabuyfix/ReportPatch$3;-><init>(Ljava/lang/Object;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4b
    .catchall {:try_start_32 .. :try_end_4b} :catchall_4f

    goto :goto_53

    :catchall_4c
    move-exception p0

    .line 81
    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    :try_start_4e
    throw p0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception p0

    .line 90
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_53
    return-void
.end method

.method public static schedule()V
    .registers 4

    .line 96
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_d

    .line 97
    invoke-static {}, Laurabuyfix/ReportPatch;->applySafe()V

    .line 99
    :cond_d
    sget-object v0, Laurabuyfix/ReportPatch;->MAIN:Landroid/os/Handler;

    sget-object v1, Laurabuyfix/ReportPatch;->TASK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x50

    .line 100
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v2, 0x12c

    .line 101
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v2, 0x320

    .line 102
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v2, 0x708

    .line 103
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v2, 0xe10

    .line 104
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v0

    .line 106
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_32
    return-void
.end method

.method private static sortByScreenTop(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 360
    new-instance v0, Laurabuyfix/ReportPatch$4;

    invoke-direct {v0}, Laurabuyfix/ReportPatch$4;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private static ssOf(Ljava/lang/Object;)Laurabuyfix/ReportPatch$SkinState;
    .registers 2

    .line 543
    sget-object v0, Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 544
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/ReportPatch$SkinState;

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 545
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private static toInt(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 2

    .line 301
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/lang/Integer;

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return-object p0
.end method

.method private static updatePiePalette(IILjava/lang/Object;)V
    .registers 12

    .line 248
    :try_start_0
    sget-object p0, Laurabuyfix/ReportPatch;->sPiePalLight:Ljava/lang/reflect/Field;
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_9b

    const-string v0, "aurabuyfix.ReportUi$GenrePieView"

    const/4 v1, 0x1

    if-eqz p0, :cond_b

    :try_start_7
    sget-object p0, Laurabuyfix/ReportPatch;->sPiePalDark:Ljava/lang/reflect/Field;

    if-nez p0, :cond_29

    .line 249
    :cond_b
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 250
    const-string v2, "PAL_LIGHT"

    invoke-virtual {p0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ReportPatch;->sPiePalLight:Ljava/lang/reflect/Field;

    .line 251
    const-string v2, "PAL_DARK"

    invoke-virtual {p0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Laurabuyfix/ReportPatch;->sPiePalDark:Ljava/lang/reflect/Field;

    .line 252
    sget-object p0, Laurabuyfix/ReportPatch;->sPiePalLight:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 253
    sget-object p0, Laurabuyfix/ReportPatch;->sPiePalDark:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_29
    const/4 p0, 0x6

    .line 255
    new-array v2, p0, [F

    fill-array-data v2, :array_a0

    .line 256
    new-array v3, p0, [F

    fill-array-data v3, :array_b0

    .line 257
    new-array v4, p0, [I

    .line 258
    new-array v5, p0, [I
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_9b

    const/4 v6, 0x0

    .line 260
    :try_start_39
    const-string v7, "dark"

    invoke-static {p2, v7}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Ljava/lang/Boolean;

    if-eqz v8, :cond_4c

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7
    :try_end_49
    .catchall {:try_start_39 .. :try_end_49} :catchall_4c

    if-eqz v7, :cond_4c

    goto :goto_4d

    :catchall_4c
    :cond_4c
    move v1, v6

    :goto_4d
    if-ge v6, p0, :cond_76

    .line 262
    :try_start_4f
    aget v7, v2, v6

    const/4 v8, -0x1

    invoke-static {p1, v8, v7}, Laurabuyfix/ReportPatch;->blendColor(IIF)I

    move-result v7

    aput v7, v4, v6

    if-eqz v1, :cond_6b

    int-to-float v7, v6

    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v7, v8

    const v8, 0x3d75c28f    # 0.06f

    add-float/2addr v7, v8

    const v8, -0xe1e1da

    .line 263
    invoke-static {p1, v8, v7}, Laurabuyfix/ReportPatch;->blendColor(IIF)I

    move-result v7

    goto :goto_71

    .line 264
    :cond_6b
    aget v7, v3, v6

    invoke-static {p1, v8, v7}, Laurabuyfix/ReportPatch;->blendColor(IIF)I

    move-result v7

    :goto_71
    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4d

    .line 266
    :cond_76
    sget-object p0, Laurabuyfix/ReportPatch;->sPiePalLight:Ljava/lang/reflect/Field;

    invoke-static {p0, v4}, Laurabuyfix/ReportPatch;->writeIntArrayIfDiff(Ljava/lang/reflect/Field;[I)Z

    move-result p0

    sget-object p1, Laurabuyfix/ReportPatch;->sPiePalDark:Ljava/lang/reflect/Field;

    .line 267
    invoke-static {p1, v5}, Laurabuyfix/ReportPatch;->writeIntArrayIfDiff(Ljava/lang/reflect/Field;[I)Z

    move-result p1

    or-int/2addr p0, p1

    if-eqz p0, :cond_9f

    .line 269
    const-string p0, "genreCardBox"

    invoke-static {p2, p0}, Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 270
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_9f

    .line 271
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v0}, Laurabuyfix/ReportPatch;->findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_9f

    .line 272
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_9a
    .catchall {:try_start_4f .. :try_end_9a} :catchall_9b

    goto :goto_9f

    :catchall_9b
    move-exception p0

    .line 276
    invoke-static {p0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :cond_9f
    :goto_9f
    return-void

    :array_a0
    .array-data 4
        0x0
        0x3e19999a    # 0.15f
        0x3e99999a    # 0.3f
        0x3ee66666    # 0.45f
        0x3f19999a    # 0.6f
        0x3f3d70a4    # 0.74f
    .end array-data

    :array_b0
    .array-data 4
        0x0
        0x3e0f5c29    # 0.14f
        0x3e8f5c29    # 0.28f
        0x3ed70a3d    # 0.42f
        0x3f0f5c29    # 0.56f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method private static writeIntArrayIfDiff(Ljava/lang/reflect/Field;[I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 281
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 v0, 0x0

    if-nez p0, :cond_b

    return v0

    :cond_b
    move v1, v0

    .line 284
    :goto_c
    array-length v2, p0

    if-ge v0, v2, :cond_1e

    array-length v2, p1

    if-ge v0, v2, :cond_1e

    .line 285
    aget v2, p0, v0

    aget v3, p1, v0

    if-eq v2, v3, :cond_1b

    aput v3, p0, v0

    const/4 v1, 0x1

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_1e
    return v1
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 7

    .line 570
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 571
    sget-wide v2, Laurabuyfix/ReportPatch;->sLastPreDrawApplyMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-gez v2, :cond_10

    return v3

    .line 572
    :cond_10
    sput-wide v0, Laurabuyfix/ReportPatch;->sLastPreDrawApplyMs:J

    .line 574
    :try_start_12
    invoke-static {}, Laurabuyfix/ReportPatch;->applySafe()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception v0

    .line 576
    invoke-static {v0}, Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V

    :goto_1a
    return v3
.end method
