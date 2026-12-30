.class Laurabuyfix/HubDialogs$11;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showFloatSliderDialog(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$max:F

.field final synthetic val$min:F

.field final synthetic val$prefKey:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(FFLandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 642
    iput p1, p0, Laurabuyfix/HubDialogs$11;->val$min:F

    iput p2, p0, Laurabuyfix/HubDialogs$11;->val$max:F

    iput-object p3, p0, Laurabuyfix/HubDialogs$11;->val$tv:Landroid/widget/TextView;

    iput-object p4, p0, Laurabuyfix/HubDialogs$11;->val$label:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/HubDialogs$11;->val$prefKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 644
    iget p1, p0, Laurabuyfix/HubDialogs$11;->val$min:F

    iget p3, p0, Laurabuyfix/HubDialogs$11;->val$max:F

    sub-float/2addr p3, p1

    int-to-float p2, p2

    mul-float/2addr p3, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p3, p2

    add-float/2addr p1, p3

    .line 645
    iget-object p3, p0, Laurabuyfix/HubDialogs$11;->val$tv:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Laurabuyfix/HubDialogs$11;->val$label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "%"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 646
    iget-object p2, p0, Laurabuyfix/HubDialogs$11;->val$prefKey:Ljava/lang/String;

    if-eqz p2, :cond_0

    invoke-static {p2, p1}, Laurabuyfix/HubEnv;->putFloat(Ljava/lang/String;F)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
