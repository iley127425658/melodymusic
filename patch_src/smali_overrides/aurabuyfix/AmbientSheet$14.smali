.class Laurabuyfix/AmbientSheet$14;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Laurabuyfix/AmbientSheet$OnVal;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->addSliderRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;FLaurabuyfix/AmbientSheet$OnVal;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/AmbientSheet$SliderHolder;


# direct methods
.method constructor <init>(Laurabuyfix/AmbientSheet$SliderHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 653
    iput-object p1, p0, Laurabuyfix/AmbientSheet$14;->val$h:Laurabuyfix/AmbientSheet$SliderHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVal(F)V
    .locals 3

    .line 655
    iget-object v0, p0, Laurabuyfix/AmbientSheet$14;->val$h:Laurabuyfix/AmbientSheet$SliderHolder;

    iget-object v0, v0, Laurabuyfix/AmbientSheet$SliderHolder;->valTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 656
    iget-object v0, p0, Laurabuyfix/AmbientSheet$14;->val$h:Laurabuyfix/AmbientSheet$SliderHolder;

    iget-object v0, v0, Laurabuyfix/AmbientSheet$SliderHolder;->setter:Laurabuyfix/AmbientSheet$OnVal;

    invoke-interface {v0, p1}, Laurabuyfix/AmbientSheet$OnVal;->onVal(F)V

    return-void
.end method
