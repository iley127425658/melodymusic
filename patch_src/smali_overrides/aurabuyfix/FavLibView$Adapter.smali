.class final Laurabuyfix/FavLibView$Adapter;
.super Landroid/widget/BaseAdapter;
.source "FavLibView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/FavLibView;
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

.field final synthetic this$0:Laurabuyfix/FavLibView;


# direct methods
.method private constructor <init>(Laurabuyfix/FavLibView;)V
    .locals 0

    .line 339
    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 340
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/FavLibView;Laurabuyfix/FavLibView$1;)V
    .locals 0

    .line 339
    invoke-direct {p0, p1}, Laurabuyfix/FavLibView$Adapter;-><init>(Laurabuyfix/FavLibView;)V

    return-void
.end method

.method static synthetic access$1500(Laurabuyfix/FavLibView$Adapter;)Ljava/util/List;
    .locals 0

    .line 339
    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

    return-object p0
.end method

.method private animRow(Landroid/view/View;I)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 478
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 479
    invoke-static {}, Laurabuyfix/FavLibView;->access$1600()Ljava/util/WeakHashMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_1

    .line 480
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x104

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 481
    :cond_1
    invoke-static {}, Laurabuyfix/FavLibView;->access$1600()Ljava/util/WeakHashMap;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    .line 483
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 484
    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {p0}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object p0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    .line 485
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

    .line 486
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xf0

    .line 487
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    .line 488
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 489
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 342
    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    .line 343
    iget-object v0, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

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

    .line 349
    new-instance v4, Laurabuyfix/FavLibView$Holder;

    invoke-direct {v4, v3}, Laurabuyfix/FavLibView$Holder;-><init>(Laurabuyfix/FavLibView$1;)V

    .line 350
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v6}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 351
    iget-object v6, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v6}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v9}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v10}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 352
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 353
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 354
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 355
    iget-object v9, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v9}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {v11, v12}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iget-object v13, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v13}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v13, v14}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v13

    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v12}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v9, v11, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 356
    new-instance v9, Laurabuyfix/FavLibView$SquircleDrawable;

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$800(Laurabuyfix/FavLibView;)I

    move-result v11

    iget-object v12, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v12}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-static {v12, v13}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {v9, v11, v12}, Laurabuyfix/FavLibView$SquircleDrawable;-><init>(IF)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v9, 0x3f7851ec    # 0.97f

    .line 358
    invoke-static {v6, v9}, Laurabuyfix/AuraUiKit;->press(Landroid/view/View;F)V

    .line 359
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v9, Landroid/widget/ImageView;

    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v14

    invoke-direct {v9, v14}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 362
    sget-object v14, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 363
    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$900(Laurabuyfix/FavLibView;)Z

    move-result v14

    if-eqz v14, :cond_0

    const v14, -0xd9d5cd

    goto :goto_0

    :cond_0
    const v14, -0x17140f

    :goto_0
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 364
    new-instance v14, Laurabuyfix/FavLibView$Adapter$1;

    invoke-direct {v14, v0}, Laurabuyfix/FavLibView$Adapter$1;-><init>(Laurabuyfix/FavLibView$Adapter;)V

    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v14, 0x1

    .line 373
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 374
    new-instance v15, Landroid/widget/FrameLayout;

    iget-object v3, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v3}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v15, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 375
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v9, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    new-instance v3, Landroid/widget/TextView;

    iget-object v13, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v13}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v13

    invoke-direct {v3, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41080000    # 8.5f

    .line 379
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 380
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v13, 0x11

    .line 381
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 382
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 383
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v13

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 384
    iget-object v13, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v13}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v13

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v13, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v13

    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v8, v10}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v10}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v3, v13, v8, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 385
    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$1000(Laurabuyfix/FavLibView;)I

    move-result v8

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v2}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v8, v11}, Laurabuyfix/FavLibView;->access$1100(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 386
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v11, 0x53

    invoke-direct {v8, v12, v12, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 389
    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 390
    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v7}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v7

    iput v7, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 391
    invoke-virtual {v15, v3, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v11, 0x42480000    # 50.0f

    invoke-static {v8, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v13, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v13}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v7, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 393
    invoke-virtual {v6, v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 396
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 397
    iget-object v8, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v8}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v8

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v8, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v8

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v11, v13}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    const/4 v13, 0x0

    invoke-virtual {v7, v8, v13, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 398
    new-instance v8, Landroid/widget/TextView;

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    invoke-direct {v8, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x41680000    # 14.5f

    .line 399
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 400
    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$1200(Laurabuyfix/FavLibView;)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v11, 0x1

    .line 401
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 402
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 403
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 404
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 405
    iget-object v14, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v14}, Laurabuyfix/FavLibView;->access$1300(Laurabuyfix/FavLibView;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 406
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 407
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 408
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 409
    iget-object v15, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v15}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v15

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v15, v2}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v2

    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 410
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    invoke-virtual {v7, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, 0x0

    invoke-direct {v2, v11, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 413
    invoke-virtual {v6, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    new-instance v2, Landroid/widget/TextView;

    iget-object v7, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v7}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v7

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u79fb\u51fa"

    .line 416
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41480000    # 12.5f

    .line 417
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v7, 0x11

    .line 418
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 419
    iget-object v7, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v7}, Laurabuyfix/FavLibView;->access$1000(Laurabuyfix/FavLibView;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 420
    new-instance v7, Laurabuyfix/FavLibView$SquircleDrawable;

    iget-object v10, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v10}, Laurabuyfix/FavLibView;->access$1000(Laurabuyfix/FavLibView;)I

    move-result v10

    const v11, 0xffffff

    and-int/2addr v10, v11

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$900(Laurabuyfix/FavLibView;)Z

    move-result v11

    if-eqz v11, :cond_1

    const/high16 v11, 0x26000000

    goto :goto_1

    :cond_1
    const/high16 v11, 0x1f000000

    :goto_1
    or-int/2addr v10, v11

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v11, v12}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-direct {v7, v10, v11}, Laurabuyfix/FavLibView$SquircleDrawable;-><init>(IF)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 421
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v10}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v10

    const/high16 v11, 0x42600000    # 56.0f

    invoke-static {v10, v11}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v10

    iget-object v11, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v11}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x42000000    # 32.0f

    invoke-static {v11, v12}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 422
    invoke-virtual {v6, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    iput-object v5, v4, Laurabuyfix/FavLibView$Holder;->root:Landroid/widget/LinearLayout;

    .line 425
    iput-object v9, v4, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    .line 426
    iput-object v3, v4, Laurabuyfix/FavLibView$Holder;->badge:Landroid/widget/TextView;

    .line 427
    iput-object v8, v4, Laurabuyfix/FavLibView$Holder;->title:Landroid/widget/TextView;

    .line 428
    iput-object v13, v4, Laurabuyfix/FavLibView$Holder;->artist:Landroid/widget/TextView;

    .line 429
    iput-object v2, v4, Laurabuyfix/FavLibView$Holder;->removeBtn:Landroid/widget/TextView;

    .line 430
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    goto :goto_2

    .line 433
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Laurabuyfix/FavLibView$Holder;

    move-object/from16 v5, p2

    .line 436
    :goto_2
    invoke-virtual/range {p0 .. p1}, Laurabuyfix/FavLibView$Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 439
    iget-object v3, v4, Laurabuyfix/FavLibView$Holder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Laurabuyfix/FavLib;->titleOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    iget-object v3, v4, Laurabuyfix/FavLibView$Holder;->artist:Landroid/widget/TextView;

    invoke-static {v2}, Laurabuyfix/FavLib;->artistOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    invoke-static {v2}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 442
    iget-object v6, v4, Laurabuyfix/FavLibView$Holder;->badge:Landroid/widget/TextView;

    invoke-static {v3}, Laurabuyfix/FavLib;->platformLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 443
    iget-object v3, v4, Laurabuyfix/FavLibView$Holder;->badge:Landroid/widget/TextView;

    iget-object v6, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v6}, Laurabuyfix/FavLibView;->access$900(Laurabuyfix/FavLibView;)Z

    move-result v6

    invoke-static {v2, v6}, Laurabuyfix/FavLib;->badgeColor(Ljava/lang/Object;Z)I

    move-result v6

    iget-object v7, v0, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {v7}, Laurabuyfix/FavLibView;->access$600(Laurabuyfix/FavLibView;)Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v7, v8}, Laurabuyfix/FavLibView;->access$700(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v6, v7}, Laurabuyfix/FavLibView;->access$1100(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 444
    invoke-static {v2}, Laurabuyfix/FavLib;->artworkOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 445
    iget-object v6, v4, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 446
    invoke-static {v3}, Laurabuyfix/CoverOverlay;->peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 448
    iget-object v3, v4, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_3

    .line 450
    :cond_3
    iget-object v6, v4, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 451
    new-instance v6, Laurabuyfix/FavLibView$Adapter$2;

    invoke-direct {v6, v0, v4, v3}, Laurabuyfix/FavLibView$Adapter$2;-><init>(Laurabuyfix/FavLibView$Adapter;Laurabuyfix/FavLibView$Holder;Ljava/lang/String;)V

    const/16 v7, 0xdc

    invoke-static {v3, v7, v6}, Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V

    .line 459
    :goto_3
    iget-object v3, v4, Laurabuyfix/FavLibView$Holder;->removeBtn:Landroid/widget/TextView;

    new-instance v6, Laurabuyfix/FavLibView$Adapter$3;

    invoke-direct {v6, v0, v2}, Laurabuyfix/FavLibView$Adapter$3;-><init>(Laurabuyfix/FavLibView$Adapter;Ljava/lang/Object;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    iget-object v2, v4, Laurabuyfix/FavLibView$Holder;->root:Landroid/widget/LinearLayout;

    new-instance v3, Laurabuyfix/FavLibView$Adapter$4;

    invoke-direct {v3, v0, v1}, Laurabuyfix/FavLibView$Adapter$4;-><init>(Laurabuyfix/FavLibView$Adapter;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 470
    :cond_4
    invoke-direct {v0, v5, v1}, Laurabuyfix/FavLibView$Adapter;->animRow(Landroid/view/View;I)V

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

    .line 341
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter;->data:Ljava/util/List;

    invoke-virtual {p0}, Laurabuyfix/FavLibView$Adapter;->notifyDataSetChanged()V

    return-void
.end method
