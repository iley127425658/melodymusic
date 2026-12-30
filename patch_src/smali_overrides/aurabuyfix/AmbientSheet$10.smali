.class Laurabuyfix/AmbientSheet$10;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cPillOffBg:I

.field final synthetic val$cPillOffFg:I

.field final synthetic val$cPillOnBg:I

.field final synthetic val$cPillOnFg:I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$fSw:Landroid/widget/Switch;

.field final synthetic val$holders:Ljava/util/List;

.field final synthetic val$masterSw:Landroid/widget/Switch;

.field final synthetic val$pBtns:[Landroid/widget/TextView;

.field final synthetic val$pMap:[I

.field final synthetic val$refreshGuard:[Z

.field final synthetic val$statusTv:Landroid/widget/TextView;

.field final synthetic val$warnTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>([ZLandroid/widget/Switch;Landroid/widget/Switch;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/List;[I[Landroid/widget/TextView;IILandroid/content/Context;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 555
    iput-object p1, p0, Laurabuyfix/AmbientSheet$10;->val$refreshGuard:[Z

    iput-object p2, p0, Laurabuyfix/AmbientSheet$10;->val$masterSw:Landroid/widget/Switch;

    iput-object p3, p0, Laurabuyfix/AmbientSheet$10;->val$fSw:Landroid/widget/Switch;

    iput-object p4, p0, Laurabuyfix/AmbientSheet$10;->val$statusTv:Landroid/widget/TextView;

    iput-object p5, p0, Laurabuyfix/AmbientSheet$10;->val$warnTv:Landroid/widget/TextView;

    iput-object p6, p0, Laurabuyfix/AmbientSheet$10;->val$holders:Ljava/util/List;

    iput-object p7, p0, Laurabuyfix/AmbientSheet$10;->val$pMap:[I

    iput-object p8, p0, Laurabuyfix/AmbientSheet$10;->val$pBtns:[Landroid/widget/TextView;

    iput p9, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOnBg:I

    iput p10, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOffBg:I

    iput-object p11, p0, Laurabuyfix/AmbientSheet$10;->val$ctx:Landroid/content/Context;

    iput p12, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOnFg:I

    iput p13, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOffFg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, "\u5df2\u5f00\u542f \u00b7 \u4e3b\u97f3\u91cf "

    const-string v1, "\u672a\u5f00\u542f \u00b7 \u4e3b\u97f3\u91cf "

    .line 557
    iget-object v2, p0, Laurabuyfix/AmbientSheet$10;->val$refreshGuard:[Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    aput-boolean v4, v2, v3

    .line 559
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v2

    .line 560
    iget-object v5, p0, Laurabuyfix/AmbientSheet$10;->val$masterSw:Landroid/widget/Switch;

    invoke-virtual {v5, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 561
    iget-object v5, p0, Laurabuyfix/AmbientSheet$10;->val$fSw:Landroid/widget/Switch;

    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 562
    iget-object v5, p0, Laurabuyfix/AmbientSheet$10;->val$statusTv:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v6, "%"

    const/high16 v7, 0x42c80000    # 100.0f

    if-eqz v2, :cond_0

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v0

    mul-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "% \u00b7 \u6b63\u5728\u8f7b\u67d4\u64ad\u653e"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 563
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v1

    mul-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 562
    :goto_0
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 564
    iget-object v0, p0, Laurabuyfix/AmbientSheet$10;->val$warnTv:Landroid/widget/TextView;

    invoke-static {}, Laurabuyfix/AmbientBlockHelper;->isBlocked()Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 565
    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v0

    invoke-static {}, Laurabuyfix/AmbientSynth;->vinylLevel()F

    move-result v1

    invoke-static {}, Laurabuyfix/AmbientSynth;->rainLevel()F

    move-result v2

    invoke-static {}, Laurabuyfix/AmbientSynth;->fireLevel()F

    move-result v5

    invoke-static {}, Laurabuyfix/AmbientSynth;->oceanLevel()F

    move-result v8

    const/4 v9, 0x5

    new-array v10, v9, [F

    aput v0, v10, v3

    aput v1, v10, v4

    const/4 v0, 0x2

    aput v2, v10, v0

    const/4 v0, 0x3

    aput v5, v10, v0

    const/4 v0, 0x4

    aput v8, v10, v0

    move v1, v3

    .line 566
    :goto_2
    iget-object v2, p0, Laurabuyfix/AmbientSheet$10;->val$holders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    if-ge v1, v9, :cond_2

    .line 567
    iget-object v2, p0, Laurabuyfix/AmbientSheet$10;->val$holders:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/AmbientSheet$SliderHolder;

    .line 568
    iget-object v5, v2, Laurabuyfix/AmbientSheet$SliderHolder;->valTv:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget v11, v10, v1

    mul-float/2addr v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    iget-object v2, v2, Laurabuyfix/AmbientSheet$SliderHolder;->bar:Laurabuyfix/AmbientSheet$CleanSlider;

    aget v5, v10, v1

    invoke-virtual {v2, v5}, Laurabuyfix/AmbientSheet$CleanSlider;->setProgress(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 572
    :cond_2
    :try_start_2
    invoke-static {}, Laurabuyfix/AmbientSynth;->activePresetId()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    const/4 v1, 0x0

    :goto_3
    move v2, v3

    :goto_4
    if-ge v2, v0, :cond_6

    if-eqz v1, :cond_3

    .line 575
    :try_start_3
    sget-object v5, Laurabuyfix/AmbientSynth;->PRESET_IDS:[Ljava/lang/String;

    iget-object v6, p0, Laurabuyfix/AmbientSheet$10;->val$pMap:[I

    aget v6, v6, v2

    aget-object v5, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v5, :cond_3

    move v5, v4

    goto :goto_5

    :catchall_1
    :cond_3
    move v5, v3

    .line 576
    :goto_5
    :try_start_4
    iget-object v6, p0, Laurabuyfix/AmbientSheet$10;->val$pBtns:[Landroid/widget/TextView;

    aget-object v6, v6, v2

    if-eqz v5, :cond_4

    iget v7, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOnBg:I

    goto :goto_6

    :cond_4
    iget v7, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOffBg:I

    :goto_6
    iget-object v8, p0, Laurabuyfix/AmbientSheet$10;->val$ctx:Landroid/content/Context;

    const/high16 v9, 0x41a80000    # 21.0f

    invoke-static {v8, v9}, Laurabuyfix/AmbientSheet;->access$600(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v7, v8}, Laurabuyfix/AmbientSheet;->access$700(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 577
    iget-object v6, p0, Laurabuyfix/AmbientSheet$10;->val$pBtns:[Landroid/widget/TextView;

    aget-object v6, v6, v2

    if-eqz v5, :cond_5

    iget v5, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOnFg:I

    goto :goto_7

    :cond_5
    iget v5, p0, Laurabuyfix/AmbientSheet$10;->val$cPillOffFg:I

    :goto_7
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 580
    :catchall_2
    :cond_6
    iget-object v0, p0, Laurabuyfix/AmbientSheet$10;->val$refreshGuard:[Z

    aput-boolean v3, v0, v3

    return-void
.end method
