.class final Laurabuyfix/LikePlView$Adapter;
.super Landroid/widget/BaseAdapter;
.source "LikePlView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/LikePlView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Adapter"
.end annotation


# instance fields
.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Laurabuyfix/LikePlView;


# direct methods
.method private constructor <init>(Laurabuyfix/LikePlView;)V
    .locals 0

    .line 308
    iput-object p1, p0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 309
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/LikePlView;Laurabuyfix/LikePlView$1;)V
    .locals 0

    .line 308
    invoke-direct {p0, p1}, Laurabuyfix/LikePlView$Adapter;-><init>(Laurabuyfix/LikePlView;)V

    return-void
.end method

.method static synthetic access$1500(Laurabuyfix/LikePlView$Adapter;)Ljava/util/List;
    .locals 0

    .line 308
    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    return-object p0
.end method

.method private animRow(Landroid/view/View;I)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 441
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 442
    invoke-static {}, Laurabuyfix/LikePlView;->access$1600()Ljava/util/WeakHashMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_1

    .line 443
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x104

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 444
    :cond_1
    invoke-static {}, Laurabuyfix/LikePlView;->access$1600()Ljava/util/WeakHashMap;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    .line 446
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 447
    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {p0}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object p0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    .line 448
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    rem-int/lit8 p2, p2, 0xa

    int-to-long p1, p2

    const-wide/16 v0, 0x16

    mul-long/2addr p1, v0

    .line 449
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xf0

    .line 450
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    .line 451
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 452
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 311
    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    .line 312
    iget-object v0, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/high16 v2, 0x40c00000    # 6.0f

    const/4 v3, 0x0

    if-nez p2, :cond_2

    .line 318
    new-instance v4, Laurabuyfix/LikePlView$Holder;

    invoke-direct {v4, v3}, Laurabuyfix/LikePlView$Holder;-><init>(Laurabuyfix/LikePlView$1;)V

    .line 319
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v6}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 320
    iget-object v6, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v6}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v9}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v10}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 321
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 322
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 323
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 324
    iget-object v9, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v9}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {v11, v12}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iget-object v13, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v13}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v13, v14}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v13

    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v12}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v9, v11, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 325
    new-instance v9, Laurabuyfix/LikePlView$SquircleDrawable;

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$800(Laurabuyfix/LikePlView;)I

    move-result v11

    iget-object v12, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v12}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-static {v12, v13}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {v9, v11, v12}, Laurabuyfix/LikePlView$SquircleDrawable;-><init>(IF)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v9, 0x3f7851ec    # 0.97f

    .line 326
    invoke-static {v6, v9}, Laurabuyfix/AuraUiKit;->press(Landroid/view/View;F)V

    .line 327
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    new-instance v9, Landroid/widget/ImageView;

    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v14

    invoke-direct {v9, v14}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 330
    sget-object v14, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 331
    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$900(Laurabuyfix/LikePlView;)Z

    move-result v14

    if-eqz v14, :cond_0

    const v14, -0xd9d5cd

    goto :goto_0

    :cond_0
    const v14, -0x17140f

    :goto_0
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 332
    new-instance v14, Laurabuyfix/LikePlView$Adapter$1;

    invoke-direct {v14, v0}, Laurabuyfix/LikePlView$Adapter$1;-><init>(Laurabuyfix/LikePlView$Adapter;)V

    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v14, 0x1

    .line 341
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 342
    new-instance v15, Landroid/widget/FrameLayout;

    iget-object v3, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v3}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v15, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 343
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v9, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    new-instance v3, Landroid/widget/TextView;

    iget-object v13, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v13}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v13

    invoke-direct {v3, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41080000    # 8.5f

    .line 346
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 347
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v13, 0x11

    .line 348
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 349
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 350
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v13

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 351
    iget-object v13, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v13}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v13

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v13, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v13

    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v8, v10}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v10}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v3, v13, v8, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 352
    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$1000(Laurabuyfix/LikePlView;)I

    move-result v8

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v2}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v8, v11}, Laurabuyfix/LikePlView;->access$1100(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 353
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v11, 0x53

    invoke-direct {v8, v12, v12, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 356
    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 357
    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v7}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v7

    iput v7, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 358
    invoke-virtual {v15, v3, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v11, 0x42480000    # 50.0f

    invoke-static {v8, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v13, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v13}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v7, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 362
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    iget-object v8, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v8}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v8, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v11, v13}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    const/4 v13, 0x0

    invoke-virtual {v7, v8, v13, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 364
    new-instance v8, Landroid/widget/TextView;

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    invoke-direct {v8, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x41680000    # 14.5f

    .line 365
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 366
    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$1200(Laurabuyfix/LikePlView;)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v11, 0x1

    .line 367
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 368
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 369
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 370
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    iget-object v14, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v14}, Laurabuyfix/LikePlView;->access$1300(Laurabuyfix/LikePlView;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 372
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 373
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 374
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 375
    iget-object v15, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v15}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v15

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v15, v2}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v2

    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 376
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    invoke-virtual {v7, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, 0x0

    invoke-direct {v2, v11, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 380
    new-instance v2, Landroid/widget/TextView;

    iget-object v7, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v7}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v7

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u79fb\u51fa"

    .line 381
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41480000    # 12.5f

    .line 382
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v7, 0x11

    .line 383
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 384
    iget-object v7, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v7}, Laurabuyfix/LikePlView;->access$1000(Laurabuyfix/LikePlView;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 385
    new-instance v7, Laurabuyfix/LikePlView$SquircleDrawable;

    iget-object v10, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v10}, Laurabuyfix/LikePlView;->access$1000(Laurabuyfix/LikePlView;)I

    move-result v10

    const v11, 0xffffff

    and-int/2addr v10, v11

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$900(Laurabuyfix/LikePlView;)Z

    move-result v11

    if-eqz v11, :cond_1

    const/high16 v11, 0x26000000

    goto :goto_1

    :cond_1
    const/high16 v11, 0x1f000000

    :goto_1
    or-int/2addr v10, v11

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v11, v12}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-direct {v7, v10, v11}, Laurabuyfix/LikePlView$SquircleDrawable;-><init>(IF)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 386
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v10}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v10

    const/high16 v11, 0x42600000    # 56.0f

    invoke-static {v10, v11}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v10

    iget-object v11, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v11}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x42000000    # 32.0f

    invoke-static {v11, v12}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    iput-object v5, v4, Laurabuyfix/LikePlView$Holder;->root:Landroid/widget/LinearLayout;

    .line 389
    iput-object v9, v4, Laurabuyfix/LikePlView$Holder;->cover:Landroid/widget/ImageView;

    .line 390
    iput-object v3, v4, Laurabuyfix/LikePlView$Holder;->badge:Landroid/widget/TextView;

    .line 391
    iput-object v8, v4, Laurabuyfix/LikePlView$Holder;->title:Landroid/widget/TextView;

    .line 392
    iput-object v13, v4, Laurabuyfix/LikePlView$Holder;->artist:Landroid/widget/TextView;

    .line 393
    iput-object v2, v4, Laurabuyfix/LikePlView$Holder;->removeBtn:Landroid/widget/TextView;

    .line 394
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    goto :goto_2

    .line 397
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Laurabuyfix/LikePlView$Holder;

    move-object/from16 v5, p2

    .line 400
    :goto_2
    invoke-virtual/range {p0 .. p1}, Laurabuyfix/LikePlView$Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 403
    iget-object v3, v4, Laurabuyfix/LikePlView$Holder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Laurabuyfix/FavLib;->titleOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object v3, v4, Laurabuyfix/LikePlView$Holder;->artist:Landroid/widget/TextView;

    invoke-static {v2}, Laurabuyfix/FavLib;->artistOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    invoke-static {v2}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 406
    iget-object v6, v4, Laurabuyfix/LikePlView$Holder;->badge:Landroid/widget/TextView;

    invoke-static {v3}, Laurabuyfix/FavLib;->platformLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 407
    iget-object v3, v4, Laurabuyfix/LikePlView$Holder;->badge:Landroid/widget/TextView;

    iget-object v6, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v6}, Laurabuyfix/LikePlView;->access$900(Laurabuyfix/LikePlView;)Z

    move-result v6

    invoke-static {v2, v6}, Laurabuyfix/FavLib;->badgeColor(Ljava/lang/Object;Z)I

    move-result v6

    iget-object v7, v0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v7}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v7, v8}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v6, v7}, Laurabuyfix/LikePlView;->access$1100(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 408
    invoke-static {v2}, Laurabuyfix/FavLib;->artworkOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 409
    iget-object v6, v4, Laurabuyfix/LikePlView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 410
    invoke-static {v3}, Laurabuyfix/CoverOverlay;->peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 412
    iget-object v3, v4, Laurabuyfix/LikePlView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_3

    .line 414
    :cond_3
    iget-object v6, v4, Laurabuyfix/LikePlView$Holder;->cover:Landroid/widget/ImageView;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 415
    new-instance v6, Laurabuyfix/LikePlView$Adapter$2;

    invoke-direct {v6, v0, v4, v3}, Laurabuyfix/LikePlView$Adapter$2;-><init>(Laurabuyfix/LikePlView$Adapter;Laurabuyfix/LikePlView$Holder;Ljava/lang/String;)V

    const/16 v7, 0xdc

    invoke-static {v3, v7, v6}, Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V

    .line 423
    :goto_3
    iget-object v3, v4, Laurabuyfix/LikePlView$Holder;->removeBtn:Landroid/widget/TextView;

    new-instance v6, Laurabuyfix/LikePlView$Adapter$3;

    invoke-direct {v6, v0, v2}, Laurabuyfix/LikePlView$Adapter$3;-><init>(Laurabuyfix/LikePlView$Adapter;Ljava/lang/Object;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    iget-object v2, v4, Laurabuyfix/LikePlView$Holder;->root:Landroid/widget/LinearLayout;

    new-instance v3, Laurabuyfix/LikePlView$Adapter$4;

    invoke-direct {v3, v0, v1}, Laurabuyfix/LikePlView$Adapter$4;-><init>(Laurabuyfix/LikePlView$Adapter;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 434
    :cond_4
    invoke-direct {v0, v5, v1}, Laurabuyfix/LikePlView$Adapter;->animRow(Landroid/view/View;I)V

    return-object v5
.end method

.method setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 310
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    iput-object p1, p0, Laurabuyfix/LikePlView$Adapter;->data:Ljava/util/List;

    invoke-virtual {p0}, Laurabuyfix/LikePlView$Adapter;->notifyDataSetChanged()V

    return-void
.end method
