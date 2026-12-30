.class final Laurabuyfix/SwipeNext$Holder;
.super Ljava/lang/Object;
.source "SwipeNext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SwipeNext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Holder"
.end annotation


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field bgMod:Ljava/lang/Object;

.field boundSong:Ljava/lang/Object;

.field deltaCb:Ljava/lang/Object;

.field density:F

.field gen:I

.field hapticFired:Z

.field holdAnim:Landroid/animation/ValueAnimator;

.field layerMod:Ljava/lang/Object;

.field mGetVal:Ljava/lang/reflect/Method;

.field mSetVal:Ljava/lang/reflect/Method;

.field offState:Ljava/lang/Object;

.field revealAlpha:F

.field rowW:F

.field song:Ljava/lang/Object;

.field stopCd2:Ljava/lang/Object;

.field v50:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 110
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->rowW:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 111
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->density:F

    .line 114
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    const/4 v0, 0x0

    .line 115
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->gen:I

    .line 116
    iput-boolean v0, p0, Laurabuyfix/SwipeNext$Holder;->hapticFired:Z

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/SwipeNext$1;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Laurabuyfix/SwipeNext$Holder;-><init>()V

    return-void
.end method


# virtual methods
.method dp(F)F
    .registers 3

    .line 138
    iget v0, p0, Laurabuyfix/SwipeNext$Holder;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method getOff()F
    .registers 5

    const/4 v0, 0x0

    .line 120
    :try_start_1
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->mGetVal:Ljava/lang/reflect/Method;

    iget-object v2, p0, Laurabuyfix/SwipeNext$Holder;->offState:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 121
    instance-of v2, v1, Ljava/lang/Float;

    if-eqz v2, :cond_14

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return v0
.end method

.method setOff(F)V
    .registers 4

    .line 130
    :try_start_0
    iget v0, p0, Laurabuyfix/SwipeNext$Holder;->density:F

    const/high16 v1, -0x3f400000    # -6.0f

    mul-float/2addr v0, v1

    cmpg-float v1, p1, v0

    if-gez v1, :cond_a

    move p1, v0

    .line 132
    :cond_a
    iget-object v0, p0, Laurabuyfix/SwipeNext$Holder;->mSetVal:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->offState:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method
