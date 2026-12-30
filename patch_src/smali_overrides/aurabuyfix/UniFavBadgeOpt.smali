.class public final Laurabuyfix/UniFavBadgeOpt;
.super Ljava/lang/Object;
.source "UniFavBadgeOpt.java"


# static fields
.field private static final C_BADGE4:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static final L_KG:Ljava/lang/String; = "\u9177\u72d7"

.field private static final L_NE:Ljava/lang/String; = "\u7f51\u6613\u4e91"

.field private static final L_QQ:Ljava/lang/String; = "QQ\u97f3\u4e50"

.field private static final M_CREF_F1:Ljava/lang/reflect/Method;

.field private static final M_DW_METHOD:Ljava/lang/reflect/Method;

.field private static final M_PLATFORM:Ljava/lang/reflect/Method;

.field private static final sBg:Landroid/graphics/Paint;

.field private static final sDot:Landroid/graphics/Paint;

.field private static final sFm:Landroid/graphics/Paint$FontMetrics;

.field private static sLastDensity:F

.field private static final sMod:[Ljava/lang/Object;

.field private static volatile sNativeMethod:Ljava/lang/reflect/Method;

.field private static final sOut:[Ljava/lang/Object;

.field private static final sRect:Landroid/graphics/RectF;

.field private static final sText:Landroid/graphics/Paint;

.field private static sTwKg:F

.field private static sTwNe:F

.field private static sTwQq:F


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x3

    .line 27
    new-array v1, v0, [Ljava/lang/Object;

    sput-object v1, Laurabuyfix/UniFavBadgeOpt;->sMod:[Ljava/lang/Object;

    .line 28
    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sOut:[Ljava/lang/Object;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sText:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sBg:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sDot:Landroid/graphics/Paint;

    .line 33
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sRect:Landroid/graphics/RectF;

    .line 34
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->sFm:Landroid/graphics/Paint$FontMetrics;

    const/high16 v0, -0x40800000    # -1.0f

    .line 36
    sput v0, Laurabuyfix/UniFavBadgeOpt;->sLastDensity:F

    const/4 v0, 0x0

    .line 45
    :try_start_0
    const-string v2, "aurabuyfix.UniFav"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 46
    const-string v3, "platformOfKey"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 47
    :try_start_1
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 48
    const-string v4, "aurabuyfix.UniFav$4"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 49
    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 50
    :try_start_2
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 51
    const-string v5, "aurabuyfix.CRef"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 52
    const-string v6, "aurabuyfix.CRef$Cb1"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 53
    const-string v7, "f1"

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 54
    :try_start_3
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 55
    const-string v6, "dwMethod"

    invoke-virtual {v2, v6, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v2

    move-object v8, v2

    move-object v2, v0

    move-object v0, v3

    move-object v3, v8

    goto :goto_2

    :catchall_1
    move-exception v2

    move-object v5, v0

    goto :goto_0

    :catchall_2
    move-exception v2

    move-object v4, v0

    move-object v5, v4

    :goto_0
    move-object v0, v3

    goto :goto_1

    :catchall_3
    move-exception v2

    move-object v4, v0

    move-object v5, v4

    :goto_1
    move-object v3, v2

    move-object v2, v5

    .line 58
    :goto_2
    const-string v6, "UniFav"

    const-string v7, "badge opt init fallback"

    invoke-static {v6, v7, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v3, v0

    move-object v0, v2

    .line 60
    :goto_3
    sput-object v3, Laurabuyfix/UniFavBadgeOpt;->M_PLATFORM:Ljava/lang/reflect/Method;

    .line 61
    sput-object v4, Laurabuyfix/UniFavBadgeOpt;->C_BADGE4:Ljava/lang/reflect/Constructor;

    .line 62
    sput-object v5, Laurabuyfix/UniFavBadgeOpt;->M_CREF_F1:Ljava/lang/reflect/Method;

    .line 63
    sput-object v0, Laurabuyfix/UniFavBadgeOpt;->M_DW_METHOD:Ljava/lang/reflect/Method;

    .line 65
    sget-object v0, Laurabuyfix/UniFavBadgeOpt;->sText:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 67
    sget-object v0, Laurabuyfix/UniFavBadgeOpt;->sBg:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 73
    :try_start_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 74
    check-cast p1, Ljava/lang/String;

    goto :goto_0

    .line 76
    :cond_0
    const-string v0, "a"

    invoke-static {p1, v0}, Laurabuyfix/UniFavPerf;->fieldGet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 77
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 79
    :goto_0
    sget-object v0, Laurabuyfix/UniFavBadgeOpt;->M_PLATFORM:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_9

    if-nez p0, :cond_3

    goto :goto_3

    .line 82
    :cond_3
    const-string v0, "qq"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    goto :goto_2

    :cond_4
    const-string v0, "netease"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    const-string v0, "kugou"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x2

    goto :goto_2

    :cond_6
    const/4 v0, -0x1

    :goto_2
    if-ltz v0, :cond_7

    .line 83
    sget-object v2, Laurabuyfix/UniFavBadgeOpt;->sMod:[Ljava/lang/Object;

    aget-object v2, v2, v0

    if-ne v2, p0, :cond_7

    sget-object v2, Laurabuyfix/UniFavBadgeOpt;->sOut:[Ljava/lang/Object;

    aget-object v2, v2, v0

    if-eqz v2, :cond_7

    return-object v2

    .line 86
    :cond_7
    sget-object v2, Laurabuyfix/UniFavBadgeOpt;->C_BADGE4:Ljava/lang/reflect/Constructor;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 87
    sget-object v2, Laurabuyfix/UniFavBadgeOpt;->M_CREF_F1:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 88
    sget-object v2, Laurabuyfix/UniFavBadgeOpt;->M_DW_METHOD:Ljava/lang/reflect/Method;

    invoke-virtual {v2, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    .line 89
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    if-ltz v0, :cond_8

    .line 91
    sget-object v1, Laurabuyfix/UniFavBadgeOpt;->sMod:[Ljava/lang/Object;

    aput-object p0, v1, v0

    .line 92
    sget-object v1, Laurabuyfix/UniFavBadgeOpt;->sOut:[Ljava/lang/Object;

    aput-object p1, v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    return-object p1

    :cond_9
    :goto_3
    return-object p0

    :catchall_0
    move-exception p1

    .line 96
    const-string v0, "UniFav"

    const-string v1, "badgeModifier fallback to original modifier"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method

.method public static drawBadge(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 10

    .line 103
    const-string v0, "a"

    if-nez p0, :cond_0

    return-void

    .line 104
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 105
    const-string v2, "b"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 106
    invoke-static {v1, v0, v3}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 107
    const-string v5, "D0"

    invoke-static {v1, v5, v3}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 109
    move-object v5, v3

    check-cast v5, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    const/16 v2, 0x20

    shr-long v7, v5, v2

    long-to-int v2, v7

    .line 110
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    long-to-int v5, v5

    .line 111
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 112
    move-object v6, v3

    check-cast v6, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 113
    move-object v6, v3

    check-cast v6, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    .line 115
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v6, "L"

    invoke-static {v1, v6, v3}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 116
    move-object v6, v3

    check-cast v6, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 119
    :cond_2
    sget-object v1, Laurabuyfix/UniFavBadgeOpt;->sNativeMethod:Ljava/lang/reflect/Method;

    if-nez v1, :cond_3

    .line 121
    const-string v1, "z7"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v6, "rj0"

    .line 122
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    .line 121
    invoke-static {v1, v0, v6}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 123
    sput-object v1, Laurabuyfix/UniFavBadgeOpt;->sNativeMethod:Ljava/lang/reflect/Method;

    .line 125
    :cond_3
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 126
    instance-of v0, p0, Landroid/graphics/Canvas;

    if-eqz v0, :cond_4

    move-object v3, p0

    check-cast v3, Landroid/graphics/Canvas;

    :cond_4
    if-eqz v3, :cond_d

    const/4 p0, 0x0

    cmpg-float v0, v2, p0

    if-lez v0, :cond_d

    cmpg-float v0, v5, p0

    if-lez v0, :cond_d

    cmpg-float p0, v4, p0

    if-gtz p0, :cond_5

    goto/16 :goto_3

    .line 129
    :cond_5
    const-string p0, "qq"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 130
    const-string v0, "netease"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    const-string v0, "\u7f51\u6613\u4e91"

    const-string v1, "\u9177\u72d7"

    const-string v2, "QQ\u97f3\u4e50"

    if-eqz p0, :cond_6

    move-object v6, v2

    goto :goto_0

    :cond_6
    if-eqz p1, :cond_7

    move-object v6, v0

    goto :goto_0

    :cond_7
    move-object v6, v1

    :goto_0
    if-eqz p0, :cond_8

    const v7, -0xc02968

    goto :goto_1

    :cond_8
    if-eqz p1, :cond_9

    const v7, -0x907e

    goto :goto_1

    :cond_9
    const v7, -0xaa4f01

    .line 134
    :goto_1
    :try_start_1
    sget v8, Laurabuyfix/UniFavBadgeOpt;->sLastDensity:F

    cmpl-float v8, v4, v8

    if-eqz v8, :cond_a

    .line 135
    sget-object v8, Laurabuyfix/UniFavBadgeOpt;->sText:Landroid/graphics/Paint;

    const/high16 v9, 0x41000000    # 8.0f

    mul-float/2addr v9, v4

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 136
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sput v2, Laurabuyfix/UniFavBadgeOpt;->sTwQq:F

    .line 137
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    sput v0, Laurabuyfix/UniFavBadgeOpt;->sTwNe:F

    .line 138
    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    sput v0, Laurabuyfix/UniFavBadgeOpt;->sTwKg:F

    .line 139
    sput v4, Laurabuyfix/UniFavBadgeOpt;->sLastDensity:F

    :cond_a
    if-eqz p0, :cond_b

    .line 141
    sget p0, Laurabuyfix/UniFavBadgeOpt;->sTwQq:F

    goto :goto_2

    :cond_b
    if-eqz p1, :cond_c

    sget p0, Laurabuyfix/UniFavBadgeOpt;->sTwNe:F

    goto :goto_2

    :cond_c
    sget p0, Laurabuyfix/UniFavBadgeOpt;->sTwKg:F

    :goto_2
    const/high16 p1, 0x40900000    # 4.5f

    mul-float/2addr p1, v4

    const/high16 v0, 0x41700000    # 15.0f

    mul-float/2addr v0, v4

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v4

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, v4

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v4, v8

    add-float v8, p1, v2

    add-float/2addr v8, v4

    add-float/2addr v8, p0

    add-float/2addr v8, p1

    .line 144
    sget-object p0, Laurabuyfix/UniFavBadgeOpt;->sRect:Landroid/graphics/RectF;

    sub-float/2addr v5, v1

    sub-float v9, v5, v0

    add-float/2addr v8, v1

    invoke-virtual {p0, v1, v9, v8, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 147
    sget-object v5, Laurabuyfix/UniFavBadgeOpt;->sBg:Landroid/graphics/Paint;

    invoke-virtual {v3, p0, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 149
    sget-object v0, Laurabuyfix/UniFavBadgeOpt;->sDot:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    iget v5, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, p1

    div-float v7, v2, v1

    add-float/2addr v5, v7

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    invoke-virtual {v3, v5, v8, v7, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 152
    sget-object v0, Laurabuyfix/UniFavBadgeOpt;->sText:Landroid/graphics/Paint;

    sget-object v5, Laurabuyfix/UniFavBadgeOpt;->sFm:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 153
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    iget v8, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v8, v5

    div-float/2addr v8, v1

    sub-float/2addr v7, v8

    .line 154
    iget p0, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr p0, p1

    add-float/2addr p0, v2

    add-float/2addr p0, v4

    invoke-virtual {v3, v6, p0, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :catchall_0
    :cond_d
    :goto_3
    return-void
.end method
