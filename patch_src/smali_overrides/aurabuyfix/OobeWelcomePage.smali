.class public final Laurabuyfix/OobeWelcomePage;
.super Landroid/widget/FrameLayout;
.source "OobeWelcomePage.java"


# direct methods
.method public constructor <init>(Laurabuyfix/OobeFlowView;)V
    .registers 11

    .line 12
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 13
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->cleanBg()I

    move-result v0

    invoke-virtual {p0, v0}, Laurabuyfix/OobeWelcomePage;->setBackgroundColor(I)V

    .line 14
    invoke-virtual {p0}, Laurabuyfix/OobeWelcomePage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 15
    invoke-virtual {p0}, Laurabuyfix/OobeWelcomePage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 17
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 18
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800003

    .line 19
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41c00000    # 24.0f

    .line 20
    invoke-virtual {p1, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    .line 21
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 23
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v0, v0

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v0, v5

    float-to-int v0, v0

    invoke-direct {v4, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 24
    new-instance v0, Landroid/view/View;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 27
    const-string v2, "welcome_title"

    invoke-static {v2}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x42080000    # 34.0f

    .line 28
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 29
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 30
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 34
    const-string v4, "brand"

    invoke-static {v4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x42300000    # 44.0f

    .line 35
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 36
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 37
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->accent()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40000000    # 2.0f

    .line 39
    invoke-virtual {p1, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 40
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 43
    const-string v6, "welcome_tagline"

    invoke-static {v6}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41a80000    # 21.0f

    .line 44
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 45
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 47
    invoke-virtual {p1, v8}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 48
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v8, 0x800033

    invoke-direct {v6, v7, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v1, v6}, Laurabuyfix/OobeWelcomePage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v6, "continue"

    invoke-static {v6}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Laurabuyfix/OobeWelcomePage$1;

    invoke-direct {v8, p0, p1}, Laurabuyfix/OobeWelcomePage$1;-><init>(Laurabuyfix/OobeWelcomePage;Laurabuyfix/OobeFlowView;)V

    invoke-static {v1, v6, v8}, Laurabuyfix/OobeFlowView;->pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;

    move-result-object v1

    .line 57
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v8, 0x51

    invoke-direct {v6, v7, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 58
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 59
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v3, 0x42600000    # 56.0f

    .line 60
    invoke-virtual {p1, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 61
    iget-object v3, v1, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v6}, Laurabuyfix/OobeWelcomePage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v5, 0x28

    const/high16 v3, 0x41400000    # 12.0f

    .line 63
    invoke-virtual {p1, v0, v5, v6, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    const-wide/16 v5, 0x6e

    .line 64
    invoke-virtual {p1, v2, v5, v6, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    const-wide/16 v5, 0xb4

    .line 65
    invoke-virtual {p1, v4, v5, v6, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    .line 66
    iget-object v0, v1, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    const-wide/16 v1, 0x104

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p1, v0, v1, v2, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    return-void
.end method
