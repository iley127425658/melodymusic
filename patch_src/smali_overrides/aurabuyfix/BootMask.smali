.class public final Laurabuyfix/BootMask;
.super Ljava/lang/Object;
.source "BootMask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BootMask$MaskView;
    }
.end annotation


# static fields
.field private static final EXIT_MS:J = 0xf0L

.field private static final EXIT_SCALE:F = 1.03f

.field private static final LETTER_FADE_MS:J = 0x78L

.field private static final LITE_FADE_MS:J = 0x78L

.field private static final MAX_WAIT_MS:J = 0x2bcL

.field private static final MIN_HOLD_MS:J = 0x190L

.field private static final STAGGER_MS:J = 0x18L

.field private static final sShown:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/BootMask;->sShown:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onMainCreate(Landroid/app/Activity;)V
    .registers 6

    if-nez p0, :cond_3

    return-void

    .line 52
    :cond_3
    :try_start_3
    invoke-static {p0}, Laurabuyfix/UiScale;->pageBg(Landroid/content/Context;)I

    move-result v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_59

    .line 58
    :try_start_7
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_13

    .line 61
    :catchall_13
    :try_start_13
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1e

    .line 63
    :catchall_1e
    sget-object v1, Laurabuyfix/BootMask;->sShown:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_29

    return-void

    .line 64
    :cond_29
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v1

    if-eqz v1, :cond_30

    return-void

    .line 66
    :cond_30
    :try_start_30
    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result v1

    .line 67
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 68
    new-instance v4, Laurabuyfix/BootMask$MaskView;

    invoke-direct {v4, p0, v1, v0}, Laurabuyfix/BootMask$MaskView;-><init>(Landroid/content/Context;ZI)V

    .line 69
    invoke-virtual {v4, v3}, Laurabuyfix/BootMask$MaskView;->setFocusable(Z)V

    .line 70
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Laurabuyfix/BootMask$MaskView;->start(J)V
    :try_end_59
    .catchall {:try_start_30 .. :try_end_59} :catchall_59

    :catchall_59
    return-void
.end method
