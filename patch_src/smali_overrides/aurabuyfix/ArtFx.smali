.class public final Laurabuyfix/ArtFx;
.super Ljava/lang/Object;
.source "ArtFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ArtFx$FadeEnt;,
        Laurabuyfix/ArtFx$ArtEnt;
    }
.end annotation


# static fields
.field private static final GFX_MASK_NO_CLIP:I = 0xffefb

.field private static final GROUP_ART:I = 0x5a1701

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final ROW_DURATION_MS:I = 0x118

.field private static final ROW_EASE:Landroid/view/animation/PathInterpolator;

.field private static final ROW_LIFT_DP:F = 8.0f

.field private static final ROW_MAX:I = 0x14

.field private static final ROW_SLIDE_DP:F = 0.0f

.field private static final ROW_STAGGER_MS:I = 0x18

.field private static final ROW_WINDOW_MS:J = 0x708L

.field private static fTweenDelay:Ljava/lang/reflect/Field;

.field private static mAlpha:Ljava/lang/reflect/Method;

.field private static mAnimFloat:Ljava/lang/reflect/Method;

.field private static mD0:Ljava/lang/reflect/Method;

.field private static mEndGroup:Ljava/lang/reflect/Method;

.field private static mOffset:Ljava/lang/reflect/Method;

.field private static volatile mStGet:Ljava/lang/reflect/Method;

.field private static volatile mStSet:Ljava/lang/reflect/Method;

.field private static mTween:Ljava/lang/reflect/Method;

.field private static final sArtEnts:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Laurabuyfix/ArtFx$ArtEnt;",
            ">;"
        }
    .end annotation
.end field

.field private static sBurstStart:J

.field private static sBurstUntil:J

.field private static volatile sInit:Z

.field private static sLastForceRefreshAt:J

.field private static sLastList:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastRowAt:J

.field private static final sRowEnts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Laurabuyfix/ArtFx$FadeEnt;",
            ">;"
        }
    .end annotation
.end field

.field private static sRowSeq:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/ArtFx;->LOCK:Ljava/lang/Object;

    .line 39
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ea3d70a    # 0.32f

    const v4, 0x3f3851ec    # 0.72f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/ArtFx;->ROW_EASE:Landroid/view/animation/PathInterpolator;

    const/4 v0, 0x0

    .line 40
    sput-boolean v0, Laurabuyfix/ArtFx;->sInit:Z

    const-wide/16 v1, 0x0

    .line 41
    sput-wide v1, Laurabuyfix/ArtFx;->sBurstStart:J

    .line 42
    sput-wide v1, Laurabuyfix/ArtFx;->sBurstUntil:J

    .line 43
    sput-wide v1, Laurabuyfix/ArtFx;->sLastRowAt:J

    .line 44
    sput v0, Laurabuyfix/ArtFx;->sRowSeq:I

    const/4 v0, 0x0

    .line 45
    sput-object v0, Laurabuyfix/ArtFx;->sLastList:Ljava/lang/ref/WeakReference;

    .line 46
    new-instance v0, Laurabuyfix/ArtFx$1;

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x1

    const/16 v5, 0x80

    invoke-direct {v0, v5, v3, v4}, Laurabuyfix/ArtFx$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/ArtFx;->sArtEnts:Ljava/util/LinkedHashMap;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    .line 53
    sput-wide v1, Laurabuyfix/ArtFx;->sLastForceRefreshAt:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .registers 1

    .line 18
    sget-object v0, Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Laurabuyfix/ArtFx$FadeEnt;)V
    .registers 1

    .line 18
    invoke-static {p0}, Laurabuyfix/ArtFx;->startRowAnim(Laurabuyfix/ArtFx$FadeEnt;)V

    return-void
.end method

.method private static animatorsOk()Z
    .registers 1

    .line 119
    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return v0

    :catchall_5
    const/4 v0, 0x1

    return v0
.end method

.method public static artworkFade(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    if-eqz p0, :cond_105

    if-eqz v8, :cond_105

    if-eqz v0, :cond_105

    .line 222
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_105

    .line 224
    :try_start_11
    invoke-static {}, Laurabuyfix/ArtFx;->ensure()Z

    move-result v1

    if-eqz v1, :cond_105

    invoke-static {}, Laurabuyfix/ArtFx;->animatorsOk()Z

    move-result v1

    if-nez v1, :cond_1f

    goto/16 :goto_105

    .line 228
    :cond_1f
    sget-object v1, Laurabuyfix/ArtFx;->sArtEnts:Ljava/util/LinkedHashMap;

    monitor-enter v1
    :try_end_22
    .catchall {:try_start_11 .. :try_end_22} :catchall_105

    .line 229
    :try_start_22
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ArtFx$ArtEnt;

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v2, :cond_49

    .line 231
    new-instance v2, Laurabuyfix/ArtFx$ArtEnt;

    invoke-direct {v2, v9}, Laurabuyfix/ArtFx$ArtEnt;-><init>(Laurabuyfix/ArtFx$1;)V

    .line 232
    invoke-static/range {p1 .. p1}, Laurabuyfix/SharedArtCache;->hasMemory(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Laurabuyfix/ArtFx$ArtEnt;->cachedInitially:Z

    .line 233
    iget-boolean v3, v2, Laurabuyfix/ArtFx$ArtEnt;->cachedInitially:Z

    if-eqz v3, :cond_3e

    .line 234
    iput-boolean v10, v2, Laurabuyfix/ArtFx$ArtEnt;->finished:Z

    goto :goto_46

    .line 236
    :cond_3e
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v2, Laurabuyfix/ArtFx$ArtEnt;->st:Ljava/lang/Object;

    .line 238
    :goto_46
    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_49
    move-object v11, v2

    .line 240
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_22 .. :try_end_4b} :catchall_102

    .line 242
    :try_start_4b
    iget-boolean v0, v11, Laurabuyfix/ArtFx$ArtEnt;->cachedInitially:Z

    if-nez v0, :cond_101

    iget-boolean v0, v11, Laurabuyfix/ArtFx$ArtEnt;->finished:Z

    if-nez v0, :cond_101

    iget-object v0, v11, Laurabuyfix/ArtFx$ArtEnt;->st:Ljava/lang/Object;

    if-nez v0, :cond_59

    goto/16 :goto_101

    .line 245
    :cond_59
    iget-boolean v0, v11, Laurabuyfix/ArtFx$ArtEnt;->scheduled:Z

    if-nez v0, :cond_6b

    .line 246
    iput-boolean v10, v11, Laurabuyfix/ArtFx$ArtEnt;->scheduled:Z

    .line 247
    sget-object v0, Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/ArtFx$2;

    invoke-direct {v1, v11}, Laurabuyfix/ArtFx$2;-><init>(Laurabuyfix/ArtFx$ArtEnt;)V

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6b
    .catchall {:try_start_4b .. :try_end_6b} :catchall_105

    :cond_6b
    const/4 v0, 0x0

    .line 266
    :try_start_6c
    sget-object v1, Laurabuyfix/ArtFx;->mD0:Ljava/lang/reflect/Method;

    const v2, 0x5a1701

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7c
    .catchall {:try_start_6c .. :try_end_7c} :catchall_7e

    move v12, v10

    goto :goto_7f

    :catchall_7e
    move v12, v0

    .line 271
    :goto_7f
    :try_start_7f
    sget-object v7, Laurabuyfix/ArtFx;->mAnimFloat:Ljava/lang/reflect/Method;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v11, Laurabuyfix/ArtFx$ArtEnt;->st:Ljava/lang/Object;

    invoke-static {v2}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v13, 0x0

    if-eqz v1, :cond_93

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_94

    :cond_93
    move v1, v13

    :goto_94
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/16 v2, 0xf0

    invoke-static {v2, v0}, Laurabuyfix/ArtFx;->tweenSpec(II)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const-string v4, "artworkFadeIn"

    const/16 v0, 0xc00

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object/from16 v4, p2

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 272
    sget-object v14, Laurabuyfix/ArtFx;->mAlpha:Ljava/lang/reflect/Method;

    invoke-static {v0}, Laurabuyfix/ArtFx;->readAlpha(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const v0, 0xffefb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_e0
    .catchall {:try_start_7f .. :try_end_e0} :catchall_f2

    if-eqz v12, :cond_ed

    .line 274
    :try_start_e2
    sget-object v1, Laurabuyfix/ArtFx;->mEndGroup:Ljava/lang/reflect/Method;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ed
    .catchall {:try_start_e2 .. :try_end_ed} :catchall_ed

    :catchall_ed
    :cond_ed
    if-eqz v0, :cond_f0

    goto :goto_f1

    :cond_f0
    move-object v0, p0

    :goto_f1
    return-object v0

    .line 278
    :catchall_f2
    :try_start_f2
    iput-boolean v10, v11, Laurabuyfix/ArtFx$ArtEnt;->finished:Z
    :try_end_f4
    .catchall {:try_start_f2 .. :try_end_f4} :catchall_105

    if-eqz v12, :cond_101

    .line 280
    :try_start_f6
    sget-object v0, Laurabuyfix/ArtFx;->mEndGroup:Ljava/lang/reflect/Method;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v8, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_101
    .catchall {:try_start_f6 .. :try_end_101} :catchall_101

    :catchall_101
    :cond_101
    :goto_101
    return-object p0

    :catchall_102
    move-exception v0

    .line 240
    :try_start_103
    monitor-exit v1
    :try_end_104
    .catchall {:try_start_103 .. :try_end_104} :catchall_102

    :try_start_104
    throw v0
    :try_end_105
    .catchall {:try_start_104 .. :try_end_105} :catchall_105

    :catchall_105
    :cond_105
    :goto_105
    return-object p0
.end method

.method private static clearDoneRowEntries()V
    .registers 0

    .line 165
    invoke-static {}, Laurabuyfix/ArtFx;->pruneRowEntries()V

    return-void
.end method

.method private static declared-synchronized ensure()Z
    .registers 13

    const-class v0, Laurabuyfix/ArtFx;

    monitor-enter v0

    .line 96
    :try_start_3
    const-class v1, Laurabuyfix/ArtFx;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_d0

    .line 97
    :try_start_6
    sget-boolean v2, Laurabuyfix/ArtFx;->sInit:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_e

    .line 98
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_cd

    monitor-exit v0

    return v3

    .line 101
    :cond_e
    :try_start_e
    const-string v2, "yd2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 102
    const-string v2, "d0"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v8, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mD0:Ljava/lang/reflect/Method;

    .line 103
    const-string v2, "q"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v8, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mEndGroup:Ljava/lang/reflect/Method;

    .line 104
    const-string v2, "fe"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v11, "b"

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v5, "yf"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v11, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mAnimFloat:Ljava/lang/reflect/Method;

    .line 105
    const-string v2, "le0"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "t0"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v6, "rv1"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mTween:Ljava/lang/reflect/Method;

    .line 106
    const-string v2, "t97"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "A"

    const-string v5, "kf4"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v5, "qd6"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v5, "qb0"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mAlpha:Ljava/lang/reflect/Method;

    .line 107
    const-string v2, "v45"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "S"

    const-string v5, "kf4"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->mOffset:Ljava/lang/reflect/Method;

    .line 108
    const-string v2, "z97"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "b"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtFx;->fTweenDelay:Ljava/lang/reflect/Field;

    .line 109
    sput-boolean v3, Laurabuyfix/ArtFx;->sInit:Z
    :try_end_c6
    .catchall {:try_start_e .. :try_end_c6} :catchall_c9

    .line 110
    :try_start_c6
    monitor-exit v1
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_cd

    monitor-exit v0

    return v3

    .line 112
    :catchall_c9
    :try_start_c9
    monitor-exit v1
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_cd

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :catchall_cd
    move-exception v2

    .line 114
    :try_start_ce
    monitor-exit v1
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_cd

    :try_start_cf
    throw v2
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static noteDataList(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method public static noteForceRefresh()V
    .registers 7

    .line 191
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 192
    sget-object v2, Laurabuyfix/ArtFx;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_32

    .line 193
    :try_start_7
    sget-wide v3, Laurabuyfix/ArtFx;->sLastForceRefreshAt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0xfa

    cmp-long v3, v3, v5

    if-gez v3, :cond_13

    .line 194
    monitor-exit v2

    return-void

    .line 196
    :cond_13
    sput-wide v0, Laurabuyfix/ArtFx;->sLastForceRefreshAt:J

    .line 197
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstStart:J

    const-wide/16 v3, 0x708

    add-long/2addr v0, v3

    .line 198
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstUntil:J

    const/4 v0, 0x0

    .line 199
    sput v0, Laurabuyfix/ArtFx;->sRowSeq:I

    const-wide/16 v0, 0x0

    .line 200
    sput-wide v0, Laurabuyfix/ArtFx;->sLastRowAt:J

    .line 201
    sget-object v0, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    monitor-enter v0
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_2f

    .line 202
    :try_start_26
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 203
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2c

    .line 204
    :try_start_2a
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2f

    goto :goto_32

    :catchall_2c
    move-exception v1

    .line 203
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    :try_start_2e
    throw v1

    :catchall_2f
    move-exception v0

    .line 204
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_2f

    :try_start_31
    throw v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_32

    :catchall_32
    :goto_32
    return-void
.end method

.method public static noteListEntry()V
    .registers 7

    .line 143
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 144
    sget-object v2, Laurabuyfix/ArtFx;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_39

    .line 145
    :try_start_7
    sget-wide v3, Laurabuyfix/ArtFx;->sLastForceRefreshAt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x640

    cmp-long v3, v3, v5

    if-gez v3, :cond_13

    .line 146
    monitor-exit v2

    return-void

    .line 148
    :cond_13
    sget-wide v3, Laurabuyfix/ArtFx;->sBurstUntil:J

    cmp-long v3, v3, v0

    if-lez v3, :cond_23

    sget-wide v3, Laurabuyfix/ArtFx;->sBurstStart:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x9c4

    cmp-long v3, v3, v5

    if-ltz v3, :cond_34

    .line 149
    :cond_23
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstStart:J

    const-wide/16 v3, 0x708

    add-long/2addr v0, v3

    .line 150
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstUntil:J

    const/4 v0, 0x0

    .line 151
    sput v0, Laurabuyfix/ArtFx;->sRowSeq:I

    const-wide/16 v0, 0x0

    .line 152
    sput-wide v0, Laurabuyfix/ArtFx;->sLastRowAt:J

    .line 153
    invoke-static {}, Laurabuyfix/ArtFx;->pruneRowEntries()V

    .line 155
    :cond_34
    monitor-exit v2

    goto :goto_39

    :catchall_36
    move-exception v0

    monitor-exit v2
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_36

    :try_start_38
    throw v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_39

    :catchall_39
    :goto_39
    return-void
.end method

.method private static pruneRowEntries()V
    .registers 4

    .line 170
    :try_start_0
    sget-object v0, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_41

    .line 171
    :try_start_3
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v1

    const/16 v2, 0xf0

    if-le v1, v2, :cond_2f

    .line 172
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 173
    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 174
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 175
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ArtFx$FadeEnt;

    if-eqz v2, :cond_2b

    .line 176
    iget-boolean v2, v2, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    if-eqz v2, :cond_13

    .line 177
    :cond_2b
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_13

    .line 181
    :cond_2f
    sget-object v1, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v2

    const/16 v3, 0x12c

    if-le v2, v3, :cond_3c

    .line 182
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 184
    :cond_3c
    monitor-exit v0

    goto :goto_41

    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_3e

    :try_start_40
    throw v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_41

    :catchall_41
    :goto_41
    return-void
.end method

.method private static readAlpha(Ljava/lang/Object;)F
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static readT(Ljava/lang/Object;)F
    .registers 3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 127
    :try_start_2
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 128
    instance-of v1, p0, Ljava/lang/Float;

    if-eqz v1, :cond_10

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_10

    :catchall_10
    :cond_10
    return v0
.end method

.method public static replayEntry()V
    .registers 5

    .line 57
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 58
    sget-object v2, Laurabuyfix/ArtFx;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_26

    .line 59
    :try_start_7
    sput-wide v0, Laurabuyfix/ArtFx;->sLastForceRefreshAt:J

    .line 60
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstStart:J

    const-wide/16 v3, 0x708

    add-long/2addr v0, v3

    .line 61
    sput-wide v0, Laurabuyfix/ArtFx;->sBurstUntil:J

    const/4 v0, 0x0

    .line 62
    sput v0, Laurabuyfix/ArtFx;->sRowSeq:I

    const-wide/16 v0, 0x0

    .line 63
    sput-wide v0, Laurabuyfix/ArtFx;->sLastRowAt:J

    .line 64
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_23

    .line 65
    :try_start_18
    sget-object v0, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    monitor-enter v0
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_26

    .line 66
    :try_start_1b
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 67
    monitor-exit v0

    goto :goto_26

    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_20

    :try_start_22
    throw v1
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_26

    :catchall_23
    move-exception v0

    .line 64
    :try_start_24
    monitor-exit v2
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    :try_start_25
    throw v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_26

    :catchall_26
    :goto_26
    return-void
.end method

.method public static staggerRowFull(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    .line 291
    invoke-static {}, Laurabuyfix/HbRowFx;->suppressing()Z

    move-result v0

    if-nez v0, :cond_fd

    if-eqz p0, :cond_fd

    if-eqz p2, :cond_fd

    if-eqz p1, :cond_fd

    invoke-static {}, Laurabuyfix/ArtFx;->animatorsOk()Z

    move-result p2

    if-nez p2, :cond_14

    goto/16 :goto_fd

    .line 295
    :cond_14
    :try_start_14
    invoke-static {}, Laurabuyfix/ArtFx;->ensure()Z

    move-result p2

    if-nez p2, :cond_1b

    return-object p0

    .line 298
    :cond_1b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 302
    sget-object p2, Laurabuyfix/ArtFx;->sRowEnts:Ljava/util/HashMap;

    monitor-enter p2
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_fd

    .line 303
    :try_start_22
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ArtFx$FadeEnt;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_6b

    .line 305
    sget-object v2, Laurabuyfix/ArtFx;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_fa

    .line 306
    :try_start_30
    sget-wide v6, Laurabuyfix/ArtFx;->sBurstUntil:J

    cmp-long v6, v6, v0

    if-gez v6, :cond_39

    .line 307
    monitor-exit v2
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_68

    :try_start_37
    monitor-exit p2
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_fa

    return-object p0

    .line 309
    :cond_39
    :try_start_39
    sget v6, Laurabuyfix/ArtFx;->sRowSeq:I

    const/16 v7, 0x14

    if-lt v6, v7, :cond_42

    .line 311
    monitor-exit v2
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_68

    :try_start_40
    monitor-exit p2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_fa

    return-object p0

    :cond_42
    const/16 v7, 0x8

    .line 313
    :try_start_44
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/lit8 v6, v6, 0x18

    .line 314
    sget v7, Laurabuyfix/ArtFx;->sRowSeq:I

    add-int/2addr v7, v5

    sput v7, Laurabuyfix/ArtFx;->sRowSeq:I

    .line 315
    sput-wide v0, Laurabuyfix/ArtFx;->sLastRowAt:J

    .line 316
    new-instance v0, Laurabuyfix/ArtFx$FadeEnt;

    invoke-direct {v0, v3}, Laurabuyfix/ArtFx$FadeEnt;-><init>(Laurabuyfix/ArtFx$1;)V

    .line 317
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    .line 318
    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    monitor-exit v2

    move-object v2, v0

    move p1, v6

    move v6, v5

    goto :goto_6d

    :catchall_68
    move-exception p1

    monitor-exit v2
    :try_end_6a
    .catchall {:try_start_44 .. :try_end_6a} :catchall_68

    :try_start_6a
    throw p1

    :cond_6b
    const/4 v6, 0x0

    move p1, v6

    .line 322
    :goto_6d
    monitor-exit p2
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_fa

    .line 323
    :try_start_6e
    iget-object p2, v2, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    if-eqz p2, :cond_f9

    iget-boolean p2, v2, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    if-eqz p2, :cond_78

    goto/16 :goto_f9

    :cond_78
    if-eqz v6, :cond_9e

    .line 326
    iget-boolean p2, v2, Laurabuyfix/ArtFx$FadeEnt;->scheduled:Z

    if-nez p2, :cond_9e

    .line 327
    iput-boolean v5, v2, Laurabuyfix/ArtFx$FadeEnt;->scheduled:Z

    if-gtz p1, :cond_86

    .line 329
    invoke-static {v2}, Laurabuyfix/ArtFx;->startRowAnim(Laurabuyfix/ArtFx$FadeEnt;)V

    goto :goto_91

    .line 332
    :cond_86
    sget-object p2, Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;

    new-instance v0, Laurabuyfix/ArtFx$3;

    invoke-direct {v0, v2}, Laurabuyfix/ArtFx$3;-><init>(Laurabuyfix/ArtFx$FadeEnt;)V

    int-to-long v6, p1

    invoke-virtual {p2, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 340
    :goto_91
    sget-object p2, Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;

    new-instance v0, Laurabuyfix/ArtFx$4;

    invoke-direct {v0, v2}, Laurabuyfix/ArtFx$4;-><init>(Laurabuyfix/ArtFx$FadeEnt;)V

    add-int/lit16 p1, p1, 0x2a8

    int-to-long v6, p1

    invoke-virtual {p2, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 354
    :cond_9e
    iget-object p1, v2, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    invoke-static {p1}, Laurabuyfix/ArtFx;->readT(Ljava/lang/Object;)F

    move-result p1

    const p2, 0x3f7fbe77    # 0.999f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_ae

    .line 356
    iput-boolean v5, v2, Laurabuyfix/ArtFx$FadeEnt;->done:Z
    :try_end_ad
    .catchall {:try_start_6e .. :try_end_ad} :catchall_fd

    return-object p0

    :cond_ae
    cmpg-float p2, p1, v4

    if-gez p2, :cond_b3

    move p1, v4

    :cond_b3
    const/high16 p2, 0x3f800000    # 1.0f

    .line 363
    :try_start_b5
    sget-object v0, Laurabuyfix/ArtFx;->mAlpha:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const v1, 0xffefb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_d6

    move-object v0, p0

    :cond_d6
    sub-float p1, p2, p1

    .line 368
    sget-object v1, Laurabuyfix/ArtFx;->mOffset:Ljava/lang/reflect/Method;

    mul-float/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr p1, v6

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {v0, v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_ee
    .catchall {:try_start_b5 .. :try_end_ee} :catchall_f2

    if-eqz p0, :cond_f1

    move-object v0, p0

    :cond_f1
    return-object v0

    .line 371
    :catchall_f2
    :try_start_f2
    iget-object p1, v2, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    invoke-static {p1, p2}, Laurabuyfix/ArtFx;->writeT(Ljava/lang/Object;F)V

    .line 372
    iput-boolean v5, v2, Laurabuyfix/ArtFx$FadeEnt;->done:Z
    :try_end_f9
    .catchall {:try_start_f2 .. :try_end_f9} :catchall_fd

    :cond_f9
    :goto_f9
    return-object p0

    :catchall_fa
    move-exception p1

    .line 322
    :try_start_fb
    monitor-exit p2
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_fa

    :try_start_fc
    throw p1
    :try_end_fd
    .catchall {:try_start_fc .. :try_end_fd} :catchall_fd

    :catchall_fd
    :cond_fd
    :goto_fd
    return-object p0
.end method

.method private static startRowAnim(Laurabuyfix/ArtFx$FadeEnt;)V
    .registers 4

    if-eqz p0, :cond_3b

    .line 381
    iget-boolean v0, p0, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    if-eqz v0, :cond_7

    goto :goto_3b

    :cond_7
    const/4 v0, 0x2

    .line 385
    :try_start_8
    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x118

    .line 386
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 387
    sget-object v1, Laurabuyfix/ArtFx;->ROW_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 388
    new-instance v1, Laurabuyfix/ArtFx$5;

    invoke-direct {v1, p0}, Laurabuyfix/ArtFx$5;-><init>(Laurabuyfix/ArtFx$FadeEnt;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 397
    new-instance v1, Laurabuyfix/ArtFx$6;

    invoke-direct {v1, p0}, Laurabuyfix/ArtFx$6;-><init>(Laurabuyfix/ArtFx$FadeEnt;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 407
    iput-object v0, p0, Laurabuyfix/ArtFx$FadeEnt;->anim:Landroid/animation/ValueAnimator;

    .line 408
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_31

    goto :goto_3b

    .line 410
    :catchall_31
    iget-object v0, p0, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Laurabuyfix/ArtFx;->writeT(Ljava/lang/Object;F)V

    const/4 v0, 0x1

    .line 411
    iput-boolean v0, p0, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    :cond_3b
    :goto_3b
    return-void

    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static tweenSpec(II)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 210
    sget-object v0, Laurabuyfix/ArtFx;->mTween:Ljava/lang/reflect/Method;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    filled-new-array {p0, v2, v1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-lez p1, :cond_1b

    .line 212
    sget-object v0, Laurabuyfix/ArtFx;->fTweenDelay:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    :cond_1b
    return-object p0
.end method

.method public static writeT(Ljava/lang/Object;F)V
    .registers 2

    .line 136
    :try_start_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    return-void
.end method

.method public static staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    invoke-static {p0, p1, p2}, Laurabuyfix/ArtFxOpt;->staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

