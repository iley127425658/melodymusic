.class final Laurabuyfix/ReportUi$WordCloudView;
.super Landroid/view/View;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WordCloudView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportUi$WordCloudView$Placed;
    }
.end annotation


# static fields
.field private static final PAL_DARK:[I

.field private static final PAL_LIGHT:[I


# instance fields
.field private final dark:Z

.field private needLayout:Z

.field private final p:Landroid/graphics/Paint;

.field private final placed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/ReportUi$WordCloudView$Placed;",
            ">;"
        }
    .end annotation
.end field

.field private words:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$WordItem;",
            ">;"
        }
    .end annotation
.end field

.field private wordsSig:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x9

    new-array v1, v0, [I

    .line 1079
    fill-array-data v1, :array_0

    sput-object v1, Laurabuyfix/ReportUi$WordCloudView;->PAL_LIGHT:[I

    new-array v0, v0, [I

    .line 1082
    fill-array-data v0, :array_1

    sput-object v0, Laurabuyfix/ReportUi$WordCloudView;->PAL_DARK:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0xcb7d01
        -0xe0992f
        -0x9d5a01
        -0xd16837
        -0xb38448
        -0x764902
        -0xd05c62
        -0x1f75c4
        -0xa5947b
    .end array-data

    :array_1
    .array-data 4
        -0x9d5f01
        -0x764902
        -0xb17218
        -0x902c18
        -0x643b01
        -0xa13b40
        -0x805827
        -0xf4d92
        -0x564732
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 1087
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 1063
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    .line 1065
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    .line 1066
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    .line 1067
    iput-boolean v0, p0, Laurabuyfix/ReportUi$WordCloudView;->needLayout:Z

    const-wide/16 v0, 0x0

    .line 1068
    iput-wide v0, p0, Laurabuyfix/ReportUi$WordCloudView;->wordsSig:J

    .line 1088
    iput-boolean p2, p0, Laurabuyfix/ReportUi$WordCloudView;->dark:Z

    return-void
.end method

.method private computeLayout(II)V
    .locals 33

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 1101
    iget-object v3, v0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 1102
    iget-object v3, v0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_13

    if-lez v1, :cond_13

    if-gtz v2, :cond_0

    goto/16 :goto_11

    .line 1103
    :cond_0
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$WordCloudView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 1104
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$WordCloudView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 1106
    iget-object v5, v0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x1

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Laurabuyfix/ReportData$WordItem;

    iget v9, v8, Laurabuyfix/ReportData$WordItem;->weight:I

    if-le v9, v7, :cond_1

    iget v7, v8, Laurabuyfix/ReportData$WordItem;->weight:I

    goto :goto_0

    .line 1107
    :cond_2
    iget-boolean v5, v0, Laurabuyfix/ReportUi$WordCloudView;->dark:Z

    if-eqz v5, :cond_3

    sget-object v5, Laurabuyfix/ReportUi$WordCloudView;->PAL_DARK:[I

    goto :goto_1

    :cond_3
    sget-object v5, Laurabuyfix/ReportUi$WordCloudView;->PAL_LIGHT:[I

    :goto_1
    const/4 v9, 0x0

    .line 1109
    :goto_2
    iget-object v10, v0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_13

    .line 1110
    iget-object v10, v0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/ReportData$WordItem;

    .line 1111
    iget v11, v10, Laurabuyfix/ReportData$WordItem;->weight:I

    int-to-float v11, v11

    int-to-float v12, v7

    div-float/2addr v11, v12

    if-nez v9, :cond_4

    const/high16 v12, 0x42000000    # 32.0f

    goto :goto_3

    :cond_4
    float-to-double v12, v11

    .line 1112
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    const/high16 v13, 0x41840000    # 16.5f

    mul-float/2addr v12, v13

    const/high16 v13, 0x41580000    # 13.5f

    add-float/2addr v12, v13

    :goto_3
    const/4 v13, 0x3

    if-lt v9, v13, :cond_5

    .line 1113
    iget-object v13, v10, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    rem-int/lit8 v13, v13, 0x5

    if-nez v13, :cond_5

    const/4 v13, 0x1

    goto :goto_4

    :cond_5
    const/4 v13, 0x0

    .line 1114
    :goto_4
    iget-object v14, v10, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    array-length v15, v5

    rem-int/2addr v14, v15

    aget v14, v5, v14

    const/16 v15, 0x8

    if-lt v9, v15, :cond_7

    const v15, 0x3ee66666    # 0.45f

    cmpl-float v11, v11, v15

    if-lez v11, :cond_6

    goto :goto_5

    :cond_6
    const/4 v11, 0x0

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v11, 0x1

    :goto_6
    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_7
    const/4 v6, 0x4

    if-ge v15, v6, :cond_12

    if-nez v16, :cond_12

    .line 1119
    iget-object v6, v0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    mul-float v8, v12, v4

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1120
    iget-object v6, v0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    if-eqz v11, :cond_8

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_8

    :cond_8
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_8
    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1121
    iget-object v6, v0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    iget-object v8, v10, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    .line 1122
    iget-object v8, v0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    move/from16 v17, v4

    .line 1123
    iget v4, v8, Landroid/graphics/Paint$FontMetrics;->descent:F

    move-object/from16 v18, v5

    iget v5, v8, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v4, v5

    if-eqz v13, :cond_9

    move v5, v4

    goto :goto_9

    :cond_9
    move v5, v6

    :goto_9
    if-eqz v13, :cond_a

    move v4, v6

    :cond_a
    move/from16 v19, v7

    int-to-float v7, v1

    const/high16 v20, 0x40000000    # 2.0f

    div-float v21, v7, v20

    move/from16 v22, v9

    int-to-float v9, v2

    div-float v23, v9, v20

    move/from16 v25, v12

    move/from16 v24, v13

    int-to-double v12, v1

    move/from16 v26, v14

    move/from16 v27, v15

    int-to-double v14, v2

    .line 1128
    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x3f19999a    # 0.6f

    mul-float/2addr v12, v13

    const/4 v13, 0x0

    :goto_a
    const/16 v14, 0xc80

    if-ge v13, v14, :cond_10

    int-to-double v14, v13

    const-wide v28, 0x3fc3333333333333L    # 0.15

    mul-double v14, v14, v28

    const-wide v28, 0x4012666666666666L    # 4.6

    mul-double v28, v28, v14

    float-to-double v1, v3

    mul-double v1, v1, v28

    double-to-float v1, v1

    cmpl-float v2, v1, v12

    if-lez v2, :cond_b

    goto/16 :goto_e

    :cond_b
    move v2, v12

    move/from16 v28, v13

    .line 1135
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v1

    add-float v12, v21, v12

    .line 1136
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    mul-float/2addr v13, v1

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v13, v1

    add-float v13, v23, v13

    div-float v1, v5, v20

    sub-float v1, v12, v1

    div-float v14, v4, v20

    sub-float v14, v13, v14

    .line 1138
    new-instance v15, Landroid/graphics/RectF;

    const/high16 v29, 0x40600000    # 3.5f

    mul-float v29, v29, v3

    move/from16 v30, v2

    sub-float v2, v1, v29

    const v31, 0x3f99999a    # 1.2f

    mul-float v31, v31, v3

    move/from16 v32, v3

    sub-float v3, v14, v31

    add-float/2addr v1, v5

    add-float v1, v1, v29

    add-float/2addr v14, v4

    add-float v14, v14, v31

    invoke-direct {v15, v2, v3, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1139
    iget v1, v15, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_f

    iget v1, v15, Landroid/graphics/RectF;->top:F

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_f

    iget v1, v15, Landroid/graphics/RectF;->right:F

    cmpl-float v1, v1, v7

    if-gtz v1, :cond_f

    iget v1, v15, Landroid/graphics/RectF;->bottom:F

    cmpl-float v1, v1, v9

    if-lez v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    .line 1142
    :goto_b
    iget-object v2, v0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_e

    .line 1143
    iget-object v2, v0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ReportUi$WordCloudView$Placed;

    iget-object v2, v2, Laurabuyfix/ReportUi$WordCloudView$Placed;->box:Landroid/graphics/RectF;

    invoke-static {v2, v15}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-eqz v2, :cond_d

    const/4 v1, 0x1

    goto :goto_c

    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_e
    const/4 v1, 0x0

    :goto_c
    if-nez v1, :cond_f

    .line 1146
    new-instance v1, Laurabuyfix/ReportUi$WordCloudView$Placed;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Laurabuyfix/ReportUi$WordCloudView$Placed;-><init>(Laurabuyfix/ReportUi$1;)V

    .line 1147
    iget-object v2, v10, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    iput-object v2, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->text:Ljava/lang/String;

    .line 1148
    iget-object v2, v0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    iput v2, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->size:F

    move/from16 v2, v26

    .line 1149
    iput v2, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->color:I

    .line 1150
    iput-boolean v11, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->bold:Z

    move/from16 v3, v24

    .line 1151
    iput-boolean v3, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->vertical:Z

    .line 1152
    iput v12, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->cx:F

    div-float v6, v6, v20

    sub-float/2addr v12, v6

    .line 1153
    iput v12, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->x:F

    .line 1154
    iget v4, v8, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v5, v8, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v5

    div-float v4, v4, v20

    sub-float v4, v13, v4

    iput v4, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->y:F

    .line 1155
    iput v13, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->cy:F

    .line 1156
    iput-object v15, v1, Laurabuyfix/ReportUi$WordCloudView$Placed;->box:Landroid/graphics/RectF;

    .line 1157
    iget-object v4, v0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v16, 0x1

    goto :goto_f

    :cond_f
    :goto_d
    move/from16 v3, v24

    move/from16 v2, v26

    add-int/lit8 v13, v28, 0x1

    move/from16 v1, p1

    move/from16 v26, v2

    move/from16 v24, v3

    move/from16 v12, v30

    move/from16 v3, v32

    move/from16 v2, p2

    goto/16 :goto_a

    :cond_10
    :goto_e
    move/from16 v32, v3

    move/from16 v3, v24

    move/from16 v2, v26

    :goto_f
    if-nez v16, :cond_11

    const v1, 0x3f51eb85    # 0.82f

    mul-float v12, v25, v1

    goto :goto_10

    :cond_11
    move/from16 v12, v25

    :goto_10
    add-int/lit8 v15, v27, 0x1

    move/from16 v1, p1

    move v14, v2

    move v13, v3

    move/from16 v4, v17

    move-object/from16 v5, v18

    move/from16 v7, v19

    move/from16 v9, v22

    move/from16 v3, v32

    move/from16 v2, p2

    goto/16 :goto_7

    :cond_12
    move/from16 v32, v3

    move/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v7

    move/from16 v22, v9

    add-int/lit8 v9, v22, 0x1

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v4, v17

    move-object/from16 v5, v18

    move/from16 v7, v19

    move/from16 v3, v32

    goto/16 :goto_2

    :cond_13
    :goto_11
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 1172
    iget-boolean v0, p0, Laurabuyfix/ReportUi$WordCloudView;->needLayout:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Laurabuyfix/ReportUi$WordCloudView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/ReportUi$WordCloudView;->getHeight()I

    move-result v2

    invoke-direct {p0, v0, v2}, Laurabuyfix/ReportUi$WordCloudView;->computeLayout(II)V

    iput-boolean v1, p0, Laurabuyfix/ReportUi$WordCloudView;->needLayout:Z

    .line 1173
    :cond_0
    :goto_0
    iget-object v0, p0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 1174
    iget-object v0, p0, Laurabuyfix/ReportUi$WordCloudView;->placed:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/ReportUi$WordCloudView$Placed;

    .line 1175
    iget-object v2, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    iget v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->size:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1176
    iget-object v2, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->bold:Z

    if-eqz v3, :cond_1

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_1
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1177
    iget-object v2, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    iget v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->color:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1178
    iget-boolean v2, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->vertical:Z

    if-eqz v2, :cond_2

    .line 1179
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1180
    iget v2, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->cx:F

    iget v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->cy:F

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {p1, v4, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1181
    iget-object v2, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->text:Ljava/lang/String;

    iget v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->x:F

    iget v0, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->y:F

    iget-object v4, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1182
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    .line 1184
    :cond_2
    iget-object v2, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->text:Ljava/lang/String;

    iget v3, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->x:F

    iget v0, v0, Laurabuyfix/ReportUi$WordCloudView$Placed;->y:F

    iget-object v4, p0, Laurabuyfix/ReportUi$WordCloudView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    const/4 p1, 0x1

    .line 1168
    iput-boolean p1, p0, Laurabuyfix/ReportUi$WordCloudView;->needLayout:Z

    return-void
.end method

.method setWords(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$WordItem;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1092
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1093
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x0

    .line 1094
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x32

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_1

    const-wide/16 v3, 0x1f

    mul-long/2addr v0, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/ReportData$WordItem;

    iget-object v4, v4, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/ReportData$WordItem;

    iget v4, v4, Laurabuyfix/ReportData$WordItem;->weight:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1095
    :cond_1
    iput-object p1, p0, Laurabuyfix/ReportUi$WordCloudView;->words:Ljava/util/List;

    .line 1096
    iget-wide v2, p0, Laurabuyfix/ReportUi$WordCloudView;->wordsSig:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2

    iput-wide v0, p0, Laurabuyfix/ReportUi$WordCloudView;->wordsSig:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Laurabuyfix/ReportUi$WordCloudView;->needLayout:Z

    .line 1097
    :cond_2
    invoke-virtual {p0}, Laurabuyfix/ReportUi$WordCloudView;->invalidate()V

    return-void
.end method
