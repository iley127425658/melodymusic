.class final Laurabuyfix/BuyOverlay$BuyBackCallback;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BuyBackCallback"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 855
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/BuyOverlay$1;)V
    .locals 0

    .line 855
    invoke-direct {p0}, Laurabuyfix/BuyOverlay$BuyBackCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackCancelled()V
    .locals 3

    .line 903
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2600()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    .line 904
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2602(Z)Z

    .line 905
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3300()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 906
    invoke-static {v1}, Laurabuyfix/BuyOverlay;->access$3602(F)F

    const v0, 0x3f6147ae    # 0.88f

    .line 907
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$3702(F)F

    .line 908
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3400()F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v0, v1, v2}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float/2addr v1, v0

    mul-float/2addr v1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    const/high16 v2, 0x44e10000    # 1800.0f

    .line 909
    invoke-static {v1, v0, v2}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result v0

    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$3802(F)F

    .line 910
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3000()F

    move-result v0

    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$3502(F)F

    const/4 v0, 0x1

    .line 911
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2402(Z)Z

    .line 912
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2502(Z)Z

    goto :goto_0

    .line 914
    :cond_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result v0

    invoke-static {v0, v1, p0}, Laurabuyfix/BuyOverlay;->access$3900(FFZ)V

    .line 916
    :goto_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$4000()V

    :cond_2
    :goto_1
    return-void
.end method

.method public onBackInvoked()V
    .locals 1

    .line 920
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 921
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2600()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3000()F

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    .line 922
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2602(Z)Z

    .line 923
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$4100(F)V

    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
    .locals 4

    .line 874
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 875
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2000()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 876
    :cond_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2600()Z

    move-result v0

    if-nez v0, :cond_2

    .line 877
    invoke-virtual {p0, p1}, Laurabuyfix/BuyOverlay$BuyBackCallback;->onBackStarted(Landroid/window/BackEvent;)V

    .line 878
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2600()Z

    move-result p0

    if-nez p0, :cond_2

    return-void

    .line 880
    :cond_2
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result p0

    const/4 p1, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, p1, v0}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result p0

    .line 881
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3200()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p0, v1

    invoke-static {p0, p1, v0}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result p0

    .line 883
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3300()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 885
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3400()F

    move-result p1

    invoke-static {p1, v2, v0}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result p1

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr p1, v1

    mul-float/2addr p0, p1

    sub-float/2addr v0, p0

    .line 886
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2700()F

    move-result p0

    mul-float/2addr v0, p0

    goto :goto_0

    :cond_3
    const p1, 0x3f59999a    # 0.85f

    mul-float/2addr p0, p1

    sub-float/2addr v0, p0

    .line 890
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p0

    .line 891
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3100()J

    move-result-wide v1

    sub-long v1, p0, v1

    long-to-float v1, v1

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v2

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_4

    .line 893
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2900()F

    move-result v2

    sub-float v2, v0, v2

    div-float/2addr v2, v1

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v1

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3000()F

    move-result v1

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    const/high16 v1, -0x3fc00000    # -3.0f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v2, v1, v3}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result v1

    invoke-static {v1}, Laurabuyfix/BuyOverlay;->access$3002(F)F

    .line 895
    :cond_4
    invoke-static {p0, p1}, Laurabuyfix/BuyOverlay;->access$3102(J)J

    .line 896
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$2902(F)F

    .line 897
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$1502(F)F

    .line 898
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$3000()F

    move-result p0

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$3502(F)F

    .line 899
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
    .locals 1

    .line 857
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 858
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2000()Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    .line 859
    :cond_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2100()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 860
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2200()V

    .line 862
    :cond_2
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2300()V

    const/4 p0, 0x0

    .line 863
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$1402(Z)Z

    .line 864
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2402(Z)Z

    .line 865
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2502(Z)Z

    const/4 p0, 0x1

    .line 866
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2602(Z)Z

    .line 867
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result p0

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2702(F)F

    .line 868
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$2700()F

    move-result p0

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$2902(F)F

    .line 869
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$3002(F)F

    .line 870
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p0

    invoke-static {p0, p1}, Laurabuyfix/BuyOverlay;->access$3102(J)J

    return-void
.end method
