.class Laurabuyfix/HubDialogs$10;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->addSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FLandroid/widget/TextView;Laurabuyfix/HubDialogs$OnFloatChange;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/HubDialogs$OnFloatChange;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$summaryTv:Landroid/widget/TextView;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Laurabuyfix/HubDialogs$OnFloatChange;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 610
    iput-object p1, p0, Laurabuyfix/HubDialogs$10;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/HubDialogs$10;->val$label:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/HubDialogs$10;->val$cb:Laurabuyfix/HubDialogs$OnFloatChange;

    iput-object p4, p0, Laurabuyfix/HubDialogs$10;->val$summaryTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 612
    iget-object p1, p0, Laurabuyfix/HubDialogs$10;->val$tv:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Laurabuyfix/HubDialogs$10;->val$label:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    iget-object p1, p0, Laurabuyfix/HubDialogs$10;->val$cb:Laurabuyfix/HubDialogs$OnFloatChange;

    int-to-float p2, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p2, p3

    invoke-interface {p1, p2}, Laurabuyfix/HubDialogs$OnFloatChange;->onVal(F)V

    .line 614
    iget-object p1, p0, Laurabuyfix/HubDialogs$10;->val$summaryTv:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    invoke-static {}, Laurabuyfix/HubDialogs;->access$200()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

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
