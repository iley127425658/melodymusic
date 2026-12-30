.class final Laurabuyfix/BuyAnim$BackCb;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BackCb"
.end annotation


# instance fields
.field private final actRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final rootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .line 580
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 581
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Laurabuyfix/BuyAnim$BackCb;->actRef:Ljava/lang/ref/WeakReference;

    .line 582
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Laurabuyfix/BuyAnim$BackCb;->rootRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private act()Landroid/app/Activity;
    .locals 0

    .line 585
    iget-object p0, p0, Laurabuyfix/BuyAnim$BackCb;->actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    return-object p0
.end method

.method private root()Landroid/view/View;
    .locals 2

    .line 587
    iget-object v0, p0, Laurabuyfix/BuyAnim$BackCb;->rootRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_0

    .line 588
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 590
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object p0

    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    .line 591
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :catchall_0
    :cond_0
    return-object v0
.end method


# virtual methods
.method public onBackCancelled()V
    .locals 10

    .line 633
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 634
    :try_start_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1800()Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 635
    invoke-static {v1}, Laurabuyfix/BuyAnim;->access$1802(Z)Z

    .line 636
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->root()Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    .line 637
    monitor-exit v0

    return-void

    .line 638
    :cond_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$000()F

    move-result v3

    const/4 v4, 0x0

    const-wide/16 v5, 0x1cc

    const-wide/16 v7, 0x82

    .line 639
    invoke-static {v5, v6, v3, v7, v8}, Laurabuyfix/ReportUi;->remainMs(JFJ)J

    move-result-wide v5

    long-to-float v1, v5

    invoke-static {}, Laurabuyfix/BuyAnim;->access$2000()F

    move-result v5

    const v6, 0x3e99999a    # 0.3f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v1, v5

    float-to-long v5, v1

    const-wide/16 v7, 0x78

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    sget-object v7, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    const/4 v8, 0x0

    new-instance v9, Laurabuyfix/BuyAnim$BackCb$1;

    invoke-direct {v9, p0, v2}, Laurabuyfix/BuyAnim$BackCb$1;-><init>(Laurabuyfix/BuyAnim$BackCb;Landroid/view/View;)V

    invoke-static/range {v2 .. v9}, Laurabuyfix/BuyAnim;->access$2500(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;

    .line 642
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method

.method public onBackFinished()V
    .locals 4

    .line 649
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 650
    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 651
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 652
    :try_start_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1900()Z

    move-result v2

    if-eqz v2, :cond_1

    monitor-exit v1

    return-void

    :cond_1
    const/4 v2, 0x1

    .line 653
    invoke-static {v2}, Laurabuyfix/BuyAnim;->access$1902(Z)Z

    const/4 v2, 0x0

    .line 654
    invoke-static {v2}, Laurabuyfix/BuyAnim;->access$1802(Z)Z

    .line 655
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 656
    :try_start_2
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->root()Landroid/view/View;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/BuyAnim;->access$2600(Landroid/app/Activity;Landroid/view/View;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 655
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_2
    :goto_0
    return-void

    .line 658
    :catchall_1
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$1700(Landroid/app/Activity;)V

    :goto_1
    return-void
.end method

.method public onBackInvoked()V
    .locals 4

    .line 664
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 665
    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 666
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 667
    :try_start_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1900()Z

    move-result v2

    if-eqz v2, :cond_1

    monitor-exit v1

    return-void

    :cond_1
    const/4 v2, 0x1

    .line 668
    invoke-static {v2}, Laurabuyfix/BuyAnim;->access$1902(Z)Z

    const/4 v2, 0x0

    .line 669
    invoke-static {v2}, Laurabuyfix/BuyAnim;->access$1802(Z)Z

    .line 670
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 671
    :try_start_2
    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$2300(Landroid/content/Context;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v1, :cond_2

    .line 672
    :try_start_3
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_4
    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$1700(Landroid/app/Activity;)V

    :goto_0
    return-void

    .line 675
    :cond_2
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->root()Landroid/view/View;

    move-result-object v1

    .line 676
    invoke-static {}, Laurabuyfix/BuyAnim;->access$000()F

    move-result v2

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_3

    const-wide/16 v2, 0x140

    .line 677
    invoke-static {v0, v1, v2, v3}, Laurabuyfix/BuyAnim;->access$2600(Landroid/app/Activity;Landroid/view/View;J)V

    goto :goto_2

    :cond_3
    const-wide/16 v2, 0xc8

    .line 679
    invoke-static {v0, v1, v2, v3}, Laurabuyfix/BuyAnim;->access$2600(Landroid/app/Activity;Landroid/view/View;J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 670
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_4
    :goto_1
    return-void

    .line 682
    :catchall_2
    :try_start_7
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    :cond_5
    :goto_2
    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
    .locals 2

    .line 620
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 621
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1800()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {}, Laurabuyfix/BuyAnim;->access$1900()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 622
    :cond_0
    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$2200(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$2300(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_2

    .line 623
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 624
    :goto_0
    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$2400(Landroid/content/Context;)F

    move-result v0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_3

    move p1, v0

    .line 626
    :cond_3
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->root()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    const/4 v0, 0x0

    .line 627
    invoke-static {p0, p1, v0}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_4
    :goto_1
    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
    .locals 3

    .line 599
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->act()Landroid/app/Activity;

    move-result-object p1

    .line 600
    invoke-direct {p0}, Laurabuyfix/BuyAnim$BackCb;->root()Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_3

    if-eqz p0, :cond_3

    .line 601
    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Laurabuyfix/BuyAnim;->access$700()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 602
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 603
    :try_start_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1100()V

    const/4 v1, 0x1

    .line 604
    invoke-static {v1}, Laurabuyfix/BuyAnim;->access$1802(Z)Z

    const/4 v1, 0x0

    .line 605
    invoke-static {v1}, Laurabuyfix/BuyAnim;->access$1902(Z)Z

    .line 606
    invoke-static {}, Laurabuyfix/BuyAnim;->access$2000()F

    move-result v2

    invoke-static {p1, v2}, Laurabuyfix/BuyAnim;->access$2100(Landroid/content/Context;F)V

    .line 607
    invoke-static {p1, p0}, Laurabuyfix/BuyAnim;->access$1300(Landroid/app/Activity;Landroid/view/View;)V

    .line 608
    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$1200(Landroid/view/View;)V

    .line 609
    invoke-static {p1}, Laurabuyfix/BuyAnim;->access$2200(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p1}, Laurabuyfix/BuyAnim;->access$2300(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 612
    :cond_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$000()F

    move-result p1

    invoke-static {p0, p1, v1}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 610
    invoke-static {p0, p1, v1}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V

    .line 614
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    :goto_2
    return-void
.end method
