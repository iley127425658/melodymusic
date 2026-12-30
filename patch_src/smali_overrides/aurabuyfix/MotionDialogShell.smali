.class public final Laurabuyfix/MotionDialogShell;
.super Ljava/lang/Object;
.source "MotionDialogShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/MotionDialogShell$DragContainer;,
        Laurabuyfix/MotionDialogShell$SwipeFallback;
    }
.end annotation


# static fields
.field private static mShow4Raw:Ljava/lang/reflect/Method;

.field private static mShow5Raw:Ljava/lang/reflect/Method;

.field private static final sWrapped:Ljava/util/WeakHashMap;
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

    .line 21
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MotionDialogShell;->sWrapped:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;)Z
    .registers 1

    .line 18
    invoke-static {p0}, Laurabuyfix/MotionDialogShell;->atScrollTop(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static animRootFallback(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 3

    .line 117
    invoke-static {p1}, Laurabuyfix/MotionDialogShell;->applyEnter(Landroid/view/View;)V

    .line 118
    invoke-static {p0, p1}, Laurabuyfix/NativeBackFx;->attachDialogBack(Landroid/app/Dialog;Landroid/view/View;)V

    .line 119
    new-instance v0, Laurabuyfix/MotionDialogShell$SwipeFallback;

    invoke-direct {v0, p0, p1}, Laurabuyfix/MotionDialogShell$SwipeFallback;-><init>(Landroid/app/Dialog;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static applyEnter(Landroid/view/View;)V
    .registers 5

    .line 124
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 125
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v0, v1, :cond_1e

    .line 127
    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationY(F)V

    return-void

    :cond_1e
    const/4 v1, 0x1

    if-ne v0, v1, :cond_42

    .line 131
    invoke-virtual {p0, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setScaleY(F)V

    .line 132
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 133
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x78

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_6d

    .line 135
    :cond_42
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    const v0, 0x3f70a3d7    # 0.94f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 136
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Laurabuyfix/MotionFx;->EASE_EMPHASIZED:Landroid/view/animation/Interpolator;

    .line 137
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_6d
    .catchall {:try_start_0 .. :try_end_6d} :catchall_6d

    :catchall_6d
    :goto_6d
    return-void
.end method

.method private static atScrollTop(Landroid/view/View;)Z
    .registers 6

    .line 165
    instance-of v0, p0, Landroid/widget/ScrollView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    check-cast p0, Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p0

    if-gtz p0, :cond_f

    move v1, v2

    :cond_f
    return v1

    .line 166
    :cond_10
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 167
    check-cast p0, Landroid/view/ViewGroup;

    move v0, v1

    .line 168
    :goto_17
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2f

    .line 169
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 170
    instance-of v4, v3, Landroid/widget/ScrollView;

    if-eqz v4, :cond_2c

    invoke-static {v3}, Laurabuyfix/MotionDialogShell;->atScrollTop(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_2c

    return v1

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_2f
    return v2
.end method

.method public static closeDialogAnimated(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    :cond_3
    if-eqz p1, :cond_6

    goto :goto_e

    .line 145
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 146
    :goto_e
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4b

    .line 147
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_4b

    :cond_1c
    const/4 v1, 0x1

    if-ne v0, v1, :cond_22

    const-wide/16 v0, 0x78

    goto :goto_24

    :cond_22
    const-wide/16 v0, 0xfa

    .line 152
    :goto_24
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 153
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Laurabuyfix/MotionDialogShell$2;

    invoke-direct {v0, p0}, Laurabuyfix/MotionDialogShell$2;-><init>(Landroid/app/Dialog;)V

    .line 154
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 158
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_4a
    .catchall {:try_start_6 .. :try_end_4a} :catchall_4f

    goto :goto_52

    .line 148
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4e

    :catchall_4e
    return-void

    .line 160
    :catchall_4f
    :try_start_4f
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_52

    :catchall_52
    :goto_52
    return-void
.end method

.method private static initRaw()V
    .registers 8

    .line 26
    sget-object v0, Laurabuyfix/MotionDialogShell;->mShow4Raw:Ljava/lang/reflect/Method;

    if-nez v0, :cond_40

    sget-object v0, Laurabuyfix/MotionDialogShell;->mShow5Raw:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_9

    goto :goto_40

    .line 28
    :cond_9
    :try_start_9
    const-string v0, "aurabuyfix.NativeUi"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 29
    const-string v1, "showLightDialog4Raw"

    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    const-class v4, Landroid/widget/LinearLayout;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/MotionDialogShell;->mShow4Raw:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    .line 30
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 31
    const-string v1, "showLightDialog5Raw"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    const-class v5, Landroid/widget/LinearLayout;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v7, Ljava/lang/Runnable;

    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MotionDialogShell;->mShow5Raw:Ljava/lang/reflect/Method;

    .line 32
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_40
    .catchall {:try_start_9 .. :try_end_40} :catchall_40

    :catchall_40
    :cond_40
    :goto_40
    return-void
.end method

.method public static show4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .registers 7

    .line 37
    invoke-static {}, Laurabuyfix/MotionDialogShell;->initRaw()V

    .line 39
    :try_start_3
    sget-object v0, Laurabuyfix/MotionDialogShell;->mShow4Raw:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 40
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, p1, p2, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 41
    instance-of p1, p0, Landroid/app/Dialog;

    if-eqz p1, :cond_21

    .line 42
    move-object p1, p0

    check-cast p1, Landroid/app/Dialog;

    invoke-static {p1, p2, p3}, Laurabuyfix/MotionDialogShell;->wrap(Landroid/app/Dialog;Landroid/view/View;Z)V

    .line 43
    check-cast p0, Landroid/app/Dialog;
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_22

    return-object p0

    :cond_21
    return-object v1

    :catchall_22
    move-exception p0

    .line 47
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 48
    instance-of p2, p1, Ljava/lang/RuntimeException;

    if-eqz p2, :cond_2e

    check-cast p1, Ljava/lang/RuntimeException;

    throw p1

    .line 49
    :cond_2e
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;
    .registers 8

    .line 55
    invoke-static {}, Laurabuyfix/MotionDialogShell;->initRaw()V

    .line 57
    :try_start_3
    sget-object v0, Laurabuyfix/MotionDialogShell;->mShow5Raw:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 58
    new-instance v0, Laurabuyfix/MotionDialogShell$1;

    invoke-direct {v0, p4}, Laurabuyfix/MotionDialogShell$1;-><init>(Ljava/lang/Runnable;)V

    .line 63
    sget-object p4, Laurabuyfix/MotionDialogShell;->mShow5Raw:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, p1, p2, v2, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p4, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 64
    instance-of p1, p0, Landroid/app/Dialog;

    if-eqz p1, :cond_28

    .line 65
    move-object p1, p0

    check-cast p1, Landroid/app/Dialog;

    invoke-static {p1, p2, p3}, Laurabuyfix/MotionDialogShell;->wrap(Landroid/app/Dialog;Landroid/view/View;Z)V

    .line 66
    check-cast p0, Landroid/app/Dialog;
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_29

    return-object p0

    :cond_28
    return-object v1

    :catchall_29
    move-exception p0

    .line 70
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 71
    instance-of p2, p1, Ljava/lang/RuntimeException;

    if-eqz p2, :cond_35

    check-cast p1, Ljava/lang/RuntimeException;

    throw p1

    .line 72
    :cond_35
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static wrap(Landroid/app/Dialog;Landroid/view/View;Z)V
    .registers 8

    if-eqz p0, :cond_5e

    if-nez p1, :cond_5

    goto :goto_5e

    .line 79
    :cond_5
    sget-object v0, Laurabuyfix/MotionDialogShell;->sWrapped:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 80
    :try_start_8
    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    monitor-exit v0

    return-void

    .line 81
    :cond_10
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_5b

    .line 86
    :try_start_16
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4a

    .line 87
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 88
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 89
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 90
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 91
    new-instance v3, Laurabuyfix/MotionDialogShell$DragContainer;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, p0}, Laurabuyfix/MotionDialogShell$DragContainer;-><init>(Landroid/content/Context;Landroid/app/Dialog;)V

    .line 92
    invoke-virtual {v3, p2}, Laurabuyfix/MotionDialogShell$DragContainer;->setScrollable(Z)V

    .line 93
    invoke-virtual {v0, v3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 96
    invoke-virtual {v3, p1, p2}, Laurabuyfix/MotionDialogShell$DragContainer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_48
    .catchall {:try_start_16 .. :try_end_48} :catchall_57

    move-object p1, v3

    goto :goto_4b

    :cond_4a
    const/4 v3, 0x0

    .line 108
    :goto_4b
    invoke-static {p1}, Laurabuyfix/MotionDialogShell;->applyEnter(Landroid/view/View;)V

    if-eqz v3, :cond_53

    .line 111
    :try_start_50
    invoke-virtual {v3, p1}, Laurabuyfix/MotionDialogShell$DragContainer;->setAnimTarget(Landroid/view/View;)V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_53

    .line 113
    :catchall_53
    :cond_53
    invoke-static {p0, p1}, Laurabuyfix/NativeBackFx;->attachDialogBack(Landroid/app/Dialog;Landroid/view/View;)V

    return-void

    .line 104
    :catchall_57
    invoke-static {p0, p1}, Laurabuyfix/MotionDialogShell;->animRootFallback(Landroid/app/Dialog;Landroid/view/View;)V

    return-void

    :catchall_5b
    move-exception p0

    .line 82
    :try_start_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p0

    :cond_5e
    :goto_5e
    return-void
.end method
