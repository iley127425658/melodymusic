.class public final Laurabuyfix/SingCapsuleUi;
.super Ljava/lang/Object;
.source "SingCapsuleUi.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SingCapsuleUi"

.field private static volatile sLyricsOpen:Z

.field private static volatile sQueueOpen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAllowed()Z
    .locals 1

    .line 36
    sget-boolean v0, Laurabuyfix/SingCapsuleUi;->sLyricsOpen:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Laurabuyfix/SingCapsuleUi;->sQueueOpen:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static onPlayerState(ZZ)V
    .locals 0

    .line 26
    :try_start_0
    sput-boolean p0, Laurabuyfix/SingCapsuleUi;->sLyricsOpen:Z

    .line 27
    sput-boolean p1, Laurabuyfix/SingCapsuleUi;->sQueueOpen:Z

    .line 30
    invoke-static {}, Laurabuyfix/SingCapsuleUi;->isAllowed()Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/SingCapsuleView;->applySheetVisibility(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static render(Ljava/lang/Object;JFFFFLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 19

    move-object/from16 v1, p7

    move-object/from16 v2, p9

    const-string v3, "SingCapsuleUi"

    const-string v4, "then(p7) failed: "

    const-string v5, "size modifier failed: "

    const-string v6, "offset modifier failed: "

    if-nez v2, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 44
    :cond_1
    invoke-static {}, Laurabuyfix/SingCapsuleUi;->isAllowed()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/high16 v0, 0x42300000    # 44.0f

    add-float v7, p4, v0

    sub-float v8, v7, p5

    cmpg-float v9, v8, v0

    if-gez v9, :cond_3

    move v8, v0

    :cond_3
    const/high16 v9, 0x431a0000    # 154.0f

    cmpl-float v10, v8, v9

    if-lez v10, :cond_4

    move v8, v9

    :cond_4
    const/high16 v9, 0x42c00000    # 96.0f

    .line 52
    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    cmpg-float v9, v8, v0

    if-gez v9, :cond_5

    move v8, v0

    :cond_5
    :try_start_0
    const-string v0, "kf4"

    .line 59
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const-string v0, "d"

    .line 60
    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v10, v0, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    const-string v0, "v45"

    .line 61
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v12, "S"

    const/4 v13, 0x3

    new-array v14, v13, [Ljava/lang/Class;

    const/4 v15, 0x0

    aput-object v10, v14, v15

    sget-object v16, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x1

    aput-object v16, v14, v17

    sget-object v16, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v18, 0x2

    aput-object v16, v14, v18

    invoke-virtual {v0, v12, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v12, "bh6"

    .line 62
    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    const-string v14, "p"

    new-array v9, v13, [Ljava/lang/Class;

    aput-object v10, v9, v15

    sget-object v16, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v16, v9, v17

    sget-object v16, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v16, v9, v18

    invoke-virtual {v12, v14, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 64
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    sub-float/2addr v7, v8

    :try_start_1
    new-array v14, v13, [Ljava/lang/Object;

    aput-object v12, v14, v15

    .line 67
    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    aput-object v16, v14, v17

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v14, v18

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 69
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :goto_0
    :try_start_3
    new-array v0, v13, [Ljava/lang/Object;

    aput-object v12, v0, v15

    const/high16 v6, 0x42200000    # 40.0f

    .line 72
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v0, v17

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v0, v18
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 v6, 0x0

    :try_start_4
    invoke-virtual {v9, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    const/4 v6, 0x0

    .line 74
    :goto_1
    :try_start_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    if-eqz v1, :cond_6

    .line 76
    invoke-virtual {v10, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v0, :cond_6

    .line 78
    :try_start_6
    filled-new-array/range {p7 .. p7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v11, v12, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 80
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_6
    :goto_3
    move-object v6, v12

    goto :goto_5

    :catchall_4
    move-exception v0

    goto :goto_4

    :catchall_5
    move-exception v0

    const/4 v6, 0x0

    .line 85
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "modifier build fallback: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    :try_start_8
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    move-object v6, v0

    .line 91
    :catchall_6
    :goto_5
    :try_start_9
    new-instance v0, Laurabuyfix/SingCapsuleUi$1;

    move-object/from16 p3, v0

    move/from16 p4, v8

    move-wide/from16 p5, p1

    move-object/from16 p7, v6

    move-object/from16 p8, p9

    invoke-direct/range {p3 .. p8}, Laurabuyfix/SingCapsuleUi$1;-><init>(FJLjava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x5a1c991

    invoke-static {v2, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v0

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "render err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-void
.end method

.method public static showSquareNow()V
    .locals 2

    .line 121
    :try_start_0
    invoke-static {}, Laurabuyfix/SingCapsuleView;->peekActive()Laurabuyfix/SingCapsuleView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 123
    new-instance v1, Laurabuyfix/SingCapsuleUi$2;

    invoke-direct {v1}, Laurabuyfix/SingCapsuleUi$2;-><init>()V

    invoke-virtual {v0, v1}, Laurabuyfix/SingCapsuleView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
