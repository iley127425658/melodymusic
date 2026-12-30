.class public final Laurabuyfix/ReportChartTap;
.super Ljava/lang/Object;
.source "ReportChartTap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportChartTap$TapCard;
    }
.end annotation


# static fields
.field private static final TAG_BAR_TOUCH:I = 0x51f20002

.field private static final TAG_PIE_TOUCH:I = 0x51f20001

.field private static sPopupLayer:Landroid/view/View;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    .registers 5

    .line 24
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/ReportChartTap;->handlePieTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    .registers 5

    .line 24
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/ReportChartTap;->handleBarTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200()Landroid/view/View;
    .registers 1

    .line 24
    sget-object v0, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;

    return-object v0
.end method

.method public static attach(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 10

    .line 35
    const-string v0, "aurabuyfix.ReportUi$GenrePieView"

    :try_start_2
    invoke-static {p2, v0}, Laurabuyfix/ReportChartTap;->findViewByClass(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_c

    .line 36
    invoke-static {p1, v0}, Laurabuyfix/ReportChartTap;->findViewByClass(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    :cond_c
    move-object v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    const v2, 0x51f20001

    .line 37
    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_29

    .line 38
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 39
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 40
    new-instance v2, Laurabuyfix/ReportChartTap$1;

    invoke-direct {v2, p0, p2, p1}, Laurabuyfix/ReportChartTap$1;-><init>(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 47
    :cond_29
    const-string v2, "rhythmView"

    invoke-static {p0, v2}, Laurabuyfix/ReportChartTap;->findFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_37

    .line 48
    const-string v2, "aurabuyfix.ReportUi$RhythmChartView"

    invoke-static {p2, v2}, Laurabuyfix/ReportChartTap;->findViewByClass(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    :cond_37
    move-object v6, v2

    if-eqz v6, :cond_53

    const v2, 0x51f20002

    .line 49
    invoke-virtual {v6, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_53

    .line 50
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 51
    invoke-virtual {v6, v1}, Landroid/view/View;->setClickable(Z)V

    .line 52
    new-instance v1, Laurabuyfix/ReportChartTap$2;

    invoke-direct {v1, p0, p2, p1}, Laurabuyfix/ReportChartTap$2;-><init>(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_53
    const v1, 0x51f20001

    const/4 v2, 0x1

    move-object v3, p0

    move-object v4, p2

    move-object v5, p1

    .line 59
    invoke-static/range {v0 .. v5}, Laurabuyfix/ReportChartTap;->attachToOverlayNear(Landroid/view/View;IZLjava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    const v1, 0x51f20002

    const/4 v2, 0x0

    move-object v0, v6

    move-object v3, p0

    move-object v4, p2

    move-object v5, p1

    .line 60
    invoke-static/range {v0 .. v5}, Laurabuyfix/ReportChartTap;->attachToOverlayNear(Landroid/view/View;IZLjava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    :try_end_68
    .catchall {:try_start_2 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception p0

    .line 62
    :try_start_6a
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_6d

    :catchall_6d
    :goto_6d
    return-void
.end method

.method private static attachToOverlayNear(Landroid/view/View;IZLjava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 16

    if-eqz p0, :cond_40

    .line 68
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_b

    goto :goto_40

    .line 69
    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 70
    :goto_12
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 71
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 72
    instance-of v3, v2, Laurabuyfix/NumberFlip$ChartOverlay;

    if-eqz v3, :cond_3d

    invoke-virtual {v2, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3d

    .line 73
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, p1, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v3, 0x1

    .line 74
    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    .line 75
    new-instance v3, Laurabuyfix/ReportChartTap$3;

    move-object v4, v3

    move v5, p2

    move-object v6, p0

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v4 .. v9}, Laurabuyfix/ReportChartTap$3;-><init>(ZLandroid/view/View;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_40
    :goto_40
    return-void
.end method

.method public static dismiss()V
    .registers 2

    .line 87
    :try_start_0
    sget-object v0, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_19

    .line 88
    sget-object v0, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_19
    const/4 v0, 0x0

    .line 90
    sput-object v0, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1c

    :catchall_1c
    return-void
.end method

.method private static dp(Landroid/content/Context;F)F
    .registers 2

    .line 345
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static durZh(J)Ljava/lang/String;
    .registers 8

    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    if-gez v2, :cond_18

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u79d2"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_18
    const-wide/16 v2, 0xe10

    .line 340
    div-long v4, p0, v2

    rem-long/2addr p0, v2

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v0, v4, v0

    if-lez v0, :cond_3e

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u5c0f\u65f6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u5206"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 342
    :cond_3e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u5206\u949f"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 327
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 295
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 296
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 297
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_17

    check-cast p0, Landroid/view/View;
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_17

    move-object v0, p0

    :catchall_17
    :cond_17
    return-object v0
.end method

.method private static findViewByClass(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const/4 v1, 0x0

    .line 305
    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 306
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_12

    goto :goto_2e

    .line 308
    :cond_12
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    return-object v2

    .line 309
    :cond_21
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2e

    .line 310
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, p1}, Laurabuyfix/ReportChartTap;->findViewByClass(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2e

    return-object v2

    :cond_2e
    :goto_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_31
    return-object v0
.end method

.method private static getStats(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 319
    const-string v0, "lastStats"

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_11

    if-eqz v1, :cond_11

    return-object v1

    .line 322
    :catchall_11
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_22

    return-object p0

    :catchall_22
    const/4 p0, 0x0

    return-object p0
.end method

.method private static handleBarTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    .registers 21

    const/4 v0, 0x0

    .line 153
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_9

    return v0

    .line 154
    :cond_9
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 155
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Laurabuyfix/ReportChartTap;->dp(Landroid/content/Context;F)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v3

    sub-float/2addr v1, v4

    const/high16 v4, 0x41200000    # 10.0f

    cmpg-float v4, v1, v4

    if-gtz v4, :cond_23

    return v0

    .line 158
    :cond_23
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v4, v3

    const/high16 v3, 0x40c00000    # 6.0f

    div-float/2addr v1, v3

    div-float/2addr v4, v1

    float-to-int v1, v4

    if-ltz v1, :cond_145

    const/4 v3, 0x6

    if-lt v1, v3, :cond_34

    goto/16 :goto_145

    .line 161
    :cond_34
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Laurabuyfix/ListenStatEngine$SlotMeta;->NAMES:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Laurabuyfix/ListenStatEngine$SlotMeta;->RANGES:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 162
    const-string v4, "0 \u6b21"

    .line 163
    invoke-static/range {p2 .. p2}, Laurabuyfix/ReportChartTap;->getStats(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_56
    .catchall {:try_start_1 .. :try_end_56} :catchall_148

    .line 164
    const-string v6, "%"

    const/high16 v7, 0x42c80000    # 100.0f

    const-string v8, " \u6b21"

    const-string v9, "0%"

    if-eqz v5, :cond_d4

    .line 166
    :try_start_60
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    const-string v12, "slotCounts"

    invoke-virtual {v11, v12}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 167
    instance-of v12, v11, [J

    if-eqz v12, :cond_75

    check-cast v11, [J

    goto :goto_8e

    .line 168
    :cond_75
    instance-of v12, v11, [I

    if-eqz v12, :cond_8d

    .line 169
    check-cast v11, [I

    .line 170
    new-array v12, v3, [J

    move v13, v0

    :goto_7e
    if-ge v13, v3, :cond_8b

    .line 171
    array-length v14, v11

    if-ge v13, v14, :cond_88

    aget v14, v11, v13

    int-to-long v14, v14

    aput-wide v14, v12, v13

    :cond_88
    add-int/lit8 v13, v13, 0x1

    goto :goto_7e

    :cond_8b
    move-object v11, v12

    goto :goto_8e

    :cond_8d
    const/4 v11, 0x0

    .line 173
    :goto_8e
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v12, "totalPlays"

    invoke-virtual {v3, v12}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-eqz v11, :cond_d4

    .line 174
    array-length v5, v11

    if-ge v1, v5, :cond_d4

    .line 175
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-wide v12, v11, v1

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-lez v3, :cond_d4

    .line 176
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-wide v12, v11, v1

    long-to-float v9, v12

    mul-float/2addr v9, v7

    int-to-float v3, v3

    div-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v9, v3

    .line 179
    :cond_d4
    invoke-static/range {p2 .. p2}, Laurabuyfix/ListenStatEngine;->extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;

    move-result-object v3
    :try_end_d8
    .catchall {:try_start_60 .. :try_end_d8} :catchall_148

    .line 180
    const-string v5, "\u2014"

    if-eqz v3, :cond_12e

    :try_start_dc
    iget-object v11, v3, Laurabuyfix/ListenStatEngine$StatExtra;->slotDetail:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v1, v11, :cond_12e

    .line 181
    iget-object v4, v3, Laurabuyfix/ListenStatEngine$StatExtra;->slotDetail:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 182
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-wide v11, v1, v0

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 183
    aget-wide v8, v1, v2

    const-wide/16 v11, 0x0

    cmp-long v11, v8, v11

    if-lez v11, :cond_109

    invoke-static {v8, v9}, Laurabuyfix/ReportChartTap;->durZh(J)Ljava/lang/String;

    move-result-object v5

    .line 184
    :cond_109
    iget v8, v3, Laurabuyfix/ListenStatEngine$StatExtra;->totalPlays:I

    if-lez v8, :cond_110

    iget v3, v3, Laurabuyfix/ListenStatEngine$StatExtra;->totalPlays:I

    goto :goto_111

    :cond_110
    move v3, v2

    .line 185
    :goto_111
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-wide v11, v1, v0

    long-to-float v1, v11

    mul-float/2addr v1, v7

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v13, v1

    move-object v11, v4

    move-object v12, v5

    goto :goto_131

    :cond_12e
    move-object v11, v4

    move-object v12, v5

    move-object v13, v9

    .line 187
    :goto_131
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v9

    invoke-static/range {p2 .. p2}, Laurabuyfix/ReportChartTap;->isDark(Ljava/lang/Object;)Z

    move-result v14

    move-object/from16 v6, p0

    move-object/from16 v7, p4

    invoke-static/range {v6 .. v14}, Laurabuyfix/ReportChartTap;->showCard(Landroid/view/View;Landroid/view/ViewGroup;FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return v2

    .line 159
    :cond_145
    :goto_145
    invoke-static {}, Laurabuyfix/ReportChartTap;->dismiss()V
    :try_end_148
    .catchall {:try_start_dc .. :try_end_148} :catchall_148

    :catchall_148
    return v0
.end method

.method private static handlePieTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    .registers 29

    const/4 v0, 0x0

    .line 96
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_9

    return v0

    .line 97
    :cond_9
    invoke-static/range {p2 .. p2}, Laurabuyfix/ListenStatEngine;->extraOf(Ljava/lang/Object;)Laurabuyfix/ListenStatEngine$StatExtra;

    move-result-object v1

    .line 98
    invoke-static/range {p2 .. p2}, Laurabuyfix/ReportChartTap;->getStats(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_1a4

    const/4 v4, 0x0

    if-eqz v3, :cond_25

    .line 100
    :try_start_14
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "genres"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_25

    move-object v4, v5

    :catchall_25
    :cond_25
    if-eqz v4, :cond_1a4

    .line 101
    :try_start_27
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2f

    goto/16 :goto_1a4

    .line 102
    :cond_2f
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 103
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v9, v5, v8

    sub-float/2addr v7, v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    mul-float/2addr v8, v6

    sub-float/2addr v9, v8

    float-to-double v7, v7

    float-to-double v9, v9

    .line 104
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    .line 105
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v13

    const v14, 0x3e570a3d    # 0.21f

    mul-float/2addr v13, v14

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v6, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v5, v6

    float-to-double v13, v13

    const-wide v15, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v13, v15

    cmpg-double v6, v11, v13

    if-ltz v6, :cond_1a1

    float-to-double v5, v5

    const-wide v13, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v5, v13

    cmpl-double v5, v11, v5

    if-lez v5, :cond_76

    goto/16 :goto_1a1

    .line 110
    :cond_76
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 111
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v11, 0x0

    move v12, v11

    :cond_80
    :goto_80
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v14, 0x2

    if-eqz v13, :cond_9c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 112
    instance-of v15, v13, [Ljava/lang/String;

    if-eqz v15, :cond_80

    .line 113
    check-cast v13, [Ljava/lang/String;

    .line 114
    array-length v15, v13

    if-lt v15, v14, :cond_80

    aget-object v13, v13, v2

    invoke-static {v13}, Laurabuyfix/ReportChartTap;->parseF(Ljava/lang/String;)F

    move-result v13

    add-float/2addr v12, v13

    goto :goto_80

    :cond_9c
    cmpg-float v6, v12, v11

    if-gtz v6, :cond_a1

    return v0

    .line 118
    :cond_a1
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    const-wide v8, 0x4076800000000000L    # 360.0

    add-double/2addr v6, v8

    const-wide v8, 0x4056800000000000L    # 90.0

    add-double/2addr v6, v8

    double-to-float v6, v6

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float/2addr v6, v7

    move v8, v0

    move v9, v11

    :goto_bb
    if-ge v8, v5, :cond_e4

    .line 122
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 123
    instance-of v13, v10, [Ljava/lang/String;

    if-nez v13, :cond_c6

    goto :goto_e1

    .line 124
    :cond_c6
    check-cast v10, [Ljava/lang/String;

    .line 125
    array-length v13, v10

    if-lt v13, v14, :cond_d4

    aget-object v10, v10, v2

    invoke-static {v10}, Laurabuyfix/ReportChartTap;->parseF(Ljava/lang/String;)F

    move-result v10

    div-float/2addr v10, v12

    mul-float/2addr v10, v7

    goto :goto_d5

    :cond_d4
    move v10, v11

    :goto_d5
    cmpl-float v13, v6, v9

    if-ltz v13, :cond_e0

    add-float v13, v9, v10

    cmpg-float v13, v6, v13

    if-gtz v13, :cond_e0

    goto :goto_e5

    :cond_e0
    add-float/2addr v9, v10

    :goto_e1
    add-int/lit8 v8, v8, 0x1

    goto :goto_bb

    :cond_e4
    const/4 v8, -0x1

    :goto_e5
    if-gez v8, :cond_e9

    add-int/lit8 v8, v5, -0x1

    .line 130
    :cond_e9
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 131
    array-length v5, v4

    if-lez v5, :cond_f5

    aget-object v5, v4, v0

    goto :goto_f7

    :cond_f5
    const-string v5, ""

    :goto_f7
    move-object/from16 v19, v5

    .line 132
    array-length v5, v4
    :try_end_fa
    .catchall {:try_start_27 .. :try_end_fa} :catchall_1a4

    const-string v6, "\u2014"

    if-le v5, v2, :cond_114

    :try_start_fe
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v4, v2

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_111
    .catchall {:try_start_fe .. :try_end_111} :catchall_1a4

    move-object/from16 v22, v4

    goto :goto_116

    :cond_114
    move-object/from16 v22, v6

    .line 134
    :goto_116
    const-string v4, " \u6b21"

    if-eqz v1, :cond_150

    :try_start_11a
    iget-object v5, v1, Laurabuyfix/ListenStatEngine$StatExtra;->genreDetail:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v8, v5, :cond_150

    .line 135
    iget-object v1, v1, Laurabuyfix/ListenStatEngine$StatExtra;->genreDetail:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 136
    array-length v3, v1

    const/4 v5, 0x3

    if-lt v3, v5, :cond_14a

    .line 137
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v1, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 138
    aget-object v1, v1, v14

    invoke-static {v1}, Laurabuyfix/ReportChartTap;->parseL(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Laurabuyfix/ReportChartTap;->durZh(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_14b

    :cond_14a
    move-object v1, v6

    :goto_14b
    move-object/from16 v21, v1

    move-object/from16 v20, v6

    goto :goto_18d

    .line 141
    :cond_150
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v5, "totalPlays"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 142
    instance-of v3, v1, Ljava/lang/Number;

    if-eqz v3, :cond_189

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    invoke-static/range {v22 .. v22}, Laurabuyfix/ReportChartTap;->parseF(Ljava/lang/String;)F

    move-result v5

    mul-float/2addr v1, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v20, v1

    move-object/from16 v21, v6

    goto :goto_18d

    :cond_189
    move-object/from16 v20, v6

    move-object/from16 v21, v20

    .line 144
    :goto_18d
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v17

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v18

    invoke-static/range {p2 .. p2}, Laurabuyfix/ReportChartTap;->isDark(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v15, p0

    move-object/from16 v16, p4

    invoke-static/range {v15 .. v23}, Laurabuyfix/ReportChartTap;->showCard(Landroid/view/View;Landroid/view/ViewGroup;FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return v2

    .line 107
    :cond_1a1
    :goto_1a1
    invoke-static {}, Laurabuyfix/ReportChartTap;->dismiss()V
    :try_end_1a4
    .catchall {:try_start_11a .. :try_end_1a4} :catchall_1a4

    :catchall_1a4
    :cond_1a4
    :goto_1a4
    return v0
.end method

.method private static isDark(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    .line 331
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "dark"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1c

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1c

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    :catchall_1c
    :cond_1c
    return v0
.end method

.method private static parseF(Ljava/lang/String;)F
    .registers 1

    .line 335
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    :catchall_5
    const/4 p0, 0x0

    return p0
.end method

.method private static parseL(Ljava/lang/String;)J
    .registers 3

    .line 336
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-wide v0

    :catchall_5
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static showCard(Landroid/view/View;Landroid/view/ViewGroup;FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 21

    .line 197
    :try_start_0
    invoke-static {}, Laurabuyfix/ReportChartTap;->dismiss()V

    move-object v0, p1

    .line 200
    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2a

    .line 201
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 204
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/16 v2, 0x8

    if-gt v1, v2, :cond_4

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_4

    .line 206
    :cond_2a
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 207
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 208
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 209
    instance-of v3, v0, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_46

    .line 210
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_49

    .line 212
    :cond_46
    invoke-virtual {v0, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    :goto_49
    sput-object v9, Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;

    const/4 v10, 0x0

    .line 215
    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 216
    new-instance v1, Laurabuyfix/ReportChartTap$4;

    invoke-direct {v1}, Laurabuyfix/ReportChartTap$4;-><init>()V

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 223
    new-instance v11, Laurabuyfix/ReportChartTap$TapCard;

    move-object v1, v11

    move-object v2, v8

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/ReportChartTap$TapCard;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/high16 v1, 0x43480000    # 200.0f

    .line 224
    invoke-static {v8, v1}, Laurabuyfix/ReportChartTap;->dp(Landroid/content/Context;F)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x42f40000    # 122.0f

    invoke-static {v8, v2}, Laurabuyfix/ReportChartTap;->dp(Landroid/content/Context;F)F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x2

    .line 225
    new-array v3, v3, [I

    .line 226
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 227
    aget v4, v3, v10

    int-to-float v4, v4

    sub-float v4, p2, v4

    float-to-int v4, v4

    const/4 v5, 0x1

    .line 228
    aget v3, v3, v5

    int-to-float v3, v3

    sub-float v3, p3, v3

    float-to-int v3, v3

    .line 229
    div-int/lit8 v5, v1, 0x2

    sub-int/2addr v4, v5

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    sub-int/2addr v5, v1

    const/16 v6, 0xc

    sub-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sub-int/2addr v3, v2

    add-int/lit8 v3, v3, -0x18

    .line 230
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    sub-int/2addr v0, v2

    sub-int/2addr v0, v6

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-ge v0, v6, :cond_b0

    goto :goto_b1

    :cond_b0
    move v6, v0

    .line 233
    :goto_b1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 234
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 235
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 236
    invoke-virtual {v9, v11, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 237
    invoke-virtual {v11, v0}, Laurabuyfix/ReportChartTap$TapCard;->setAlpha(F)V

    const v0, 0x3f666666    # 0.9f

    .line 238
    invoke-virtual {v11, v0}, Laurabuyfix/ReportChartTap$TapCard;->setScaleX(F)V

    .line 239
    invoke-virtual {v11, v0}, Laurabuyfix/ReportChartTap$TapCard;->setScaleY(F)V

    .line 240
    invoke-virtual {v11}, Laurabuyfix/ReportChartTap$TapCard;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 243
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Laurabuyfix/ReportChartTap$5;

    invoke-direct {v1, v9}, Laurabuyfix/ReportChartTap$5;-><init>(Landroid/view/View;)V

    const-wide/16 v2, 0x12c0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_f8
    .catchall {:try_start_0 .. :try_end_f8} :catchall_f9

    goto :goto_fd

    :catchall_f9
    move-exception v0

    .line 249
    :try_start_fa
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_fd
    .catchall {:try_start_fa .. :try_end_fd} :catchall_fd

    :catchall_fd
    :goto_fd
    return-void
.end method
