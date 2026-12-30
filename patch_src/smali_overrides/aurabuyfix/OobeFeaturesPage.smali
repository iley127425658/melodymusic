.class public final Laurabuyfix/OobeFeaturesPage;
.super Landroid/widget/FrameLayout;
.source "OobeFeaturesPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/OobeFeaturesPage$DeckLayout;,
        Laurabuyfix/OobeFeaturesPage$ContextHolder;
    }
.end annotation


# static fields
.field private static final ACCENTS:[I


# instance fields
.field private final mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;

.field private final mDotViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final mFlow:Laurabuyfix/OobeFlowView;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, -0x60f6

    const v1, -0x50ad22

    const v2, -0xff8e1d

    const v3, -0xcb38a7

    .line 23
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Laurabuyfix/OobeFeaturesPage;->ACCENTS:[I

    return-void
.end method

.method public constructor <init>(Laurabuyfix/OobeFlowView;)V
    .registers 11

    .line 29
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/OobeFeaturesPage;->mDotViews:Ljava/util/List;

    .line 30
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage;->mFlow:Laurabuyfix/OobeFlowView;

    .line 31
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->cleanBg()I

    move-result v0

    invoke-virtual {p0, v0}, Laurabuyfix/OobeFeaturesPage;->setBackgroundColor(I)V

    .line 32
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Laurabuyfix/OobeFeaturesPage$ContextHolder;->ch:Landroid/content/Context;

    .line 35
    const-string v0, "back"

    invoke-static {v0}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2, v1}, Laurabuyfix/OobeFlowView;->topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 36
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x30

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "features_title"

    invoke-static {v1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v6

    const/16 v7, 0x11

    invoke-static {v0, v1, v6, v7}, Laurabuyfix/OobeFlowView;->bigTitle(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 39
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 40
    const-string v6, "features_subtitle"

    invoke-static {v6}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41700000    # 15.0f

    .line 41
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 42
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 43
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 45
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 47
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 49
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 50
    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x42a40000    # 82.0f

    .line 52
    invoke-virtual {p1, v1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 53
    invoke-virtual {p0, v6, v0}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    new-instance v0, Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;-><init>(Landroid/content/Context;Laurabuyfix/OobeFlowView;)V

    iput-object v0, p0, Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    .line 57
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x43ba0000    # 372.0f

    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    invoke-direct {v1, v3, v2, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 58
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 59
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v2, 0x41400000    # 12.0f

    .line 60
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 61
    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 65
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    :goto_d8
    const/4 v2, 0x4

    if-ge v1, v2, :cond_11c

    .line 69
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance v5, Laurabuyfix/OobeFeaturesPage$1;

    invoke-direct {v5, p0, v1}, Laurabuyfix/OobeFeaturesPage$1;-><init>(Laurabuyfix/OobeFeaturesPage;I)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    sget v6, Laurabuyfix/OobeKit;->cardIndex:I

    const/high16 v8, 0x40e00000    # 7.0f

    if-ne v1, v6, :cond_f7

    const/high16 v6, 0x41b00000    # 22.0f

    goto :goto_f8

    :cond_f7
    move v6, v8

    :goto_f8
    invoke-virtual {p1, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v6

    invoke-virtual {p1, v8}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40800000    # 4.0f

    .line 74
    invoke-virtual {p1, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 75
    invoke-virtual {p1, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 76
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    iget-object v5, p0, Laurabuyfix/OobeFeaturesPage;->mDotViews:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_d8

    .line 79
    :cond_11c
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    invoke-direct {v1, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x433c0000    # 188.0f

    .line 80
    invoke-virtual {p1, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 81
    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 84
    const-string v1, "features_hint"

    invoke-static {v1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41480000    # 12.5f

    .line 85
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, 0x3f47ae14    # 0.78f

    .line 87
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 88
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 89
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x43100000    # 144.0f

    .line 90
    invoke-virtual {p1, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 91
    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "continue"

    invoke-static {v1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Laurabuyfix/OobeFeaturesPage$2;

    invoke-direct {v5, p0, p1}, Laurabuyfix/OobeFeaturesPage$2;-><init>(Laurabuyfix/OobeFeaturesPage;Laurabuyfix/OobeFlowView;)V

    invoke-static {v0, v1, v5}, Laurabuyfix/OobeFlowView;->pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;

    move-result-object v0

    .line 96
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 97
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 98
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v2, 0x42400000    # 48.0f

    .line 99
    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 100
    iget-object p1, v0, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    invoke-virtual {p0, p1, v1}, Laurabuyfix/OobeFeaturesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    iget-object p1, p0, Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-virtual {p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->onLayoutChanged()V

    .line 103
    iget-object p1, p0, Laurabuyfix/OobeFeaturesPage;->mFlow:Laurabuyfix/OobeFlowView;

    new-instance v0, Laurabuyfix/OobeFeaturesPage$3;

    invoke-direct {v0, p0}, Laurabuyfix/OobeFeaturesPage$3;-><init>(Laurabuyfix/OobeFeaturesPage;)V

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->post(Ljava/lang/Runnable;)Z

    .line 106
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage;->refreshDots()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobeFeaturesPage;)Laurabuyfix/OobeFeaturesPage$DeckLayout;
    .registers 1

    .line 22
    iget-object p0, p0, Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    return-object p0
.end method

.method static synthetic access$100()[I
    .registers 1

    .line 22
    sget-object v0, Laurabuyfix/OobeFeaturesPage;->ACCENTS:[I

    return-object v0
.end method

.method static synthetic access$300(Laurabuyfix/OobeFeaturesPage;)V
    .registers 1

    .line 22
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage;->refreshDots()V

    return-void
.end method

.method private refreshDots()V
    .registers 8

    .line 112
    sget-object v0, Laurabuyfix/OobeFeaturesPage;->ACCENTS:[I

    sget v1, Laurabuyfix/OobeKit;->cardIndex:I

    rem-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x4

    rem-int/lit8 v1, v1, 0x4

    aget v0, v0, v1

    const/4 v1, 0x0

    .line 113
    :goto_d
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage;->mDotViews:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5f

    .line 114
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage;->mDotViews:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 115
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x1

    .line 116
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 117
    sget v4, Laurabuyfix/OobeKit;->cardIndex:I

    if-ne v1, v4, :cond_2c

    move v4, v0

    goto :goto_33

    :cond_2c
    const v4, 0xffffff

    and-int/2addr v4, v0

    const/high16 v5, 0x55000000

    or-int/2addr v4, v5

    :goto_33
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 118
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 120
    iget-object v4, p0, Laurabuyfix/OobeFeaturesPage;->mFlow:Laurabuyfix/OobeFlowView;

    sget v5, Laurabuyfix/OobeKit;->cardIndex:I

    const/high16 v6, 0x40e00000    # 7.0f

    if-ne v1, v5, :cond_4a

    const/high16 v5, 0x41b00000    # 22.0f

    goto :goto_4b

    :cond_4a
    move v5, v6

    :goto_4b
    invoke-virtual {v4, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 121
    iget-object v4, p0, Laurabuyfix/OobeFeaturesPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v4, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 122
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_5f
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 436
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 437
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    :cond_a
    return-void
.end method
