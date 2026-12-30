.class public final Laurabuyfix/SingLongPress;
.super Ljava/lang/Object;
.source "SingLongPress.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static INSTANCE:Laurabuyfix/SingLongPress; = null

.field private static final LONG_PRESS_MS:J = 0x208L


# instance fields
.field private downTime:J

.field private downX:F

.field private downY:F

.field private fired:Z

.field private pending:Z

.field private viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Laurabuyfix/SingLongPress;

    invoke-direct {v0}, Laurabuyfix/SingLongPress;-><init>()V

    sput-object v0, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    .line 22
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method private static dp(Landroid/view/View;F)F
    .locals 1

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 29
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    mul-float p1, p1, p0

    return p1
.end method

.method public static onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 34
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 37
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 38
    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 39
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 40
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iput-boolean v2, v1, Laurabuyfix/SingLongPress;->pending:Z

    .line 41
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iput-boolean v0, v1, Laurabuyfix/SingLongPress;->fired:Z

    .line 42
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v1, Laurabuyfix/SingLongPress;->downX:F

    .line 43
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v1, Laurabuyfix/SingLongPress;->downY:F

    .line 44
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v2

    iput-wide v2, v1, Laurabuyfix/SingLongPress;->downTime:J

    .line 45
    sget-object p1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Laurabuyfix/SingLongPress;->viewRef:Ljava/lang/ref/WeakReference;

    .line 46
    sget-object p1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    const-wide/16 v1, 0x208

    invoke-virtual {p0, p1, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 47
    return v0

    .line 49
    :cond_1
    const/4 v3, 0x2

    if-ne v1, v3, :cond_5

    .line 50
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iget-boolean v1, v1, Laurabuyfix/SingLongPress;->fired:Z

    if-eqz v1, :cond_2

    .line 51
    return v2

    .line 53
    :cond_2
    sget-object v1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iget-boolean v1, v1, Laurabuyfix/SingLongPress;->pending:Z

    if-eqz v1, :cond_4

    .line 54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sget-object v2, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iget v2, v2, Laurabuyfix/SingLongPress;->downX:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 55
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sget-object v2, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iget v2, v2, Laurabuyfix/SingLongPress;->downY:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 56
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Laurabuyfix/SingLongPress;->dp(Landroid/view/View;F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_3

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p0, v1}, Laurabuyfix/SingLongPress;->dp(Landroid/view/View;F)F

    move-result v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    .line 57
    :cond_3
    sget-object p1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iput-boolean v0, p1, Laurabuyfix/SingLongPress;->pending:Z

    .line 58
    sget-object p1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 61
    :cond_4
    return v0

    .line 63
    :cond_5
    if-eq v1, v2, :cond_7

    const/4 p1, 0x3

    if-ne v1, p1, :cond_6

    goto :goto_0

    .line 72
    :cond_6
    return v0

    .line 64
    :cond_7
    :goto_0
    sget-object p1, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    invoke-virtual {p0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 65
    sget-object p0, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iput-boolean v0, p0, Laurabuyfix/SingLongPress;->pending:Z

    .line 66
    sget-object p0, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iget-boolean p0, p0, Laurabuyfix/SingLongPress;->fired:Z

    if-eqz p0, :cond_8

    .line 67
    sget-object p0, Laurabuyfix/SingLongPress;->INSTANCE:Laurabuyfix/SingLongPress;

    iput-boolean v0, p0, Laurabuyfix/SingLongPress;->fired:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    return v2

    .line 70
    :cond_8
    return v0

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    return v0

    .line 35
    :cond_9
    :goto_1
    return v0
.end method


# virtual methods
.method public run()V
    .locals 23

    .line 79
    move-object/from16 v1, p0

    const-string v2, "SingLongPress"

    iget-boolean v0, v1, Laurabuyfix/SingLongPress;->pending:Z

    if-nez v0, :cond_0

    .line 80
    return-void

    .line 82
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, v1, Laurabuyfix/SingLongPress;->pending:Z

    .line 83
    iget-object v3, v1, Laurabuyfix/SingLongPress;->viewRef:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1

    iget-object v3, v1, Laurabuyfix/SingLongPress;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 84
    :goto_0
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_5

    .line 87
    :cond_2
    const/4 v4, 0x1

    iput-boolean v4, v1, Laurabuyfix/SingLongPress;->fired:Z

    .line 89
    :try_start_0
    invoke-virtual {v3, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    goto :goto_1

    .line 90
    :catchall_0
    move-exception v0

    .line 93
    :goto_1
    const/high16 v4, 0x3f000000    # 0.5f

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 94
    iget-wide v5, v1, Laurabuyfix/SingLongPress;->downTime:J

    iget v10, v1, Laurabuyfix/SingLongPress;->downX:F

    iget v11, v1, Laurabuyfix/SingLongPress;->downY:F

    const/4 v12, 0x0

    const/4 v9, 0x3

    move-wide v7, v13

    invoke-static/range {v5 .. v12}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 96
    :try_start_2
    invoke-virtual {v3, v5}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 98
    :try_start_3
    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 99
    nop

    .line 101
    invoke-static {v4}, Laurabuyfix/MssSingBridge;->setStrength(F)V

    .line 102
    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V

    .line 104
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 105
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 106
    mul-float v20, v0, v4

    .line 107
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v3, v6}, Laurabuyfix/SingLongPress;->dp(Landroid/view/View;F)F

    move-result v6

    sub-float v21, v5, v6

    .line 108
    const/4 v6, 0x0

    cmpl-float v0, v0, v6

    if-lez v0, :cond_3

    cmpl-float v0, v5, v6

    if-lez v0, :cond_3

    cmpl-float v0, v21, v6

    if-lez v0, :cond_3

    cmpg-float v0, v21, v5

    if-gez v0, :cond_3

    .line 109
    iget-wide v5, v1, Laurabuyfix/SingLongPress;->downTime:J

    const/4 v9, 0x0

    const/4 v12, 0x0

    move-wide v7, v13

    move/from16 v10, v20

    move/from16 v11, v21

    invoke-static/range {v5 .. v12}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 111
    :try_start_4
    invoke-virtual {v3, v5}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 113
    :try_start_5
    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 114
    nop

    .line 115
    iget-wide v5, v1, Laurabuyfix/SingLongPress;->downTime:J

    const-wide/16 v7, 0xa

    add-long v17, v13, v7

    const/16 v19, 0x1

    const/16 v22, 0x0

    move-wide v15, v5

    invoke-static/range {v15 .. v22}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 117
    :try_start_6
    invoke-virtual {v3, v5}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 119
    :try_start_7
    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 120
    goto :goto_2

    .line 119
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 120
    throw v3

    .line 113
    :catchall_2
    move-exception v0

    move-object v3, v0

    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 114
    throw v3

    .line 123
    :cond_3
    :goto_2
    invoke-static {v4}, Laurabuyfix/MssSingBridge;->setStrength(F)V

    .line 124
    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V

    .line 125
    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    .line 126
    const-string v0, "long press -> original passthrough (strength=0.5)"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    goto :goto_4

    .line 98
    :catchall_3
    move-exception v0

    move-object v3, v0

    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 99
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 127
    :catchall_4
    move-exception v0

    move-object v3, v0

    .line 129
    :try_start_8
    invoke-static {v4}, Laurabuyfix/MssSingBridge;->setStrength(F)V

    .line 130
    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 132
    goto :goto_3

    .line 131
    :catchall_5
    move-exception v0

    .line 133
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "long press reset err: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :goto_4
    return-void

    .line 85
    :cond_4
    :goto_5
    return-void
.end method
