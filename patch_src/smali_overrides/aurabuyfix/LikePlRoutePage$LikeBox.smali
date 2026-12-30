.class final Laurabuyfix/LikePlRoutePage$LikeBox;
.super Landroid/widget/FrameLayout;
.source "LikePlRoutePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/LikePlRoutePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LikeBox"
.end annotation


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 2

    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    move-object v0, p1

    goto :goto_1

    .line 59
    :cond_1
    invoke-virtual {p0}, Laurabuyfix/LikePlRoutePage$LikeBox;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 60
    :goto_1
    invoke-static {v0}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, -0xf1f0ed

    goto :goto_2

    :cond_2
    const v1, -0xa0908

    .line 61
    :goto_2
    invoke-virtual {p0, v1}, Laurabuyfix/LikePlRoutePage$LikeBox;->setBackgroundColor(I)V

    .line 63
    new-instance v1, Laurabuyfix/LikePlRoutePage$LikeBox$1;

    invoke-direct {v1, p0, p2, p1}, Laurabuyfix/LikePlRoutePage$LikeBox$1;-><init>(Laurabuyfix/LikePlRoutePage$LikeBox;Ljava/lang/Object;Landroid/app/Activity;)V

    .line 71
    new-instance p1, Laurabuyfix/LikePlView;

    invoke-direct {p1, v0, v1}, Laurabuyfix/LikePlView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 72
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Laurabuyfix/LikePlRoutePage$LikeBox;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 76
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    const/4 p0, 0x1

    .line 77
    invoke-static {p0}, Laurabuyfix/Bridge;->setLikePlPageActive(Z)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-static {v0}, Laurabuyfix/Bridge;->setLikePlPageActive(Z)V

    .line 82
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 0

    .line 86
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 87
    invoke-static {p0}, Laurabuyfix/Bridge;->setLikePlPageActive(Z)V

    :cond_0
    return-void
.end method
