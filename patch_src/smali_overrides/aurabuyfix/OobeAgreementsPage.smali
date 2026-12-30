.class public final Laurabuyfix/OobeAgreementsPage;
.super Landroid/widget/FrameLayout;
.source "OobeAgreementsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/OobeAgreementsPage$CheckCircle;
    }
.end annotation


# instance fields
.field private mChecked:Z

.field private final mFlow:Laurabuyfix/OobeFlowView;


# direct methods
.method public constructor <init>(Laurabuyfix/OobeFlowView;Z)V
    .registers 4

    .line 22
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 23
    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    .line 24
    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->pageBg()I

    move-result p1

    invoke-virtual {p0, p1}, Laurabuyfix/OobeAgreementsPage;->setBackgroundColor(I)V

    if-eqz p2, :cond_16

    .line 26
    invoke-direct {p0}, Laurabuyfix/OobeAgreementsPage;->buildLegalBody()V

    goto :goto_19

    .line 28
    :cond_16
    invoke-direct {p0}, Laurabuyfix/OobeAgreementsPage;->buildAgreements()V

    :goto_19
    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobeAgreementsPage;)Laurabuyfix/OobeFlowView;
    .registers 1

    .line 17
    iget-object p0, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    return-object p0
.end method

.method static synthetic access$100(Laurabuyfix/OobeAgreementsPage;)Z
    .registers 1

    .line 17
    iget-boolean p0, p0, Laurabuyfix/OobeAgreementsPage;->mChecked:Z

    return p0
.end method

.method static synthetic access$102(Laurabuyfix/OobeAgreementsPage;Z)Z
    .registers 2

    .line 17
    iput-boolean p1, p0, Laurabuyfix/OobeAgreementsPage;->mChecked:Z

    return p1
.end method

.method private buildAgreements()V
    .registers 22

    move-object/from16 v0, p0

    .line 33
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 34
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 35
    iget-object v3, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3}, Laurabuyfix/OobeFlowView;->pageBg()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 36
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Laurabuyfix/OobeAgreementsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    iget-object v3, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const-string v5, "back"

    invoke-static {v5}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v2, v6}, Laurabuyfix/OobeFlowView;->topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    iget-object v3, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v3, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    .line 45
    new-instance v7, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 46
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 47
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    iget-object v10, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v10, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v10

    invoke-virtual {v9, v3, v8, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v10, "agreements_title"

    invoke-static {v10}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v12}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v12

    const v13, 0x800003

    invoke-static {v7, v10, v12, v13}, Laurabuyfix/OobeFlowView;->bigTitle(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v7

    .line 54
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 55
    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v12, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 56
    iget-object v5, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v5, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 57
    invoke-virtual {v9, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    iget-object v5, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v5}, Laurabuyfix/OobeFlowView;->groupCard()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 60
    const-string v7, "user_agreement"

    invoke-static {v7}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "disclaimer"

    invoke-static {v10}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v13, "privacy"

    invoke-static {v13}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    filled-new-array {v7, v10, v13}, [Ljava/lang/String;

    move-result-object v7

    move v10, v8

    :goto_c3
    const/4 v13, 0x3

    if-ge v10, v13, :cond_eb

    .line 63
    iget-object v14, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    aget-object v15, v7, v10

    new-instance v13, Laurabuyfix/OobeAgreementsPage$1;

    invoke-direct {v13, v0, v10}, Laurabuyfix/OobeAgreementsPage$1;-><init>(Laurabuyfix/OobeAgreementsPage;I)V

    const/4 v11, 0x2

    if-ge v10, v11, :cond_d5

    move/from16 v20, v2

    goto :goto_d7

    :cond_d5
    move/from16 v20, v8

    :goto_d7
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    move-object/from16 v19, v13

    invoke-virtual/range {v14 .. v20}, Laurabuyfix/OobeFlowView;->settingRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v10, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_c3

    .line 70
    :cond_eb
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    iget-object v9, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v9}, Laurabuyfix/OobeFlowView;->pageBg()I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 76
    iget-object v9, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v9, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iget-object v10, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x42080000    # 34.0f

    invoke-virtual {v10, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v10

    invoke-virtual {v7, v3, v9, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    sget-boolean v1, Laurabuyfix/OobeKit;->agreed:Z

    iput-boolean v1, v0, Laurabuyfix/OobeAgreementsPage;->mChecked:Z

    .line 80
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x30

    .line 82
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 83
    iget-object v3, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iget-object v9, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v9, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iget-object v11, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v11, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v11

    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v12, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v12

    invoke-virtual {v1, v3, v9, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 84
    new-instance v3, Laurabuyfix/OobeAgreementsPage$CheckCircle;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-boolean v11, v0, Laurabuyfix/OobeAgreementsPage;->mChecked:Z

    invoke-direct {v3, v9, v11}, Laurabuyfix/OobeAgreementsPage$CheckCircle;-><init>(Landroid/content/Context;Z)V

    .line 85
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 86
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-virtual {v12, v13}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v12

    iget-object v14, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v14, v13}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v13

    const/16 v14, 0x11

    invoke-direct {v11, v12, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v3, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v13, 0x42000000    # 32.0f

    invoke-virtual {v12, v13}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v12

    iget-object v14, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v14, v13}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v9, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    const-string v11, "agreement_checkbox"

    invoke-static {v11}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41580000    # 13.5f

    .line 91
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    iget-object v11, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v11}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object v11, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v12, 0x40000000    # 2.0f

    invoke-virtual {v11, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v11

    int-to-float v11, v11

    const v13, 0x3f8f5c29    # 1.12f

    invoke-virtual {v9, v11, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 94
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v8, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 95
    iget-object v13, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v13, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 96
    iget-object v12, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v12, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v10

    iput v10, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 97
    invoke-virtual {v1, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v9

    const-string v10, "continue"

    invoke-static {v10}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Laurabuyfix/OobeAgreementsPage$2;

    invoke-direct {v11, v0}, Laurabuyfix/OobeAgreementsPage$2;-><init>(Laurabuyfix/OobeAgreementsPage;)V

    invoke-static {v9, v10, v11}, Laurabuyfix/OobeFlowView;->pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;

    move-result-object v9

    .line 106
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 107
    iget-object v4, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v4, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 108
    iget-object v4, v9, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    invoke-virtual {v7, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-array v2, v2, [Ljava/lang/Runnable;

    .line 111
    new-instance v4, Laurabuyfix/OobeAgreementsPage$3;

    invoke-direct {v4, v0, v3, v9}, Laurabuyfix/OobeAgreementsPage$3;-><init>(Laurabuyfix/OobeAgreementsPage;Laurabuyfix/OobeAgreementsPage$CheckCircle;Laurabuyfix/OobeFlowView$ButtonViewHolder;)V

    aput-object v4, v2, v8

    .line 118
    aget-object v4, v2, v8

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    .line 120
    new-instance v4, Laurabuyfix/OobeAgreementsPage$4;

    invoke-direct {v4, v0, v2}, Laurabuyfix/OobeAgreementsPage$4;-><init>(Laurabuyfix/OobeAgreementsPage;[Ljava/lang/Runnable;)V

    .line 126
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    invoke-virtual {v3, v4}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v1, v0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const-wide/16 v2, 0x14

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v1, v5, v2, v3, v4}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    return-void
.end method

.method private buildLegalBody()V
    .registers 13

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 134
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    iget-object v2, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v2}, Laurabuyfix/OobeFlowView;->cleanBg()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 136
    sget v2, Laurabuyfix/OobeKit;->legalDoc:I

    if-nez v2, :cond_1d

    const-string v2, "user_agreement"

    goto :goto_26

    :cond_1d
    sget v2, Laurabuyfix/OobeKit;->legalDoc:I

    if-ne v2, v1, :cond_24

    const-string v2, "disclaimer"

    goto :goto_26

    :cond_24
    const-string v2, "privacy"

    .line 137
    :goto_26
    iget-object v3, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const-string v4, "back"

    invoke-static {v4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v1, v2}, Laurabuyfix/OobeFlowView;->topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance v2, Landroid/widget/ScrollView;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 140
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 141
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 143
    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {v1, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    .line 144
    iget-object v5, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v5, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iget-object v6, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {v6, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v6

    invoke-virtual {v4, v1, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v5, Laurabuyfix/OobeKit;->legalDoc:I

    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v5, v6}, Laurabuyfix/OobeKit;->readLegal(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 147
    const-string v5, "\n"

    const/4 v6, -0x1

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 148
    array-length v5, v1

    move v7, v3

    :goto_84
    const/high16 v8, 0x3f800000    # 1.0f

    if-ge v7, v5, :cond_da

    aget-object v9, v1, v7

    .line 149
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 150
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_95

    goto :goto_d7

    .line 151
    :cond_95
    new-instance v10, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41700000    # 15.0f

    .line 153
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    iget-object v9, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v9}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v9

    if-eqz v9, :cond_b2

    const v9, -0x2e2e2a

    goto :goto_b5

    :cond_b2
    const v9, -0xc5c5c4

    :goto_b5
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    iget-object v9, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x41100000    # 9.0f

    invoke-virtual {v9, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v10, v9, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 156
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 157
    iget-object v9, p0, Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v9, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 158
    invoke-virtual {v4, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_d7
    add-int/lit8 v7, v7, 0x1

    goto :goto_84

    .line 160
    :cond_da
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 161
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeAgreementsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
