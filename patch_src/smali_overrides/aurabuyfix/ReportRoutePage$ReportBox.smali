.class final Laurabuyfix/ReportRoutePage$ReportBox;
.super Landroid/widget/FrameLayout;
.source "ReportRoutePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportRoutePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReportBox"
.end annotation


# instance fields
.field private final ctrl:Ljava/lang/Object;

.field private disposed:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 1

    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    .line 61
    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Laurabuyfix/ReportRoutePage$ReportBox;->disposed:Z

    if-eqz p1, :cond_1

    move-object v0, p1

    goto :goto_1

    .line 62
    :cond_1
    invoke-virtual {p0}, Laurabuyfix/ReportRoutePage$ReportBox;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 63
    :goto_1
    invoke-static {v0}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Laurabuyfix/AuraUiKit;->pageBg(Z)I

    move-result v0

    invoke-virtual {p0, v0}, Laurabuyfix/ReportRoutePage$ReportBox;->setBackgroundColor(I)V

    .line 65
    new-instance v0, Laurabuyfix/ReportRoutePage$ReportBox$1;

    invoke-direct {v0, p0, p2, p1}, Laurabuyfix/ReportRoutePage$ReportBox$1;-><init>(Laurabuyfix/ReportRoutePage$ReportBox;Ljava/lang/Object;Landroid/app/Activity;)V

    if-eqz p1, :cond_2

    goto :goto_2

    .line 73
    :cond_2
    invoke-virtual {p0}, Laurabuyfix/ReportRoutePage$ReportBox;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    :goto_2
    const/4 p2, 0x0

    invoke-static {p1, p2, v0}, Laurabuyfix/ReportUi;->createRouteController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V

    iput-object p1, p0, Laurabuyfix/ReportRoutePage$ReportBox;->ctrl:Ljava/lang/Object;

    .line 74
    invoke-static {p1}, Laurabuyfix/ReportUi;->inlineRoot(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 75
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p2, p2, Landroid/view/ViewGroup;

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 76
    :cond_3
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ReportRoutePage$ReportBox;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 80
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 81
    iget-boolean v0, p0, Laurabuyfix/ReportRoutePage$ReportBox;->disposed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 82
    iput-boolean v0, p0, Laurabuyfix/ReportRoutePage$ReportBox;->disposed:Z

    .line 83
    :try_start_0
    iget-object p0, p0, Laurabuyfix/ReportRoutePage$ReportBox;->ctrl:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/ReportUi;->disposeInlineController(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
