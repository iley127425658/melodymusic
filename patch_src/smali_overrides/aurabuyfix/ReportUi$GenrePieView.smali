.class final Laurabuyfix/ReportUi$GenrePieView;
.super Landroid/view/View;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GenrePieView"
.end annotation


# static fields
.field private static final PAL_DARK:[I

.field private static final PAL_LIGHT:[I


# instance fields
.field public animProgress:F

.field private final dark:Z

.field private final names:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final p:Landroid/graphics/Paint;

.field private final pcts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final textPri:I

.field private final textSec:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x6

    new-array v1, v0, [I

    .line 924
    fill-array-data v1, :array_0

    sput-object v1, Laurabuyfix/ReportUi$GenrePieView;->PAL_LIGHT:[I

    new-array v0, v0, [I

    .line 927
    fill-array-data v0, :array_1

    sput-object v0, Laurabuyfix/ReportUi$GenrePieView;->PAL_DARK:[I

    return-void

    :array_0
    .array-data 4
        -0xcb7d01
        -0x764902
        -0xa33729
        -0xd1941a
        -0x903a48
        -0xf4c96
    .end array-data

    :array_1
    .array-data 4
        -0x9d5f01
        -0x764902
        -0x912c20
        -0xb17218
        -0x75203c
        -0xd3e7e
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;IIZ)V
    .locals 1

    .line 932
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 919
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    .line 922
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/ReportUi$GenrePieView;->names:Ljava/util/ArrayList;

    .line 923
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    .line 933
    iput p2, p0, Laurabuyfix/ReportUi$GenrePieView;->textPri:I

    iput p3, p0, Laurabuyfix/ReportUi$GenrePieView;->textSec:I

    iput-boolean p4, p0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Laurabuyfix/ReportUi$GenrePieView;->animProgress:F

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 946
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    .line 947
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v9, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 948
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->names:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-nez v10, :cond_0

    return-void

    .line 952
    :cond_0
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    if-gtz v2, :cond_2

    move v12, v10

    goto :goto_1

    :cond_2
    move v12, v2

    :goto_1
    const/high16 v1, 0x431c0000    # 156.0f

    mul-float/2addr v1, v8

    .line 955
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v8

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v8

    .line 957
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v13, 0x40000000    # 2.0f

    div-float v14, v3, v13

    .line 958
    new-instance v15, Landroid/graphics/RectF;

    div-float v6, v1, v13

    sub-float v3, v14, v6

    add-float v5, v2, v1

    add-float v1, v14, v6

    invoke-direct {v15, v2, v3, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 961
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v16, -0x3d4c0000    # -90.0f

    move/from16 v17, v16

    const/4 v4, 0x0

    :goto_2
    const/high16 v18, 0x43b40000    # 360.0f

    if-ge v4, v10, :cond_6

    .line 963
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, v12

    div-float/2addr v1, v2

    mul-float v18, v18, v1

    invoke-static {v1, v0}, Laurabuyfix/ChartRoll;->fractionAngle(FLjava/lang/Object;)F

    move-result v18

    .line 964
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    iget-boolean v2, v0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z

    if-eqz v2, :cond_3

    sget-object v2, Laurabuyfix/ReportUi$GenrePieView;->PAL_DARK:[I

    goto :goto_3

    :cond_3
    sget-object v2, Laurabuyfix/ReportUi$GenrePieView;->PAL_LIGHT:[I

    :goto_3
    sget-object v3, Laurabuyfix/ReportUi$GenrePieView;->PAL_LIGHT:[I

    array-length v3, v3

    rem-int v3, v4, v3

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x43b3f333    # 359.9f

    cmpl-float v1, v18, v1

    if-ltz v1, :cond_4

    .line 966
    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v14, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_4
    const v1, 0x3e4ccccd    # 0.2f

    cmpl-float v1, v18, v1

    if-lez v1, :cond_5

    const/16 v19, 0x1

    .line 968
    iget-object v3, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object v2, v15

    move-object/from16 v20, v3

    move/from16 v3, v17

    move/from16 v21, v4

    move/from16 v4, v18

    move/from16 v22, v5

    move/from16 v5, v19

    move/from16 v19, v6

    move-object/from16 v6, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_5
    :goto_4
    move/from16 v21, v4

    move/from16 v22, v5

    move/from16 v19, v6

    :goto_5
    add-float v17, v17, v18

    add-int/lit8 v4, v21, 0x1

    move/from16 v6, v19

    move/from16 v5, v22

    goto :goto_2

    :cond_6
    move/from16 v22, v5

    move/from16 v19, v6

    .line 973
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    iget-boolean v2, v0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z

    if-eqz v2, :cond_7

    const v2, -0xe3e3df

    goto :goto_6

    :cond_7
    const/4 v2, -0x1

    :goto_6
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 974
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 975
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    mul-float v2, v8, v13

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move/from16 v6, v16

    const/4 v5, 0x0

    :goto_7
    const/4 v1, 0x1

    if-ge v5, v10, :cond_9

    .line 978
    iget-object v2, v0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, v12

    div-float/2addr v2, v3

    invoke-static {v2, v0}, Laurabuyfix/ChartRoll;->fractionAngle(FLjava/lang/Object;)F

    move-result v16

    if-lez v5, :cond_8

    if-le v10, v1, :cond_8

    float-to-double v1, v6

    .line 980
    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 981
    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    move/from16 v20, v12

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v4, v11

    mul-float v4, v4, v19

    add-float/2addr v4, v3

    .line 982
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, v19

    add-float v11, v14, v1

    .line 983
    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v12, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v14

    move/from16 v21, v5

    move v5, v11

    move v11, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_8
    move/from16 v21, v5

    move v11, v6

    move/from16 v20, v12

    :goto_8
    add-float v6, v11, v16

    add-int/lit8 v5, v21, 0x1

    move/from16 v12, v20

    goto :goto_7

    .line 987
    :cond_9
    iget-object v2, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v8

    add-float v5, v22, v2

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v2, v8

    int-to-float v3, v10

    mul-float/2addr v3, v2

    div-float/2addr v3, v13

    sub-float/2addr v14, v3

    .line 992
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v5

    const/high16 v4, 0x42500000    # 52.0f

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v10, :cond_c

    int-to-float v6, v4

    mul-float/2addr v6, v2

    add-float/2addr v6, v14

    div-float v11, v2, v13

    add-float/2addr v6, v11

    .line 995
    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    iget-boolean v12, v0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z

    if-eqz v12, :cond_a

    sget-object v12, Laurabuyfix/ReportUi$GenrePieView;->PAL_DARK:[I

    goto :goto_a

    :cond_a
    sget-object v12, Laurabuyfix/ReportUi$GenrePieView;->PAL_LIGHT:[I

    :goto_a
    sget-object v15, Laurabuyfix/ReportUi$GenrePieView;->PAL_LIGHT:[I

    array-length v15, v15

    rem-int v15, v4, v15

    aget v12, v12, v15

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v11, 0x40a00000    # 5.0f

    mul-float/2addr v11, v8

    add-float v12, v5, v11

    .line 996
    iget-object v15, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v6, v11, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 998
    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 999
    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x41580000    # 13.5f

    mul-float/2addr v12, v9

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1000
    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    iget v12, v0, Laurabuyfix/ReportUi$GenrePieView;->textPri:I

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1001
    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->names:Ljava/util/ArrayList;

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1002
    :goto_b
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-le v12, v1, :cond_b

    iget-object v12, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    cmpl-float v12, v12, v3

    if-lez v12, :cond_b

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v1

    const/4 v15, 0x0

    invoke-virtual {v11, v15, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_b

    :cond_b
    const/4 v15, 0x0

    const/high16 v12, 0x41880000    # 17.0f

    mul-float/2addr v12, v8

    add-float/2addr v12, v5

    const v16, 0x4099999a    # 4.8f

    mul-float v16, v16, v9

    add-float v1, v6, v16

    .line 1003
    iget-object v13, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v12, v1, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1005
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1006
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    const/high16 v11, 0x41480000    # 12.5f

    mul-float/2addr v11, v9

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1007
    iget-object v1, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    iget v11, v0, Laurabuyfix/ReportUi$GenrePieView;->textSec:I

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1008
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v0}, Laurabuyfix/ChartRoll;->scaledIntObj(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, "%"

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1009
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$GenrePieView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    sub-float/2addr v11, v12

    const/high16 v12, 0x40900000    # 4.5f

    mul-float/2addr v12, v9

    add-float/2addr v6, v12

    iget-object v12, v0, Laurabuyfix/ReportUi$GenrePieView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v11, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x1

    const/high16 v13, 0x40000000    # 2.0f

    goto/16 :goto_9

    :cond_c
    return-void
.end method

.method setGenres(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 937
    iget-object v0, p0, Laurabuyfix/ReportUi$GenrePieView;->names:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 938
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 939
    iget-object v1, p0, Laurabuyfix/ReportUi$GenrePieView;->names:Ljava/util/ArrayList;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 940
    :try_start_0
    iget-object v1, p0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    iget-object v0, p0, Laurabuyfix/ReportUi$GenrePieView;->pcts:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 942
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportUi$GenrePieView;->invalidate()V

    return-void
.end method
