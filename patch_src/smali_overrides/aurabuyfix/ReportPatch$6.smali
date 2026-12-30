.class Laurabuyfix/ReportPatch$6;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPatch;->applySkinAndMotion(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctrlRef:Ljava/lang/Object;

.field final synthetic val$gen:I

.field final synthetic val$main:I

.field final synthetic val$mode:I

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$sig:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;ILandroid/view/View;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 497
    iput-object p1, p0, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/ReportPatch$6;->val$sig:Ljava/lang/String;

    iput p3, p0, Laurabuyfix/ReportPatch$6;->val$gen:I

    iput-object p4, p0, Laurabuyfix/ReportPatch$6;->val$root:Landroid/view/View;

    iput p5, p0, Laurabuyfix/ReportPatch$6;->val$main:I

    iput p6, p0, Laurabuyfix/ReportPatch$6;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 19

    move-object/from16 v1, p0

    .line 500
    :try_start_2
    # getter for: Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;
    invoke-static {}, Laurabuyfix/ReportPatch;->access$200()Ljava/util/WeakHashMap;

    move-result-object v2

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_ec

    .line 501
    :try_start_7
    # getter for: Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;
    invoke-static {}, Laurabuyfix/ReportPatch;->access$200()Ljava/util/WeakHashMap;

    move-result-object v0

    iget-object v3, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    invoke-virtual {v0, v3}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/ReportPatch$SkinState;

    if-eqz v0, :cond_e7

    .line 502
    iget-object v3, v1, Laurabuyfix/ReportPatch$6;->val$sig:Ljava/lang/String;

    iget-object v4, v0, Laurabuyfix/ReportPatch$SkinState;->lastSig:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e7

    iget v0, v0, Laurabuyfix/ReportPatch$SkinState;->gen:I

    iget v3, v1, Laurabuyfix/ReportPatch$6;->val$gen:I

    if-eq v0, v3, :cond_27

    goto/16 :goto_e7

    .line 503
    :cond_27
    monitor-exit v2
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_e9

    .line 504
    :try_start_28
    iget-object v0, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    # invokes: Laurabuyfix/ReportPatch;->isDisposed(Ljava/lang/Object;)Z
    invoke-static {v0}, Laurabuyfix/ReportPatch;->access$500(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    return-void

    .line 505
    :cond_31
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 506
    iget-object v0, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v2, "tabTvs"

    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 507
    instance-of v2, v0, [Landroid/widget/TextView;

    const/4 v9, 0x0

    if-eqz v2, :cond_53

    .line 508
    check-cast v0, [Landroid/widget/TextView;

    array-length v2, v0

    move v3, v9

    :goto_47
    if-ge v3, v2, :cond_53

    aget-object v4, v0, v3

    if-eqz v4, :cond_50

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    .line 510
    :cond_53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 511
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 512
    iget-object v2, v1, Laurabuyfix/ReportPatch$6;->val$root:Landroid/view/View;

    iget v3, v1, Laurabuyfix/ReportPatch$6;->val$main:I

    iget-object v4, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    # invokes: Laurabuyfix/ReportPatch;->origAccentOf(Ljava/lang/Object;)I
    invoke-static {v4}, Laurabuyfix/ReportPatch;->access$700(Ljava/lang/Object;)I

    move-result v4

    iget-object v6, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v7, "summaryTv"

    .line 513
    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v6, v7}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v0

    move-object v8, v10

    .line 512
    # invokes: Laurabuyfix/ReportPatch;->collectSkinViews(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    invoke-static/range {v2 .. v8}, Laurabuyfix/ReportPatch;->access$800(Landroid/view/View;IILjava/util/HashSet;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_74
    .catchall {:try_start_28 .. :try_end_74} :catchall_ec

    const/4 v2, 0x0

    .line 517
    :try_start_75
    iget-object v3, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v4, "rhythmView"

    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v3, v4}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 518
    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_84

    check-cast v3, Landroid/view/View;
    :try_end_83
    .catchall {:try_start_75 .. :try_end_83} :catchall_b2

    goto :goto_85

    :cond_84
    move-object v3, v2

    .line 519
    :goto_85
    :try_start_85
    iget-object v4, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v5, "genreCardBox"

    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v4, v5}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 520
    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_9a

    .line 521
    check-cast v4, Landroid/view/ViewGroup;

    const-string v5, "aurabuyfix.ReportUi$GenrePieView"

    # invokes: Laurabuyfix/ReportPatch;->findViewByClassName(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    invoke-static {v4, v5}, Laurabuyfix/ReportPatch;->access$900(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4
    :try_end_99
    .catchall {:try_start_85 .. :try_end_99} :catchall_af

    goto :goto_9b

    :cond_9a
    move-object v4, v2

    .line 524
    :goto_9b
    :try_start_9b
    iget-object v5, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v6, "rhythmSubTv"

    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v5, v6}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 525
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_aa

    move-object v2, v5

    check-cast v2, Landroid/widget/TextView;

    .line 526
    :cond_aa
    invoke-static {v3, v4, v2}, Laurabuyfix/ChartRoll;->rollAll(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    :try_end_ad
    .catchall {:try_start_9b .. :try_end_ad} :catchall_b0

    move-object v15, v3

    goto :goto_b4

    :catchall_af
    move-object v4, v2

    :catchall_b0
    move-object v2, v3

    goto :goto_b3

    :catchall_b2
    move-object v4, v2

    :goto_b3
    move-object v15, v2

    :goto_b4
    move-object/from16 v16, v4

    .line 528
    :try_start_b6
    iget-object v2, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    const-string v3, "dark"

    # invokes: Laurabuyfix/ReportPatch;->getFieldQuiet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v2, v3}, Laurabuyfix/ReportPatch;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 529
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_cb

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_cb

    const/4 v9, 0x1

    :cond_cb
    move v14, v9

    .line 530
    iget-object v11, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    iget v12, v1, Laurabuyfix/ReportPatch$6;->val$mode:I

    iget v13, v1, Laurabuyfix/ReportPatch$6;->val$main:I

    iget v2, v1, Laurabuyfix/ReportPatch$6;->val$gen:I

    move/from16 v17, v2

    # invokes: Laurabuyfix/ReportPatch;->applyChartOverlays(Ljava/lang/Object;IIZLandroid/view/View;Landroid/view/View;I)V
    invoke-static/range {v11 .. v17}, Laurabuyfix/ReportPatch;->access$1000(Ljava/lang/Object;IIZLandroid/view/View;Landroid/view/View;I)V

    .line 531
    iget-object v2, v1, Laurabuyfix/ReportPatch$6;->val$root:Landroid/view/View;

    iget-object v3, v1, Laurabuyfix/ReportPatch$6;->val$ctrlRef:Ljava/lang/Object;

    # invokes: Laurabuyfix/ReportPatch;->ssOf(Ljava/lang/Object;)Laurabuyfix/ReportPatch$SkinState;
    invoke-static {v3}, Laurabuyfix/ReportPatch;->access$1100(Ljava/lang/Object;)Laurabuyfix/ReportPatch$SkinState;

    move-result-object v3

    iget v4, v1, Laurabuyfix/ReportPatch$6;->val$gen:I

    # invokes: Laurabuyfix/ReportPatch;->playStagger(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V
    invoke-static {v0, v10, v2, v3, v4}, Laurabuyfix/ReportPatch;->access$1200(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V
    :try_end_e6
    .catchall {:try_start_b6 .. :try_end_e6} :catchall_ec

    goto :goto_f0

    .line 502
    :cond_e7
    :goto_e7
    :try_start_e7
    monitor-exit v2

    return-void

    :catchall_e9
    move-exception v0

    .line 503
    monitor-exit v2
    :try_end_eb
    .catchall {:try_start_e7 .. :try_end_eb} :catchall_e9

    :try_start_eb
    throw v0
    :try_end_ec
    .catchall {:try_start_eb .. :try_end_ec} :catchall_ec

    :catchall_ec
    move-exception v0

    .line 533
    # invokes: Laurabuyfix/ReportPatch;->logErr(Ljava/lang/Throwable;)V
    invoke-static {v0}, Laurabuyfix/ReportPatch;->access$1300(Ljava/lang/Throwable;)V

    :goto_f0
    return-void
.end method
