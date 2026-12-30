.class public final Laurabuyfix/OobePrepPage;
.super Landroid/widget/LinearLayout;
.source "OobePrepPage.java"


# static fields
.field private static final sDeniedOnce:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAudioPerm:Ljava/lang/String;

.field private final mFlow:Laurabuyfix/OobeFlowView;

.field private final mHandler:Landroid/os/Handler;

.field private final mHintViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private mNotifPerm:Ljava/lang/String;

.field private final mStatusViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final mValueViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Laurabuyfix/OobePrepPage;->sDeniedOnce:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Laurabuyfix/OobeFlowView;)V
    .registers 21

    move-object/from16 v6, p0

    move-object/from16 v14, p1

    .line 34
    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mStatusViews:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mHintViews:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mValueViews:Ljava/util/Map;

    .line 31
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mNotifPerm:Ljava/lang/String;

    .line 35
    iput-object v14, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/4 v15, 0x1

    .line 36
    invoke-virtual {v6, v15}, Laurabuyfix/OobePrepPage;->setOrientation(I)V

    .line 37
    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 38
    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->pageBg()I

    move-result v0

    invoke-virtual {v6, v0}, Laurabuyfix/OobePrepPage;->setBackgroundColor(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 39
    invoke-virtual {v14, v4}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v0

    const/4 v3, 0x0

    .line 40
    invoke-virtual {v6, v0, v3, v0, v3}, Laurabuyfix/OobePrepPage;->setPadding(IIII)V

    .line 42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v0, v2, :cond_55

    .line 43
    const-string v0, "android.permission.READ_MEDIA_AUDIO"

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mAudioPerm:Ljava/lang/String;

    goto :goto_59

    .line 45
    :cond_55
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    iput-object v0, v6, Laurabuyfix/OobePrepPage;->mAudioPerm:Ljava/lang/String;

    .line 48
    :goto_59
    const-string v0, "back"

    invoke-static {v0}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v14, v0, v15, v1}, Laurabuyfix/OobeFlowView;->topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;)V

    .line 49
    const-string v0, "prep_title"

    invoke-static {v0}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v1

    const v7, 0x800003

    invoke-static {v5, v0, v1, v7}, Laurabuyfix/OobeFlowView;->bigTitle(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 50
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v12, -0x2

    invoke-direct {v1, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 51
    invoke-virtual {v14, v4}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/high16 v7, 0x40800000    # 4.0f

    .line 52
    invoke-virtual {v14, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 53
    invoke-virtual {v6, v0, v1}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->groupCard()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Android "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 API "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 58
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_b4

    move v0, v15

    goto :goto_b5

    :cond_b4
    move v0, v3

    .line 59
    :goto_b5
    const-string v7, "android_version"

    invoke-static {v7}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "\u2713"

    const-string v10, "\u2715"

    if-eqz v0, :cond_c3

    move-object v0, v11

    goto :goto_c4

    :cond_c3
    move-object v0, v10

    :goto_c4
    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object/from16 v7, p1

    move-object v15, v10

    move-object v10, v0

    move-object v0, v11

    move/from16 v11, v18

    move-object/from16 v12, v16

    move/from16 v13, v17

    invoke-virtual/range {v7 .. v13}, Laurabuyfix/OobeFlowView;->settingRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    iget-object v7, v6, Laurabuyfix/OobePrepPage;->mAudioPerm:Ljava/lang/String;

    const-string v8, "audio_perm_title"

    invoke-static {v8}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "audio_perm_hint"

    invoke-static {v9}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v10, v2, :cond_f0

    const/4 v10, 0x1

    goto :goto_f1

    :cond_f0
    move v10, v3

    :goto_f1
    const/4 v11, 0x1

    move-object v12, v0

    move-object/from16 v0, p0

    move-object v13, v1

    move-object v1, v7

    move v7, v2

    move-object v2, v8

    move v8, v3

    move-object v3, v9

    move v9, v4

    move v4, v10

    move-object v10, v5

    move v5, v11

    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobePrepPage;->buildPermRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    iget-object v1, v6, Laurabuyfix/OobePrepPage;->mNotifPerm:Ljava/lang/String;

    const-string v0, "notif_perm_title"

    invoke-static {v0}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "notif_perm_hint"

    invoke-static {v0}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v7, :cond_11a

    const/4 v4, 0x1

    goto :goto_11b

    :cond_11a
    move v4, v8

    :goto_11b
    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobePrepPage;->buildPermRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    move v3, v8

    .line 68
    :goto_12c
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v3, v1, :cond_192

    .line 69
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 70
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_18f

    .line 71
    check-cast v1, Landroid/widget/LinearLayout;

    move v2, v8

    .line 72
    :goto_13d
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_18f

    .line 73
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/TextView;

    if-eqz v4, :cond_18c

    .line 74
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 75
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/high16 v7, 0x41900000    # 18.0f

    if-eqz v5, :cond_170

    const v5, -0xcb38a7

    .line 76
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 78
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_18c

    .line 79
    :cond_170
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18c

    const v5, -0xc4d0

    .line 80
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 82
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_18c
    :goto_18c
    add-int/lit8 v2, v2, 0x1

    goto :goto_13d

    :cond_18f
    add-int/lit8 v3, v3, 0x1

    goto :goto_12c

    .line 89
    :cond_192
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v0}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-virtual/range {p1 .. p1}, Laurabuyfix/OobeFlowView;->groupCard()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 93
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v3

    .line 94
    const-string v4, "language"

    invoke-static {v4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Laurabuyfix/OobeStrings;->langNativeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v12, Laurabuyfix/OobePrepPage$1;

    invoke-direct {v12, v6}, Laurabuyfix/OobePrepPage$1;-><init>(Laurabuyfix/OobePrepPage;)V

    const/4 v5, 0x1

    const/4 v11, 0x0

    const/4 v15, 0x1

    move-object/from16 v7, p1

    move-object v8, v4

    move v4, v9

    move-object v9, v11

    move-object v11, v10

    move-object v10, v3

    move-object v3, v11

    move v11, v15

    move-object v15, v13

    move v13, v5

    invoke-virtual/range {v7 .. v13}, Laurabuyfix/OobeFlowView;->settingRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v5

    .line 97
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-static {}, Laurabuyfix/OobeKit;->getCloudSource()Ljava/lang/String;

    move-result-object v5

    .line 100
    const-string v7, "music_service"

    invoke-static {v7}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5}, Laurabuyfix/OobeStrings;->sourceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Laurabuyfix/OobePrepPage$2;

    invoke-direct {v12, v6}, Laurabuyfix/OobePrepPage$2;-><init>(Laurabuyfix/OobePrepPage;)V

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x1

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v13}, Laurabuyfix/OobeFlowView;->settingRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 105
    invoke-virtual {v14, v4}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 106
    invoke-virtual {v6, v0, v5}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-direct {v5, v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v4, v5}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    const-string v4, "continue"

    invoke-static {v4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Laurabuyfix/OobePrepPage$3;

    invoke-direct {v5, v6, v14}, Laurabuyfix/OobePrepPage$3;-><init>(Laurabuyfix/OobePrepPage;Laurabuyfix/OobeFlowView;)V

    invoke-static {v3, v4, v5}, Laurabuyfix/OobeFlowView;->pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;

    move-result-object v3

    .line 115
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x42000000    # 32.0f

    .line 116
    invoke-virtual {v14, v1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 117
    iget-object v1, v3, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    invoke-virtual {v6, v1, v4}, Laurabuyfix/OobePrepPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v1, 0x14

    const/high16 v3, 0x41200000    # 10.0f

    .line 120
    invoke-virtual {v14, v15, v1, v2, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    const-wide/16 v1, 0x50

    .line 121
    invoke-virtual {v14, v0, v1, v2, v3}, Laurabuyfix/OobeFlowView;->animateIn(Landroid/view/View;JF)V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobePrepPage;)V
    .registers 1

    .line 22
    invoke-direct {p0}, Laurabuyfix/OobePrepPage;->showLanguageSheet()V

    return-void
.end method

.method static synthetic access$100(Laurabuyfix/OobePrepPage;)V
    .registers 1

    .line 22
    invoke-direct {p0}, Laurabuyfix/OobePrepPage;->showSourceSheet()V

    return-void
.end method

.method static synthetic access$200(Laurabuyfix/OobePrepPage;Ljava/lang/String;)V
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Laurabuyfix/OobePrepPage;->handlePermClick(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Laurabuyfix/OobePrepPage;Ljava/lang/String;)Z
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Laurabuyfix/OobePrepPage;->isGranted(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400()Ljava/util/Set;
    .registers 1

    .line 22
    sget-object v0, Laurabuyfix/OobePrepPage;->sDeniedOnce:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$500(Laurabuyfix/OobePrepPage;)Laurabuyfix/OobeFlowView;
    .registers 1

    .line 22
    iget-object p0, p0, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    return-object p0
.end method

.method static synthetic access$600(Laurabuyfix/OobePrepPage;)Landroid/os/Handler;
    .registers 1

    .line 22
    iget-object p0, p0, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private buildPermRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    .registers 19

    move-object v6, p0

    move-object v7, p1

    const/4 v8, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_f

    .line 125
    invoke-direct {p0, p1}, Laurabuyfix/OobePrepPage;->isGranted(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_f

    :cond_d
    move v9, v0

    goto :goto_10

    :cond_f
    :goto_f
    move v9, v8

    .line 126
    :goto_10
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v10, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 127
    iget-object v1, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x41900000    # 18.0f

    invoke-virtual {v1, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    iget-object v2, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iget-object v4, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v4, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iget-object v5, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v5, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    invoke-virtual {v10, v1, v2, v4, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 129
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    iget-object v2, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v3, 0x42b40000    # 90.0f

    invoke-virtual {v2, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v0, v0, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 132
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v3, p2

    .line 133
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41840000    # 16.5f

    .line 134
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    iget-object v3, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v9, :cond_7b

    .line 139
    const-string v2, ""

    goto :goto_7d

    :cond_7b
    move-object/from16 v2, p3

    :goto_7d
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v9, :cond_84

    const/16 v0, 0x8

    .line 140
    :cond_84
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v0, 0x41480000    # 12.5f

    .line 141
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 142
    iget-object v0, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v0}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 144
    iget-object v4, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v4, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 145
    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v0, v6, Laurabuyfix/OobePrepPage;->mHintViews:Ljava/util/Map;

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x10

    invoke-direct {v0, v12, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 149
    invoke-virtual {v10, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v0, 0x800015

    .line 152
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41680000    # 14.5f

    .line 153
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v10, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, v6, Laurabuyfix/OobePrepPage;->mStatusViews:Ljava/util/Map;

    invoke-interface {v0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v4

    move v4, v9

    move/from16 v5, p4

    .line 156
    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobePrepPage;->updateStatusView(Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V

    if-eqz p4, :cond_ee

    if-nez v9, :cond_ee

    .line 159
    new-instance v0, Laurabuyfix/OobePrepPage$4;

    invoke-direct {v0, p0, p1}, Laurabuyfix/OobePrepPage$4;-><init>(Laurabuyfix/OobePrepPage;Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_ee
    if-eqz p5, :cond_114

    .line 164
    new-instance v0, Landroid/view/View;

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 165
    iget-object v1, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v1}, Laurabuyfix/OobeFlowView;->dividerColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 166
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x50

    invoke-direct {v1, v12, v8, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 167
    iget-object v2, v6, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v2, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 168
    invoke-virtual {v10, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_114
    return-object v10
.end method

.method private handlePermClick(Ljava/lang/String;)V
    .registers 6

    const-string v0, "package:"

    .line 193
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-ge v1, v2, :cond_9

    return-void

    .line 195
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/OobeFlowView;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_17

    .line 196
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v1

    :cond_17
    if-nez v1, :cond_1a

    return-void

    .line 198
    :cond_1a
    sget-object v2, Laurabuyfix/OobePrepPage;->sDeniedOnce:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 199
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 200
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 201
    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 202
    invoke-direct {p0, p1, v0}, Laurabuyfix/OobePrepPage;->startPermissionWatch(Ljava/lang/String;Z)V

    return-void

    .line 205
    :cond_4c
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 206
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Laurabuyfix/OobePrepPage;->mAudioPerm:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5e

    const/16 v2, 0x13ed

    goto :goto_60

    :cond_5e
    const/16 v2, 0x13ee

    :goto_60
    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 207
    invoke-direct {p0, p1, v0}, Laurabuyfix/OobePrepPage;->startPermissionWatch(Ljava/lang/String;Z)V
    :try_end_67
    .catchall {:try_start_9 .. :try_end_67} :catchall_67

    :catchall_67
    return-void
.end method

.method private isGranted(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 189
    :try_start_1
    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_c

    if-nez p1, :cond_c

    const/4 v0, 0x1

    :catchall_c
    :cond_c
    return v0
.end method

.method private showLanguageSheet()V
    .registers 6

    .line 235
    const-string v0, "English"

    const-string v1, "\u65e5\u672c\u8a9e"

    const-string v2, "\u7b80\u4f53\u4e2d\u6587"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v1

    .line 237
    const-string v2, "en"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const/4 v1, 0x1

    goto :goto_23

    :cond_18
    const-string v2, "ja"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x2

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    .line 238
    :goto_23
    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "language"

    invoke-static {v3}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Laurabuyfix/OobePrepPage$6;

    invoke-direct {v4, p0}, Laurabuyfix/OobePrepPage$6;-><init>(Laurabuyfix/OobePrepPage;)V

    invoke-static {v2, v3, v0, v1, v4}, Laurabuyfix/OobeFlowView;->actionSheet(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILaurabuyfix/OobeFlowView$OnPick;)V

    return-void
.end method

.method private showSourceSheet()V
    .registers 7

    .line 250
    invoke-static {}, Laurabuyfix/OobeStrings;->sourceCodes()[Ljava/lang/String;

    move-result-object v0

    .line 251
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    move v3, v2

    .line 252
    :goto_9
    array-length v4, v0

    if-ge v3, v4, :cond_17

    aget-object v4, v0, v3

    invoke-static {v4}, Laurabuyfix/OobeStrings;->sourceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 253
    :cond_17
    invoke-static {}, Laurabuyfix/OobeKit;->getCloudSource()Ljava/lang/String;

    move-result-object v3

    move v4, v2

    .line 255
    :goto_1c
    array-length v5, v0

    if-ge v2, v5, :cond_2b

    aget-object v5, v0, v2

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_28

    move v4, v2

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 256
    :cond_2b
    invoke-virtual {p0}, Laurabuyfix/OobePrepPage;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "music_service"

    invoke-static {v3}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Laurabuyfix/OobePrepPage$7;

    invoke-direct {v5, p0, v0}, Laurabuyfix/OobePrepPage$7;-><init>(Laurabuyfix/OobePrepPage;[Ljava/lang/String;)V

    invoke-static {v2, v3, v1, v4, v5}, Laurabuyfix/OobeFlowView;->actionSheet(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILaurabuyfix/OobeFlowView$OnPick;)V

    return-void
.end method

.method private startPermissionWatch(Ljava/lang/String;Z)V
    .registers 10

    .line 212
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 214
    new-instance v6, Laurabuyfix/OobePrepPage$5;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobePrepPage$5;-><init>(Laurabuyfix/OobePrepPage;Ljava/lang/String;ZJ)V

    .line 227
    iget-object p1, p0, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 228
    iget-object p1, p0, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 229
    iget-object p1, p0, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0xfa0

    invoke-virtual {p1, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 230
    iget-object p1, p0, Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x1f40

    invoke-virtual {p1, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private updateStatusView(Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V
    .registers 6

    if-eqz p4, :cond_28

    .line 175
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "perm_granted"

    invoke-static {p4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "  \u2713"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xcb38a7

    .line 176
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x8

    .line 177
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_58

    :cond_28
    if-eqz p5, :cond_2d

    .line 179
    const-string p4, "\u203a"

    goto :goto_2f

    :cond_2d
    const-string p4, ""

    :goto_2f
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p4, 0x41b00000    # 22.0f

    .line 180
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 181
    iget-object p4, p0, Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {p4}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    iget-object p2, p0, Laurabuyfix/OobePrepPage;->mAudioPerm:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    const-string p1, "audio_perm_hint"

    goto :goto_4d

    :cond_4b
    const-string p1, "notif_perm_hint"

    :goto_4d
    invoke-static {p1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 183
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_58
    return-void
.end method
