.class public final Laurabuyfix/LikePlView;
.super Landroid/widget/FrameLayout;
.source "LikePlView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/LikePlView$Adapter;,
        Laurabuyfix/LikePlView$Holder;,
        Laurabuyfix/LikePlView$SquircleDrawable;
    }
.end annotation


# static fields
.field private static final sAnimStamp:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final sAccent:I

.field private final sAdapter:Laurabuyfix/LikePlView$Adapter;

.field private final sCardBg:I

.field private final sCtx:Landroid/content/Context;

.field private final sDark:Z

.field private final sEmptyView:Landroid/widget/LinearLayout;

.field private final sListView:Landroid/widget/ListView;

.field private final sOnBack:Ljava/lang/Runnable;

.field private final sPrimaryTxt:I

.field private final sRefreshCb:Ljava/lang/Runnable;

.field private final sSecondaryTxt:I

.field private sSkeleton:Landroid/widget/LinearLayout;

.field private final sSubTitle:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/LikePlView;->sAnimStamp:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 89
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 90
    iput-object v1, v0, Laurabuyfix/LikePlView;->sCtx:Landroid/content/Context;

    move-object/from16 v2, p2

    .line 91
    iput-object v2, v0, Laurabuyfix/LikePlView;->sOnBack:Ljava/lang/Runnable;

    .line 92
    invoke-static/range {p1 .. p1}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, v0, Laurabuyfix/LikePlView;->sDark:Z

    .line 93
    invoke-static {v2}, Laurabuyfix/AuraUiKit;->accent(Z)I

    move-result v3

    iput v3, v0, Laurabuyfix/LikePlView;->sAccent:I

    .line 94
    invoke-static {v2}, Laurabuyfix/AuraUiKit;->textPrimary(Z)I

    move-result v4

    iput v4, v0, Laurabuyfix/LikePlView;->sPrimaryTxt:I

    .line 95
    invoke-static {v2}, Laurabuyfix/AuraUiKit;->textSecondary(Z)I

    move-result v5

    iput v5, v0, Laurabuyfix/LikePlView;->sSecondaryTxt:I

    .line 96
    invoke-static {v2}, Laurabuyfix/AuraUiKit;->cardBg(Z)I

    move-result v6

    iput v6, v0, Laurabuyfix/LikePlView;->sCardBg:I

    .line 98
    invoke-static {v2}, Laurabuyfix/AuraUiKit;->pageBg(Z)I

    move-result v6

    invoke-virtual {v0, v6}, Laurabuyfix/LikePlView;->setBackgroundColor(I)V

    .line 100
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v6}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v7, 0x1

    .line 101
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v0, v6, v8}, Laurabuyfix/LikePlView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v10, "dimen"

    const-string v11, "android"

    const-string v12, "status_bar_height"

    invoke-virtual {v8, v12, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_0

    .line 106
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    const/high16 v11, 0x41c00000    # 24.0f

    .line 107
    invoke-static {v1, v11}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v11

    if-ge v8, v11, :cond_1

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-static {v1, v8}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 109
    :cond_1
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v11}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 110
    invoke-static {v1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v1, v14}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v15

    add-int/2addr v15, v8

    invoke-static {v1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v1, v14}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v13, v15, v10, v12}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 111
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42880000    # 68.0f

    invoke-static {v1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    add-int/2addr v12, v8

    invoke-direct {v10, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-static {v10}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v6, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v8, Laurabuyfix/NativeGlassView;

    invoke-direct {v8, v1, v2}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    const/high16 v10, 0x41d00000    # 26.0f

    .line 114
    invoke-static {v1, v10}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Laurabuyfix/NativeGlassView;->setCornerRadiusPx(F)V

    .line 115
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v10}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v11, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 118
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v10}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v11, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v10, Laurabuyfix/BackArrowView;

    invoke-direct {v10, v1, v4}, Laurabuyfix/BackArrowView;-><init>(Landroid/content/Context;I)V

    .line 121
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x42400000    # 48.0f

    invoke-static {v1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    const v13, 0x800013

    invoke-direct {v11, v12, v9, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v11}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/high16 v12, 0x40000000    # 2.0f

    .line 122
    invoke-static {v1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 123
    invoke-virtual {v8, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v11, Laurabuyfix/LikePlView$1;

    invoke-direct {v11, v0}, Laurabuyfix/LikePlView$1;-><init>(Laurabuyfix/LikePlView;)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v10}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 131
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 132
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 133
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {v12}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const-string v13, "\u559c\u6b22"

    .line 134
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41900000    # 18.0f

    .line 135
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 136
    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    invoke-virtual {v12}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 138
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {v4}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    iput-object v4, v0, Laurabuyfix/LikePlView;->sSubTitle:Landroid/widget/TextView;

    const/high16 v12, 0x41380000    # 11.5f

    .line 140
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 141
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    const/4 v12, -0x2

    invoke-direct {v4, v12, v12, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v4}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 144
    invoke-virtual {v8, v10, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v4}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v5, 0x0

    .line 147
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 149
    invoke-static {v1, v5}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v1, v10}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v5}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v1, v13}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v4, v8, v11, v5, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 150
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v6, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "\u64ad\u653e\u5168\u90e8"

    .line 152
    invoke-direct {v0, v1, v5, v3, v9}, Laurabuyfix/LikePlView;->makeButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 153
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v1, v11}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    const v15, 0x3f933333    # 1.15f

    const/4 v10, 0x0

    invoke-direct {v8, v10, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v8, Laurabuyfix/LikePlView$2;

    invoke-direct {v8, v0}, Laurabuyfix/LikePlView$2;-><init>(Laurabuyfix/LikePlView;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v13}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v8, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v5, 0xffffff

    and-int/2addr v5, v3

    if-eqz v2, :cond_2

    const/high16 v8, 0x26000000

    goto :goto_1

    :cond_2
    const/high16 v8, 0x22000000

    :goto_1
    or-int/2addr v5, v8

    const-string v8, "\u968f\u673a\u64ad\u653e"

    .line 160
    invoke-direct {v0, v1, v8, v5, v3}, Laurabuyfix/LikePlView;->makeButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 161
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v11}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v12, 0x0

    invoke-direct {v8, v12, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v8, Laurabuyfix/LikePlView$3;

    invoke-direct {v8, v0}, Laurabuyfix/LikePlView$3;-><init>(Laurabuyfix/LikePlView;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v13}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v8, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-static {v8}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_3

    const v2, -0xd9d5cb

    goto :goto_2

    :cond_3
    const v2, -0x13100b

    :goto_2
    const-string v5, "\u540c\u6b65\u6211\u559c\u6b22"

    .line 168
    invoke-direct {v0, v1, v5, v2, v3}, Laurabuyfix/LikePlView;->makeButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41480000    # 12.5f

    .line 169
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v11}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v8, 0x0

    invoke-direct {v3, v8, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v3, Laurabuyfix/LikePlView$4;

    invoke-direct {v3, v0}, Laurabuyfix/LikePlView$4;-><init>(Laurabuyfix/LikePlView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 176
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v9, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v3, Landroid/widget/ListView;

    invoke-direct {v3, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    iput-object v3, v0, Laurabuyfix/LikePlView;->sListView:Landroid/widget/ListView;

    const/4 v4, 0x0

    .line 179
    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 180
    invoke-static {v1, v14}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setDividerHeight(I)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 181
    invoke-static {v1, v5}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v1, v8}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v5}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v10, 0x42dc0000    # 110.0f

    invoke-static {v1, v10}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v3, v6, v8, v5, v10}, Landroid/widget/ListView;->setPadding(IIII)V

    const/4 v5, 0x0

    .line 182
    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 183
    invoke-virtual {v3, v7}, Landroid/widget/ListView;->setOverScrollMode(I)V

    .line 184
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v5, Laurabuyfix/LikePlView$Adapter;

    invoke-direct {v5, v0, v4}, Laurabuyfix/LikePlView$Adapter;-><init>(Laurabuyfix/LikePlView;Laurabuyfix/LikePlView$1;)V

    iput-object v5, v0, Laurabuyfix/LikePlView;->sAdapter:Laurabuyfix/LikePlView$Adapter;

    .line 187
    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 189
    invoke-direct/range {p0 .. p1}, Laurabuyfix/LikePlView;->buildEmptyView(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v0, Laurabuyfix/LikePlView;->sEmptyView:Landroid/widget/LinearLayout;

    .line 190
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-direct/range {p0 .. p1}, Laurabuyfix/LikePlView;->buildSkeleton(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/LikePlView;->sSkeleton:Landroid/widget/LinearLayout;

    .line 193
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x4

    .line 194
    invoke-virtual {v3, v1}, Landroid/widget/ListView;->setVisibility(I)V

    const/16 v1, 0x8

    .line 195
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 197
    new-instance v1, Laurabuyfix/LikePlView$5;

    invoke-direct {v1, v0}, Laurabuyfix/LikePlView$5;-><init>(Laurabuyfix/LikePlView;)V

    iput-object v1, v0, Laurabuyfix/LikePlView;->sRefreshCb:Ljava/lang/Runnable;

    .line 200
    invoke-static {v1}, Laurabuyfix/LikePl;->addRefreshListener(Ljava/lang/Runnable;)V

    .line 201
    invoke-direct/range {p0 .. p0}, Laurabuyfix/LikePlView;->refreshData()V

    return-void
.end method

.method static synthetic access$000(FFFFF)Landroid/graphics/Path;
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/LikePlView;->squirclePath(FFFFF)Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Laurabuyfix/LikePlView;)Ljava/lang/Runnable;
    .locals 0

    .line 26
    iget-object p0, p0, Laurabuyfix/LikePlView;->sOnBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1000(Laurabuyfix/LikePlView;)I
    .locals 0

    .line 26
    iget p0, p0, Laurabuyfix/LikePlView;->sAccent:I

    return p0
.end method

.method static synthetic access$1100(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 26
    invoke-static {p0, p1}, Laurabuyfix/LikePlView;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Laurabuyfix/LikePlView;)I
    .locals 0

    .line 26
    iget p0, p0, Laurabuyfix/LikePlView;->sPrimaryTxt:I

    return p0
.end method

.method static synthetic access$1300(Laurabuyfix/LikePlView;)I
    .locals 0

    .line 26
    iget p0, p0, Laurabuyfix/LikePlView;->sSecondaryTxt:I

    return p0
.end method

.method static synthetic access$1400(Laurabuyfix/LikePlView;)Laurabuyfix/LikePlView$Adapter;
    .locals 0

    .line 26
    iget-object p0, p0, Laurabuyfix/LikePlView;->sAdapter:Laurabuyfix/LikePlView$Adapter;

    return-object p0
.end method

.method static synthetic access$1600()Ljava/util/WeakHashMap;
    .locals 1

    .line 26
    sget-object v0, Laurabuyfix/LikePlView;->sAnimStamp:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$200(Laurabuyfix/LikePlView;Z)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Laurabuyfix/LikePlView;->playCurrent(Z)V

    return-void
.end method

.method static synthetic access$400(Laurabuyfix/LikePlView;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Laurabuyfix/LikePlView;->refreshData()V

    return-void
.end method

.method static synthetic access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;
    .locals 0

    .line 26
    iget-object p0, p0, Laurabuyfix/LikePlView;->sCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$700(Landroid/content/Context;F)I
    .locals 0

    .line 26
    invoke-static {p0, p1}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Laurabuyfix/LikePlView;)I
    .locals 0

    .line 26
    iget p0, p0, Laurabuyfix/LikePlView;->sCardBg:I

    return p0
.end method

.method static synthetic access$900(Laurabuyfix/LikePlView;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Laurabuyfix/LikePlView;->sDark:Z

    return p0
.end method

.method private buildEmptyView(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 6

    .line 244
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 245
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 246
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 247
    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {p1, v4}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 249
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u300c\u559c\u6b22\u300d\u6b4c\u5355\u8fd8\u662f\u7a7a\u7684"

    .line 250
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41880000    # 17.0f

    .line 251
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 252
    iget v3, p0, Laurabuyfix/LikePlView;->sPrimaryTxt:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 253
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 254
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u70b9\u51fb\u6b4c\u66f2\u4e0a\u7684\u6536\u85cf\u6309\u94ae\u5373\u53ef\u52a0\u5165\u8fd9\u91cc\n\u4ec5\u4fdd\u5b58\u5728\u672c\u5730\uff0c\u4e0d\u4e0a\u4f20\u4e91\u7aef\uff0c\u4e5f\u4e0d\u4f1a\u968f\u5207\u6362\u5e73\u53f0\u6539\u53d8"

    .line 257
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41500000    # 13.0f

    .line 258
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 259
    iget v3, p0, Laurabuyfix/LikePlView;->sSecondaryTxt:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 261
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 262
    invoke-static {p1, v3}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 263
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    iget v1, p0, Laurabuyfix/LikePlView;->sAccent:I

    const/4 v2, -0x1

    const-string v3, "\u4ece\u300c\u6211\u559c\u6b22\u7684\u97f3\u4e50\u300d\u540c\u6b65"

    invoke-direct {p0, p1, v3, v1, v2}, Laurabuyfix/LikePlView;->makeButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 266
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43520000    # 210.0f

    invoke-static {p1, v3}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {p1, v4}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 267
    invoke-static {p1, v3}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 268
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    new-instance p1, Laurabuyfix/LikePlView$6;

    invoke-direct {p1, p0}, Laurabuyfix/LikePlView$6;-><init>(Laurabuyfix/LikePlView;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildSkeleton(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 14

    .line 205
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 206
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 207
    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p1, v4}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42dc0000    # 110.0f

    invoke-static {p1, v7}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v3, 0x0

    move v5, v3

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_0

    .line 209
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 211
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 212
    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p1, v8}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p1, v8}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    new-instance v7, Laurabuyfix/LikePlView$SquircleDrawable;

    iget v8, p0, Laurabuyfix/LikePlView;->sCardBg:I

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {p1, v9}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v7, v8, v9}, Laurabuyfix/LikePlView$SquircleDrawable;-><init>(IF)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 214
    iget-boolean v7, p0, Laurabuyfix/LikePlView;->sDark:Z

    invoke-static {p1, v7, v2}, Laurabuyfix/AuraUiKit;->shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42480000    # 50.0f

    invoke-static {p1, v9}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p1, v9}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 216
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 217
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x43340000    # 180.0f

    invoke-static {p1, v9}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 218
    invoke-static {p1, v2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 219
    iget-boolean v9, p0, Laurabuyfix/LikePlView;->sDark:Z

    invoke-static {p1, v9, v4}, Laurabuyfix/AuraUiKit;->shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v9

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x430c0000    # 140.0f

    invoke-static {p1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {p1, v13}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    iget-boolean v9, p0, Laurabuyfix/LikePlView;->sDark:Z

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {p1, v9, v11}, Laurabuyfix/AuraUiKit;->shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v9

    .line 221
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b40000    # 90.0f

    invoke-static {p1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41300000    # 11.0f

    invoke-static {p1, v13}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41100000    # 9.0f

    .line 222
    invoke-static {p1, v12}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 226
    invoke-static {p1, v8}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 227
    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_0
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private makeButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 233
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41600000    # 14.0f

    .line 235
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p2, 0x11

    .line 236
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 237
    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41b00000    # 22.0f

    .line 238
    invoke-static {p1, p2}, Laurabuyfix/LikePlView;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p3, p1}, Laurabuyfix/LikePlView;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const p1, 0x3f7851ec    # 0.97f

    .line 239
    invoke-static {p0, p1}, Laurabuyfix/AuraUiKit;->press(Landroid/view/View;F)V

    return-object p0
.end method

.method private playCurrent(Z)V
    .locals 1

    .line 294
    :try_start_0
    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    .line 295
    invoke-static {p0, v0, p1}, Laurabuyfix/RandomMode;->playListNative(Ljava/util/List;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private refreshData()V
    .locals 5

    const-string v0, "\u4ec5\u672c\u5730\u4fdd\u5b58 \u00b7 \u4e0d\u4e0a\u4f20\u4e91\u540c\u6b65 \u00b7 "

    .line 277
    :try_start_0
    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object v1

    .line 278
    iget-object v2, p0, Laurabuyfix/LikePlView;->sAdapter:Laurabuyfix/LikePlView$Adapter;

    invoke-virtual {v2, v1}, Laurabuyfix/LikePlView$Adapter;->setData(Ljava/util/List;)V

    .line 279
    iget-object v2, p0, Laurabuyfix/LikePlView;->sSubTitle:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9996"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 281
    iget-object v1, p0, Laurabuyfix/LikePlView;->sSkeleton:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 282
    :cond_0
    iget-object v1, p0, Laurabuyfix/LikePlView;->sListView:Landroid/widget/ListView;

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 283
    iget-object p0, p0, Laurabuyfix/LikePlView;->sEmptyView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    move v2, v3

    :cond_2
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static rounded(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 48
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 49
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 50
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static squirclePath(FFFFF)Landroid/graphics/Path;
    .locals 17

    move/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    .line 55
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    sub-float v0, v9, v7

    sub-float v1, v10, v8

    .line 56
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    cmpl-float v1, p4, v0

    if-lez v1, :cond_0

    move v12, v0

    goto :goto_0

    :cond_0
    move/from16 v12, p4

    :goto_0
    const/4 v0, 0x0

    cmpg-float v0, v12, v0

    if-gtz v0, :cond_1

    .line 58
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v0, v11

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-object v11

    :cond_1
    const v0, 0x3f1eb852    # 0.62f

    mul-float v13, v12, v0

    add-float v14, v7, v12

    .line 60
    invoke-virtual {v11, v14, v8}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v15, v9, v12

    .line 61
    invoke-virtual {v11, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v16, v15, v13

    add-float v6, v8, v12

    move-object v0, v11

    move/from16 v1, v16

    move/from16 v2, p1

    move/from16 v3, p2

    move v4, v6

    move/from16 v5, p2

    move/from16 p4, v6

    .line 62
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float v12, v10, v12

    .line 63
    invoke-virtual {v11, v9, v12}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v12, v13

    move/from16 v1, p2

    move/from16 v3, v16

    move/from16 v4, p3

    move v5, v15

    move/from16 v6, p3

    .line 64
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 65
    invoke-virtual {v11, v14, v10}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v9, v14, v13

    move v1, v9

    move/from16 v2, p3

    move/from16 v3, p0

    move v4, v12

    move/from16 v5, p0

    move v6, v12

    .line 66
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v0, p4

    .line 67
    invoke-virtual {v11, v7, v0}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v0, v13

    move-object v0, v11

    move/from16 v1, p0

    move v3, v9

    move/from16 v4, p1

    move v5, v14

    move/from16 v6, p1

    .line 68
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 69
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    return-object v11
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 0

    .line 288
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 289
    :try_start_0
    iget-object p0, p0, Laurabuyfix/LikePlView;->sRefreshCb:Ljava/lang/Runnable;

    invoke-static {p0}, Laurabuyfix/LikePl;->removeRefreshListener(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
