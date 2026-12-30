.class public final Laurabuyfix/ScrollFeel;
.super Ljava/lang/Object;
.source "ScrollFeel.java"


# static fields
.field private static final sAttached:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/ScrollFeel;->sAttached:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;I)Landroid/widget/TextView;
    .registers 2

    .line 12
    invoke-static {p0, p1}, Laurabuyfix/ScrollFeel;->findTitle(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public static attachActivity(Landroid/app/Activity;)V
    .registers 2

    if-eqz p0, :cond_15

    .line 18
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_15

    .line 20
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    .line 21
    invoke-static {p0, v0}, Laurabuyfix/ScrollFeel;->walk(Landroid/view/View;I)V
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_15

    :catchall_15
    :cond_15
    :goto_15
    return-void
.end method

.method private static attachScroll(Landroid/widget/ScrollView;)V
    .registers 3

    .line 37
    sget-object v0, Laurabuyfix/ScrollFeel;->sAttached:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 38
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    monitor-exit v0

    return-void

    .line 39
    :cond_b
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_22

    .line 42
    :try_start_11
    new-instance v0, Laurabuyfix/ScrollFeel$1;

    invoke-direct {v0, p0}, Laurabuyfix/ScrollFeel$1;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 83
    new-instance v0, Laurabuyfix/ScrollFeel$2;

    invoke-direct {v0, p0}, Laurabuyfix/ScrollFeel$2;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_21

    :catchall_21
    return-void

    :catchall_22
    move-exception p0

    .line 40
    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static findTitle(Landroid/view/View;I)Landroid/widget/TextView;
    .registers 7

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-le p1, v0, :cond_6

    return-object v1

    .line 105
    :cond_6
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_20

    .line 106
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 107
    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Laurabuyfix/UiScale;->textPx(Landroid/content/Context;F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_20

    return-object v0

    .line 109
    :cond_20
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3d

    .line 110
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 111
    :goto_27
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3d

    .line 112
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Laurabuyfix/ScrollFeel;->findTitle(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_3a

    return-object v2

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_3d
    return-object v1
.end method

.method private static walk(Landroid/view/View;I)V
    .registers 6

    if-eqz p0, :cond_2f

    const/16 v0, 0xc

    if-le p1, v0, :cond_7

    goto :goto_2f

    .line 27
    :cond_7
    instance-of v0, p0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_11

    move-object v0, p0

    check-cast v0, Landroid/widget/ScrollView;

    invoke-static {v0}, Laurabuyfix/ScrollFeel;->attachScroll(Landroid/widget/ScrollView;)V

    .line 28
    :cond_11
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 29
    check-cast p0, Landroid/view/ViewGroup;

    .line 30
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_20

    move v0, v1

    :cond_20
    const/4 v1, 0x0

    :goto_21
    if-ge v1, v0, :cond_2f

    .line 32
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Laurabuyfix/ScrollFeel;->walk(Landroid/view/View;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :cond_2f
    :goto_2f
    return-void
.end method
