.class final Laurabuyfix/BuyOverlay$7;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 949
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 10

    const/4 v0, 0x0

    .line 951
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$4202(Z)Z

    .line 952
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result v1

    if-nez v1, :cond_0

    .line 953
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2402(Z)Z

    .line 954
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2502(Z)Z

    return-void

    .line 958
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4300()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 959
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4300()J

    move-result-wide v1

    sub-long v1, p1, v1

    long-to-float v1, v1

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v2

    goto :goto_0

    :cond_1
    const v1, 0x3c888889

    .line 961
    :goto_0
    invoke-static {p1, p2}, Laurabuyfix/BuyOverlay;->access$4302(J)J

    const/4 p1, 0x0

    cmpg-float p2, v1, p1

    if-gez p2, :cond_2

    move v1, p1

    :cond_2
    const p2, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v1, p2

    if-lez v2, :cond_3

    move v1, p2

    .line 967
    :cond_3
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2400()Z

    move-result p2

    const/4 v2, 0x1

    if-eqz p2, :cond_9

    .line 968
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3800()F

    move-result p2

    const/high16 v3, 0x40000000    # 2.0f

    .line 969
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3700()F

    move-result v4

    mul-float/2addr v4, v3

    float-to-double v5, p2

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v3, v5

    mul-float/2addr v4, v3

    const v3, 0x3983126f    # 2.5E-4f

    div-float v3, v1, v3

    float-to-double v5, v3

    .line 970
    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v3, v5

    if-ge v3, v2, :cond_4

    move v3, v2

    :cond_4
    const/16 v5, 0xf0

    if-le v3, v5, :cond_5

    move v3, v5

    :cond_5
    int-to-float v5, v3

    div-float/2addr v1, v5

    .line 974
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result v5

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3500()F

    move-result v6

    move v7, v0

    :goto_1
    if-ge v7, v3, :cond_6

    neg-float v8, p2

    .line 976
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3600()F

    move-result v9

    sub-float v9, v5, v9

    mul-float/2addr v8, v9

    mul-float v9, v4, v6

    sub-float/2addr v8, v9

    mul-float/2addr v8, v1

    add-float/2addr v6, v8

    mul-float v8, v6, v1

    add-float/2addr v5, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 980
    :cond_6
    invoke-static {v5}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    .line 981
    invoke-static {v6}, Laurabuyfix/BuyOverlay;->access$3502(F)F

    .line 983
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1400()Z

    move-result p2

    if-eqz p2, :cond_7

    .line 985
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result p2

    const v0, 0x3b656042    # 0.0035f

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_8

    .line 986
    invoke-static {p1}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    .line 987
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    .line 988
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4400()V

    return-void

    .line 993
    :cond_7
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3600()F

    move-result p2

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result v1

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v1, 0x3a1d4952    # 6.0E-4f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_8

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3500()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v1, 0x3cf5c28f    # 0.03f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_8

    .line 994
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3600()F

    move-result p2

    invoke-static {p2}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    .line 995
    invoke-static {p1}, Laurabuyfix/BuyOverlay;->access$3502(F)F

    .line 996
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2402(Z)Z

    goto :goto_2

    :cond_8
    move v0, v2

    .line 1001
    :goto_2
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    goto :goto_4

    .line 1002
    :cond_9
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2500()Z

    move-result p2

    if-eqz p2, :cond_d

    .line 1003
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4500()F

    move-result p2

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v3

    add-float/2addr p2, v1

    invoke-static {p2}, Laurabuyfix/BuyOverlay;->access$4502(F)F

    .line 1004
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4600()F

    move-result p2

    cmpl-float p2, p2, p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-lez p2, :cond_a

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4500()F

    move-result p2

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4600()F

    move-result v3

    div-float/2addr p2, v3

    invoke-static {p2, p1, v1}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result p1

    goto :goto_3

    :cond_a
    move p1, v1

    .line 1005
    :goto_3
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4700()Landroid/view/animation/PathInterpolator;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result p2

    .line 1006
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4800()F

    move-result v3

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4900()F

    move-result v4

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4800()F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    invoke-static {v3}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_c

    .line 1008
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4900()F

    move-result p0

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    .line 1009
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2502(Z)Z

    .line 1010
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    .line 1011
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1400()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 1012
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4400()V

    :cond_b
    return-void

    .line 1016
    :cond_c
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    move v0, v2

    :cond_d
    :goto_4
    if-eqz v0, :cond_e

    .line 1020
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1021
    invoke-static {v2}, Laurabuyfix/BuyOverlay;->access$4202(Z)Z

    .line 1022
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_e
    return-void
.end method
