.class public final Laurabuyfix/SingSettingsPanel;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/SingSettingsPanel$ShowTask;
    }
.end annotation


# static fields
.field private static final C_BLUE:I = -0xe57701

.field private static final C_CARD:I = -0xe2e1de

.field private static final C_DIVIDER:I = -0xcfcec8

.field private static final C_GROUP:I = -0x756950

.field private static final C_SUB:I = -0x5d5b54

.field private static final C_TEXT:I = -0x1

.field private static final C_TRACK:I = -0xc5c4be

.field private static final MODES:[F

.field private static final MODE_ITEMS:[Ljava/lang/String;

.field private static final MODE_SHORT:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SingSettingsPanel"

.field private static sDownX:F

.field private static sDownY:F

.field private static sLastView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sLongFired:Z

.field private static sPending:Z

.field private static sRun:Ljava/lang/Runnable;


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final ctx:Landroid/content/Context;

.field private final density:F

.field private final dialog:Landroid/app/Dialog;

.field private expandBox:Landroid/widget/LinearLayout;

.field private modeValueText:Landroid/widget/TextView;

.field private strengthBar:Landroid/widget/SeekBar;

.field private strengthValueText:Landroid/widget/TextView;

.field private swLoud:Landroid/widget/Switch;

.field private swMaster:Landroid/widget/Switch;

.field private swRemember:Landroid/widget/Switch;

.field private swSmooth:Landroid/widget/Switch;

.field private updating:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 62
    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Laurabuyfix/SingSettingsPanel;->MODES:[F

    .line 63
    const-string v0, "\u8ddf\u5531\u6a21\u5f0f\uff08\u4eba\u58f0\u51cf\u534a\uff09"

    const-string v1, "\u7eaf\u4eba\u58f0\uff08\u63d0\u53d6\u4eba\u58f0\uff09"

    const-string v2, "\u7eaf\u4f34\u594f\uff08\u6d88\u9664\u4eba\u58f0\uff09"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/SingSettingsPanel;->MODE_ITEMS:[Ljava/lang/String;

    .line 66
    const-string v0, "\u8ddf\u5531"

    const-string v1, "\u7eaf\u4eba\u58f0"

    const-string v2, "\u7eaf\u4f34\u594f"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/SingSettingsPanel;->MODE_SHORT:[Ljava/lang/String;

    .line 68
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/SingSettingsPanel;->sPending:Z

    .line 69
    sput-boolean v0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    .line 70
    const/4 v0, 0x0

    sput v0, Laurabuyfix/SingSettingsPanel;->sDownX:F

    .line 71
    sput v0, Laurabuyfix/SingSettingsPanel;->sDownY:F

    .line 72
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    .line 73
    sput-object v0, Laurabuyfix/SingSettingsPanel;->sLastView:Ljava/lang/ref/WeakReference;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f400000    # 0.75f
        0x0
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    .line 151
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Laurabuyfix/SingSettingsPanel;->density:F

    .line 152
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x103022e

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Laurabuyfix/SingSettingsPanel;->dialog:Landroid/app/Dialog;

    .line 153
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 154
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 36
    sget-object v0, Laurabuyfix/SingSettingsPanel;->sLastView:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1000(Laurabuyfix/SingSettingsPanel;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->updateStatusLabelsOnly()V

    return-void
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 36
    sput-boolean p0, Laurabuyfix/SingSettingsPanel;->sPending:Z

    return p0
.end method

.method static synthetic access$1100(Laurabuyfix/SingSettingsPanel;)Landroid/widget/Switch;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->swLoud:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1200(Laurabuyfix/SingSettingsPanel;)Landroid/widget/Switch;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->swRemember:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1300(Laurabuyfix/SingSettingsPanel;)Landroid/widget/Switch;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->swSmooth:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1400()[F
    .locals 1

    .line 36
    sget-object v0, Laurabuyfix/SingSettingsPanel;->MODES:[F

    return-object v0
.end method

.method static synthetic access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1600(Laurabuyfix/SingSettingsPanel;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->anim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$1602(Laurabuyfix/SingSettingsPanel;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 36
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel;->anim:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 36
    sget-boolean v0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 36
    sput-boolean p0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    return p0
.end method

.method static synthetic access$300(Laurabuyfix/SingSettingsPanel;)Landroid/app/Dialog;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$400(Laurabuyfix/SingSettingsPanel;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Laurabuyfix/SingSettingsPanel;->updating:Z

    return p0
.end method

.method static synthetic access$500(Laurabuyfix/SingSettingsPanel;)Landroid/content/Context;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Laurabuyfix/SingSettingsPanel;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->refreshState()V

    return-void
.end method

.method static synthetic access$700(Laurabuyfix/SingSettingsPanel;ZZ)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Laurabuyfix/SingSettingsPanel;->animateExpand(ZZ)V

    return-void
.end method

.method static synthetic access$800(Laurabuyfix/SingSettingsPanel;)Landroid/widget/Switch;
    .locals 0

    .line 36
    iget-object p0, p0, Laurabuyfix/SingSettingsPanel;->swMaster:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$900(Laurabuyfix/SingSettingsPanel;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->showModePicker()V

    return-void
.end method

.method private animateExpand(ZZ)V
    .locals 7

    .line 437
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 438
    :try_start_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 439
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/SingSettingsPanel;->anim:Landroid/animation/ValueAnimator;

    .line 441
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-nez p2, :cond_9

    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->cardWidthReady()Z

    move-result p2

    if-nez p2, :cond_1

    goto/16 :goto_4

    .line 449
    :cond_1
    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->cardInnerWidth()I

    move-result p2

    .line 450
    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    .line 451
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 452
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 450
    invoke-virtual {v2, p2, v3}, Landroid/widget/LinearLayout;->measure(II)V

    .line 453
    iget-object p2, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p2

    const/4 v2, 0x1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 454
    iget-object v3, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 455
    iget-object v4, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v1

    .line 456
    :goto_1
    if-gtz v4, :cond_4

    if-eqz p1, :cond_3

    move v4, v1

    goto :goto_2

    :cond_3
    move v4, p2

    .line 457
    :cond_4
    :goto_2
    mul-int/lit8 v5, p2, 0x2

    if-le v4, v5, :cond_5

    move v4, p2

    .line 459
    :cond_5
    if-eqz p1, :cond_7

    .line 460
    iget-object v5, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 461
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 462
    iget-object v5, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget-object v5, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    if-nez p2, :cond_6

    goto :goto_3

    :cond_6
    int-to-float v0, v4

    int-to-float v6, p2

    div-float/2addr v0, v6

    :goto_3
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 466
    :cond_7
    const/4 v0, 0x2

    new-array v0, v0, [I

    aput v4, v0, v1

    if-eqz p1, :cond_8

    move v1, p2

    :cond_8
    aput v1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 467
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 468
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 469
    new-instance v1, Laurabuyfix/SingSettingsPanel$14;

    invoke-direct {v1, p0, v3, p2}, Laurabuyfix/SingSettingsPanel$14;-><init>(Laurabuyfix/SingSettingsPanel;Landroid/widget/LinearLayout$LayoutParams;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 477
    new-instance p2, Laurabuyfix/SingSettingsPanel$15;

    invoke-direct {p2, p0, v3, p1}, Laurabuyfix/SingSettingsPanel$15;-><init>(Laurabuyfix/SingSettingsPanel;Landroid/widget/LinearLayout$LayoutParams;Z)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 490
    iput-object v0, p0, Laurabuyfix/SingSettingsPanel;->anim:Landroid/animation/ValueAnimator;

    .line 491
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 492
    return-void

    .line 442
    :cond_9
    :goto_4
    iget-object p2, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_a

    goto :goto_5

    :cond_a
    const/16 v1, 0x8

    :goto_5
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 443
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 444
    const/4 p2, -0x2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 445
    iget-object p2, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 447
    return-void
.end method

.method private static cancelPending(Landroid/view/View;)V
    .locals 1

    .line 123
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/SingSettingsPanel;->sPending:Z

    .line 124
    sget-object v0, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 125
    :cond_0
    return-void
.end method

.method private cardInnerWidth()I
    .locals 4

    .line 499
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 500
    const/16 v1, 0x64

    invoke-direct {p0, v1}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private cardWidthReady()Z
    .locals 1

    .line 495
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private divider()Landroid/view/View;
    .locals 5

    .line 213
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 214
    const v1, -0xcfcec8

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 215
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 216
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 217
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 156
    int-to-float p1, p1

    iget v0, p0, Laurabuyfix/SingSettingsPanel;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private newSwitch()Landroid/widget/Switch;
    .locals 6

    .line 176
    new-instance v0, Landroid/widget/Switch;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 177
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setShowText(Z)V

    .line 178
    new-instance v2, Landroid/content/res/ColorStateList;

    const v3, 0x10100a0

    filled-new-array {v3}, [I

    move-result-object v4

    new-array v5, v1, [I

    filled-new-array {v4, v5}, [[I

    move-result-object v4

    const/4 v5, -0x1

    filled-new-array {v5, v5}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 181
    new-instance v2, Landroid/content/res/ColorStateList;

    filled-new-array {v3}, [I

    move-result-object v3

    new-array v4, v1, [I

    filled-new-array {v3, v4}, [[I

    move-result-object v3

    const v4, -0xe57701

    const v5, -0xaaa9a2

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 184
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v3

    const/16 v4, 0x1e

    invoke-direct {p0, v4}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    const/16 v3, 0xc

    invoke-direct {p0, v3}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 186
    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    return-object v0
.end method

.method public static onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 76
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 78
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 79
    const/4 v2, 0x1

    if-nez v1, :cond_2

    .line 80
    sput-boolean v0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    .line 81
    sput-boolean v2, Laurabuyfix/SingSettingsPanel;->sPending:Z

    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sput v1, Laurabuyfix/SingSettingsPanel;->sDownX:F

    .line 83
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sput p1, Laurabuyfix/SingSettingsPanel;->sDownY:F

    .line 84
    sget-object p1, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    if-nez p1, :cond_1

    .line 85
    new-instance p1, Laurabuyfix/SingSettingsPanel$1;

    invoke-direct {p1}, Laurabuyfix/SingSettingsPanel$1;-><init>()V

    sput-object p1, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    .line 97
    :cond_1
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Laurabuyfix/SingSettingsPanel;->sLastView:Ljava/lang/ref/WeakReference;

    .line 98
    sget-object p1, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 99
    sget-object p1, Laurabuyfix/SingSettingsPanel;->sRun:Ljava/lang/Runnable;

    const-wide/16 v1, 0x208

    invoke-virtual {p0, p1, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 100
    return v0

    .line 102
    :cond_2
    const/4 v3, 0x2

    if-ne v1, v3, :cond_6

    .line 103
    sget-boolean v1, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    if-eqz v1, :cond_3

    return v2

    .line 104
    :cond_3
    sget-boolean v1, Laurabuyfix/SingSettingsPanel;->sPending:Z

    if-eqz v1, :cond_5

    .line 105
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    .line 106
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sget v3, Laurabuyfix/SingSettingsPanel;->sDownX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v1

    if-gtz v2, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sget v2, Laurabuyfix/SingSettingsPanel;->sDownY:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_5

    :cond_4
    invoke-static {p0}, Laurabuyfix/SingSettingsPanel;->cancelPending(Landroid/view/View;)V

    .line 108
    :cond_5
    return v0

    .line 110
    :cond_6
    if-eq v1, v2, :cond_8

    const/4 p1, 0x3

    if-ne v1, p1, :cond_7

    goto :goto_0

    .line 118
    :cond_7
    goto :goto_1

    .line 111
    :cond_8
    :goto_0
    invoke-static {p0}, Laurabuyfix/SingSettingsPanel;->cancelPending(Landroid/view/View;)V

    .line 112
    sget-boolean p0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z

    .line 113
    sput-boolean v0, Laurabuyfix/SingSettingsPanel;->sLongFired:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    return p0

    .line 116
    :catchall_0
    move-exception p0

    .line 117
    const-string p1, "SingSettingsPanel"

    const-string v1, "onTouch error"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    :goto_1
    return v0

    .line 76
    :cond_9
    :goto_2
    return v0
.end method

.method private refreshState()V
    .locals 4

    .line 522
    const/4 v0, 0x1

    iput-boolean v0, p0, Laurabuyfix/SingSettingsPanel;->updating:Z

    .line 524
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-static {v1}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    .line 525
    invoke-static {}, Laurabuyfix/SingFxConfig;->isMasterOn()Z

    move-result v1

    .line 526
    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->swMaster:Landroid/widget/Switch;

    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 527
    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->swLoud:Landroid/widget/Switch;

    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/SingFxConfig;->isLoudComp(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 528
    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->swRemember:Landroid/widget/Switch;

    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/SingFxConfig;->isRememberPos(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 529
    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->swSmooth:Landroid/widget/Switch;

    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/SingFxConfig;->isSmoothRamp(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 531
    nop

    .line 532
    :try_start_1
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const/high16 v1, 0x3f000000    # 0.5f

    .line 533
    :goto_0
    :try_start_2
    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v3, 0x43480000    # 200.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 534
    invoke-direct {p0}, Laurabuyfix/SingSettingsPanel;->updateStatusLabelsOnly()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 535
    :catchall_1
    move-exception v1

    .line 536
    :try_start_3
    const-string v2, "SingSettingsPanel"

    const-string v3, "refreshState failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 538
    :goto_1
    iput-boolean v0, p0, Laurabuyfix/SingSettingsPanel;->updating:Z

    .line 539
    nop

    .line 540
    return-void

    .line 538
    :catchall_2
    move-exception v1

    iput-boolean v0, p0, Laurabuyfix/SingSettingsPanel;->updating:Z

    .line 539
    throw v1
.end method

.method private roundBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 169
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 170
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 171
    invoke-direct {p0, p2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 172
    return-object v0
.end method

.method public static show(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method private showInternal()V
    .locals 16

    .line 222
    move-object/from16 v0, p0

    iget-object v1, v0, Laurabuyfix/SingSettingsPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 223
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 224
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 225
    const/16 v3, 0x50

    invoke-virtual {v1, v3}, Landroid/view/Window;->setGravity(I)V

    .line 228
    :cond_0
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 229
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 230
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 231
    const v6, -0xefeeec

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 232
    const/16 v6, 0x1c

    invoke-direct {v0, v6}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v6

    int-to-float v6, v6

    .line 233
    const/16 v7, 0x8

    new-array v8, v7, [F

    aput v6, v8, v2

    aput v6, v8, v4

    const/4 v9, 0x2

    aput v6, v8, v9

    const/4 v9, 0x3

    aput v6, v8, v9

    const/4 v6, 0x4

    const/4 v9, 0x0

    aput v9, v8, v6

    const/4 v10, 0x5

    aput v9, v8, v10

    const/4 v10, 0x6

    aput v9, v8, v10

    const/4 v11, 0x7

    aput v9, v8, v11

    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 234
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 235
    const/16 v5, 0x12

    invoke-direct {v0, v5}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v11

    invoke-direct {v0, v5}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v12

    const/16 v13, 0x1e

    invoke-direct {v0, v13}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v13

    invoke-virtual {v3, v8, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 237
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v11, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v8, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 240
    const-string v11, "\u4eba\u58f0\u5206\u79bb"

    const/high16 v12, 0x41a00000    # 20.0f

    const/4 v13, -0x1

    invoke-direct {v0, v11, v12, v13, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v2, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    const-string v11, "\u5b8c\u6210"

    const/high16 v12, 0x41700000    # 15.0f

    const v15, -0xe57701

    invoke-direct {v0, v11, v12, v15, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 242
    const/16 v15, 0x11

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 243
    const/16 v15, 0xc

    invoke-direct {v0, v15}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v12

    invoke-direct {v0, v10}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v15

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v6

    invoke-direct {v0, v10}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v9

    invoke-virtual {v11, v12, v15, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 244
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 245
    new-instance v6, Laurabuyfix/SingSettingsPanel$2;

    invoke-direct {v6, v0}, Laurabuyfix/SingSettingsPanel$2;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    const-string v6, "\u667a\u80fd\u5206\u79bb"

    const/high16 v8, 0x41600000    # 14.0f

    const v9, -0x756950

    invoke-direct {v0, v6, v8, v9, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 252
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 254
    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v12

    const/16 v15, 0xe

    invoke-direct {v0, v15}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v10

    const/16 v9, 0xa

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v7

    invoke-virtual {v11, v12, v10, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 255
    invoke-virtual {v3, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 258
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 259
    const v7, -0xe2e1de

    const/16 v10, 0x18

    invoke-direct {v0, v7, v10}, Laurabuyfix/SingSettingsPanel;->roundBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    invoke-direct {v0, v5}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v7

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v9

    invoke-direct {v0, v5}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v5

    invoke-direct {v0, v15}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v10

    invoke-virtual {v6, v7, v9, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->newSwitch()Landroid/widget/Switch;

    move-result-object v5

    iput-object v5, v0, Laurabuyfix/SingSettingsPanel;->swMaster:Landroid/widget/Switch;

    .line 263
    new-instance v7, Laurabuyfix/SingSettingsPanel$3;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$3;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 271
    const-string v5, "\u672c\u5730\u5b9e\u65f6 AI \u5206\u79bb\u4eba\u58f0\u4e0e\u4f34\u594f\uff0c\u5173\u95ed\u65f6\u5e73\u6ed1\u6062\u590d\u539f\u58f0\u76f4\u901a"

    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->swMaster:Landroid/widget/Switch;

    const-string v9, "\u4eba\u58f0\u4f34\u594f\u5206\u79bb"

    invoke-direct {v0, v9, v5, v7}, Laurabuyfix/SingSettingsPanel;->toggleRow(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    new-instance v7, Laurabuyfix/SingSettingsPanel$4;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$4;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    .line 277
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 279
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->divider()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 283
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 284
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 285
    const/4 v7, 0x4

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v9

    const/16 v10, 0xf

    invoke-direct {v0, v10}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v10

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v11

    const/16 v7, 0xc

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v12

    invoke-virtual {v5, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 286
    const-string v7, "\u5206\u79bb\u6a21\u5f0f"

    const/high16 v9, 0x41880000    # 17.0f

    invoke-direct {v0, v7, v9, v13, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 290
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 291
    const-string v10, ""

    const v11, -0x5d5b54

    invoke-direct {v0, v10, v8, v11, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Laurabuyfix/SingSettingsPanel;->modeValueText:Landroid/widget/TextView;

    .line 292
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    const-string v10, "\u25be"

    const/high16 v12, 0x41700000    # 15.0f

    invoke-direct {v0, v10, v12, v11, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 294
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 295
    const/16 v15, 0x8

    invoke-direct {v0, v15}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v11

    invoke-virtual {v12, v11, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 296
    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 299
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 300
    new-instance v7, Laurabuyfix/SingSettingsPanel$5;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$5;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->divider()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    const/4 v7, 0x4

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v10

    const/16 v11, 0xc

    invoke-direct {v0, v11}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v11

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v12

    const/16 v7, 0x8

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v15

    invoke-virtual {v5, v10, v11, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 312
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 314
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 315
    const-string v10, "\u5206\u79bb\u65b9\u5411\u4e0e\u5f3a\u5ea6"

    invoke-direct {v0, v10, v9, v13, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    const-string v9, ""

    const v10, -0x756950

    invoke-direct {v0, v9, v8, v10, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Laurabuyfix/SingSettingsPanel;->strengthValueText:Landroid/widget/TextView;

    .line 317
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    const-string v7, "\u5411\u4eba\u58f0\u62d6\u52a8\u4fdd\u7559\u4eba\u58f0\uff0c\u5411\u4f34\u594f\u62d6\u52a8\u6d88\u9664\u4eba\u58f0\uff0c\u4e2d\u95f4\u4e3a\u539f\u58f0\u76f4\u901a"

    const/high16 v8, 0x41500000    # 13.0f

    const v9, -0x5d5b54

    invoke-direct {v0, v7, v8, v9, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 321
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 323
    const/4 v9, 0x4

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v10

    const/4 v9, 0x6

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v9

    invoke-virtual {v8, v2, v10, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 324
    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v7, Landroid/widget/SeekBar;

    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    .line 327
    const/16 v8, 0xc8

    invoke-virtual {v7, v8}, Landroid/widget/SeekBar;->setMax(I)V

    .line 328
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    const v8, -0xe57701

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 329
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 330
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    const v8, -0xc5c4be

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 331
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    new-instance v8, Laurabuyfix/SingSettingsPanel$6;

    invoke-direct {v8, v0}, Laurabuyfix/SingSettingsPanel$6;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v7, v8}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 340
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 342
    const/4 v8, 0x4

    invoke-direct {v0, v8}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v8

    invoke-virtual {v7, v2, v8, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 343
    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->strengthBar:Landroid/widget/SeekBar;

    invoke-virtual {v5, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 346
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    const-string v8, "\u4eba\u58f0"

    const/high16 v9, 0x41300000    # 11.0f

    const v10, -0x756950

    invoke-direct {v0, v8, v9, v10, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 348
    const v11, 0x800003

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 349
    const-string v11, "\u539f\u58f0"

    invoke-direct {v0, v11, v9, v10, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 350
    const/16 v12, 0x11

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 351
    const-string v12, "\u4f34\u594f"

    invoke-direct {v0, v12, v9, v10, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 352
    const v10, 0x800005

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 353
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    iget-object v7, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->divider()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 361
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->newSwitch()Landroid/widget/Switch;

    move-result-object v5

    iput-object v5, v0, Laurabuyfix/SingSettingsPanel;->swLoud:Landroid/widget/Switch;

    .line 362
    new-instance v7, Laurabuyfix/SingSettingsPanel$7;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$7;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 368
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    const-string v7, "\u6d88\u4eba\u58f0\u540e\u5e73\u6ed1\u8865\u507f\u4f34\u594f\u611f\u77e5\u54cd\u5ea6\uff0c\u907f\u514d\u53d8\u8584\u53d8\u5c0f\uff08\u5185\u7f6e\u9632\u524a\u6ce2\u4fdd\u62a4\uff09"

    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->swLoud:Landroid/widget/Switch;

    const-string v9, "\u54cd\u5ea6\u5e73\u8861"

    invoke-direct {v0, v9, v7, v8}, Laurabuyfix/SingSettingsPanel;->toggleRow(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 369
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    new-instance v7, Laurabuyfix/SingSettingsPanel$8;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$8;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->newSwitch()Landroid/widget/Switch;

    move-result-object v5

    iput-object v5, v0, Laurabuyfix/SingSettingsPanel;->swRemember:Landroid/widget/Switch;

    .line 374
    new-instance v7, Laurabuyfix/SingSettingsPanel$9;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$9;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 380
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    const-string v7, "\u5f00\u542f\u5f00\u5173\u65f6\u4f18\u5148\u6062\u590d\u4e0a\u6b21\u975e\u4e2d\u70b9\u4f4d\u7f6e\uff1b\u5173\u95ed\u5219\u56fa\u5b9a\u4f7f\u7528\u6240\u9009\u5206\u79bb\u6a21\u5f0f"

    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->swRemember:Landroid/widget/Switch;

    const-string v9, "\u8bb0\u5fc6\u624b\u52a8\u4f4d\u7f6e"

    invoke-direct {v0, v9, v7, v8}, Laurabuyfix/SingSettingsPanel;->toggleRow(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    new-instance v7, Laurabuyfix/SingSettingsPanel$10;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$10;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 385
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->newSwitch()Landroid/widget/Switch;

    move-result-object v5

    iput-object v5, v0, Laurabuyfix/SingSettingsPanel;->swSmooth:Landroid/widget/Switch;

    .line 386
    new-instance v7, Laurabuyfix/SingSettingsPanel$11;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$11;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 392
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    const-string v7, "\u5207\u6362\u6a21\u5f0f\u548c\u62d6\u52a8\u6bd4\u4f8b\u65f6\u5e73\u6ed1\u6de1\u5165\u6de1\u51fa\uff1b\u5173\u95ed\u5219\u5feb\u901f\u54cd\u5e94"

    iget-object v8, v0, Laurabuyfix/SingSettingsPanel;->swSmooth:Landroid/widget/Switch;

    const-string v9, "\u5e73\u6ed1\u8fc7\u6e21"

    invoke-direct {v0, v9, v7, v8}, Laurabuyfix/SingSettingsPanel;->toggleRow(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    new-instance v7, Laurabuyfix/SingSettingsPanel$12;

    invoke-direct {v7, v0}, Laurabuyfix/SingSettingsPanel$12;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 397
    iget-object v5, v0, Laurabuyfix/SingSettingsPanel;->expandBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    const-string v5, "\u5c0f\u8d34\u58eb\uff1a\u5728\u64ad\u653e\u9875\u957f\u6309\u4eba\u58f0/\u4f34\u594f\u80f6\u56ca\u53ef\u968f\u65f6\u6253\u5f00\u672c\u9762\u677f\uff0c\u76f4\u63a5\u5de6\u53f3\u62d6\u52a8\u80f6\u56ca\u4e5f\u80fd\u5fae\u8c03\u6bd4\u4f8b"

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x5d5b54

    invoke-direct {v0, v5, v6, v7, v2}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 401
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 403
    const/16 v7, 0x8

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v8

    const/16 v9, 0xe

    invoke-direct {v0, v9}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v7

    invoke-virtual {v6, v8, v9, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 404
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v6, v0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 408
    invoke-virtual {v5, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 409
    iget-object v2, v0, Laurabuyfix/SingSettingsPanel;->dialog:Landroid/app/Dialog;

    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v2, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 410
    iget-object v2, v0, Laurabuyfix/SingSettingsPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 411
    if-eqz v1, :cond_1

    invoke-virtual {v1, v13, v14}, Landroid/view/Window;->setLayout(II)V

    .line 413
    :cond_1
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingSettingsPanel;->refreshState()V

    .line 414
    invoke-static {}, Laurabuyfix/SingFxConfig;->isMasterOn()Z

    move-result v1

    invoke-direct {v0, v1, v4}, Laurabuyfix/SingSettingsPanel;->animateExpand(ZZ)V

    .line 415
    return-void
.end method

.method private showModePicker()V
    .locals 4

    .line 420
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    const v2, 0x1030226

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 421
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 422
    :goto_1
    const-string v1, "\u5206\u79bb\u6a21\u5f0f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 423
    sget-object v1, Laurabuyfix/SingSettingsPanel;->MODE_ITEMS:[Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/SingFxConfig;->defaultModeIndex(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Laurabuyfix/SingSettingsPanel$13;

    invoke-direct {v3, p0}, Laurabuyfix/SingSettingsPanel$13;-><init>(Laurabuyfix/SingSettingsPanel;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 430
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 433
    goto :goto_2

    .line 431
    :catchall_1
    move-exception v0

    .line 432
    const-string v1, "SingSettingsPanel"

    const-string v2, "mode picker failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 434
    :goto_2
    return-void
.end method

.method private strengthDesc(F)Ljava/lang/String;
    .locals 3

    .line 515
    const v0, 0x3f7ae148    # 0.98f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const-string p1, "\u7eaf\u4f34\u594f"

    return-object p1

    .line 516
    :cond_0
    const v0, 0x3ca3d70a    # 0.02f

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_1

    const-string p1, "\u7eaf\u4eba\u58f0"

    return-object p1

    .line 517
    :cond_1
    const/high16 v1, 0x3f000000    # 0.5f

    sub-float v2, p1, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_2

    const-string p1, "\u539f\u58f0"

    return-object p1

    .line 518
    :cond_2
    cmpl-float p1, p1, v1

    if-lez p1, :cond_3

    const-string p1, "\u504f\u4f34\u594f"

    goto :goto_0

    :cond_3
    const-string p1, "\u504f\u4eba\u58f0"

    :goto_0
    return-object p1
.end method

.method private toggleRow(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)Landroid/widget/LinearLayout;
    .locals 7

    .line 191
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 192
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 194
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    const/high16 v5, 0x41880000    # 17.0f

    const/4 v6, -0x1

    invoke-direct {p0, p1, v5, v6, v4}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    const/high16 p1, 0x41500000    # 13.0f

    const v5, -0x5d5b54

    invoke-direct {p0, p2, p1, v5, v1}, Laurabuyfix/SingSettingsPanel;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 200
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {p2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 202
    invoke-direct {p0, v2}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result v2

    invoke-virtual {p2, v1, v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 203
    invoke-virtual {v3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 208
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 209
    return-object v0
.end method

.method private tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 159
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 160
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 162
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 163
    if-eqz p4, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 164
    :cond_0
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Laurabuyfix/SingSettingsPanel;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 165
    return-object v0
.end method

.method private updateStatusLabelsOnly()V
    .locals 5

    .line 504
    nop

    .line 505
    :try_start_0
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/high16 v0, 0x3f000000    # 0.5f

    .line 506
    :goto_0
    nop

    .line 507
    const-string v1, "\u81ea\u5b9a\u4e49\u6bd4\u4f8b"

    const/4 v2, 0x0

    :goto_1
    sget-object v3, Laurabuyfix/SingSettingsPanel;->MODES:[F

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 508
    aget v3, v3, v2

    sub-float v3, v0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3cf5c28f    # 0.03f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    sget-object v1, Laurabuyfix/SingSettingsPanel;->MODE_SHORT:[Ljava/lang/String;

    aget-object v1, v1, v2

    .line 507
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 510
    :cond_1
    iget-object v2, p0, Laurabuyfix/SingSettingsPanel;->modeValueText:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    iget-object v1, p0, Laurabuyfix/SingSettingsPanel;->strengthValueText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Laurabuyfix/SingSettingsPanel;->strengthDesc(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "%.2f"

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    return-void
.end method
