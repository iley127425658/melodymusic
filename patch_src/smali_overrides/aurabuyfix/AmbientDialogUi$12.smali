.class Laurabuyfix/AmbientDialogUi$12;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

.field final synthetic val$layerSliders:[Laurabuyfix/AmbientDialogUi$BlueSlider;

.field final synthetic val$layerVals:[Landroid/widget/TextView;

.field final synthetic val$masterSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

.field final synthetic val$presetCards:[Landroid/view/View;

.field final synthetic val$presetSubs:[Landroid/widget/TextView;

.field final synthetic val$statusHolder:[Landroid/widget/TextView;

.field final synthetic val$volSlider:Laurabuyfix/AmbientDialogUi$BlueSlider;

.field final synthetic val$volVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>([Laurabuyfix/AmbientDialogUi$BlueSwitch;[Laurabuyfix/AmbientDialogUi$BlueSwitch;[Landroid/widget/TextView;Landroid/widget/TextView;Laurabuyfix/AmbientDialogUi$BlueSlider;[Landroid/widget/TextView;[Laurabuyfix/AmbientDialogUi$BlueSlider;Landroid/content/Context;[Landroid/view/View;[Landroid/widget/TextView;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 277
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$12;->val$masterSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$12;->val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    iput-object p3, p0, Laurabuyfix/AmbientDialogUi$12;->val$statusHolder:[Landroid/widget/TextView;

    iput-object p4, p0, Laurabuyfix/AmbientDialogUi$12;->val$volVal:Landroid/widget/TextView;

    iput-object p5, p0, Laurabuyfix/AmbientDialogUi$12;->val$volSlider:Laurabuyfix/AmbientDialogUi$BlueSlider;

    iput-object p6, p0, Laurabuyfix/AmbientDialogUi$12;->val$layerVals:[Landroid/widget/TextView;

    iput-object p7, p0, Laurabuyfix/AmbientDialogUi$12;->val$layerSliders:[Laurabuyfix/AmbientDialogUi$BlueSlider;

    iput-object p8, p0, Laurabuyfix/AmbientDialogUi$12;->val$ctx:Landroid/content/Context;

    iput-object p9, p0, Laurabuyfix/AmbientDialogUi$12;->val$presetCards:[Landroid/view/View;

    iput-object p10, p0, Laurabuyfix/AmbientDialogUi$12;->val$presetSubs:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 280
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v0

    .line 281
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$12;->val$masterSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v3}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V

    .line 282
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$12;->val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    aget-object v1, v1, v2

    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v4

    invoke-virtual {v1, v4, v3}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V

    if-nez v0, :cond_1d

    .line 284
    const-string v0, "\u5df2\u5173\u95ed"

    goto :goto_28

    .line 285
    :cond_1d
    invoke-static {}, Laurabuyfix/AmbientSynth;->isOutputting()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "\u6b63\u5728\u8f7b\u67d4\u64ad\u653e"

    goto :goto_28

    .line 286
    :cond_26
    const-string v0, "\u5df2\u5f00\u542f \u00b7 \u968f\u97f3\u4e50\u54cd\u8d77"

    .line 287
    :goto_28
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$12;->val$statusHolder:[Landroid/widget/TextView;

    aget-object v1, v1, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$12;->val$volVal:Landroid/widget/TextView;

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v1

    # invokes: Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;
    invoke-static {v1}, Laurabuyfix/AmbientDialogUi;->access$200(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$12;->val$volSlider:Laurabuyfix/AmbientDialogUi$BlueSlider;

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v1

    invoke-virtual {v0, v1, v3}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setValue(FZ)V

    move v0, v2

    :goto_46
    const/4 v1, 0x4

    if-ge v0, v1, :cond_62

    .line 291
    # invokes: Laurabuyfix/AmbientDialogUi;->layerLevel(I)F
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi;->access$300(I)F

    move-result v1

    .line 292
    iget-object v4, p0, Laurabuyfix/AmbientDialogUi$12;->val$layerVals:[Landroid/widget/TextView;

    aget-object v4, v4, v0

    # invokes: Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;
    invoke-static {v1}, Laurabuyfix/AmbientDialogUi;->access$200(F)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    iget-object v4, p0, Laurabuyfix/AmbientDialogUi$12;->val$layerSliders:[Laurabuyfix/AmbientDialogUi$BlueSlider;

    aget-object v4, v4, v0

    invoke-virtual {v4, v1, v3}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setValue(FZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_46

    .line 295
    :cond_62
    invoke-static {}, Laurabuyfix/AmbientSynth;->activePresetId()Ljava/lang/String;

    move-result-object v0

    move v4, v2

    :goto_67
    if-ge v4, v1, :cond_88

    if-eqz v0, :cond_77

    .line 297
    sget-object v5, Laurabuyfix/AmbientSynth;->PRESET_IDS:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77

    move v5, v3

    goto :goto_78

    :cond_77
    move v5, v2

    .line 298
    :goto_78
    iget-object v6, p0, Laurabuyfix/AmbientDialogUi$12;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Laurabuyfix/AmbientDialogUi$12;->val$presetCards:[Landroid/view/View;

    aget-object v7, v7, v4

    iget-object v8, p0, Laurabuyfix/AmbientDialogUi$12;->val$presetSubs:[Landroid/widget/TextView;

    aget-object v8, v8, v4

    # invokes: Laurabuyfix/AmbientDialogUi;->stylePreset(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;Z)V
    invoke-static {v6, v7, v8, v5}, Laurabuyfix/AmbientDialogUi;->access$400(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;Z)V
    :try_end_85
    .catchall {:try_start_0 .. :try_end_85} :catchall_88

    add-int/lit8 v4, v4, 0x1

    goto :goto_67

    :catchall_88
    :cond_88
    return-void
.end method
