.class Laurabuyfix/ScrollFeel$2;
.super Ljava/lang/Object;
.source "ScrollFeel.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ScrollFeel;->attachScroll(Landroid/widget/ScrollView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastY:F

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Landroid/widget/ScrollView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Laurabuyfix/ScrollFeel$2;->val$sv:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 84
    iput p1, p0, Laurabuyfix/ScrollFeel$2;->lastY:F

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .registers 6

    .line 87
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 88
    :cond_7
    iget-object p1, p0, Laurabuyfix/ScrollFeel$2;->val$sv:Landroid/widget/ScrollView;

    const/4 p2, 0x0

    # invokes: Laurabuyfix/ScrollFeel;->findTitle(Landroid/view/View;I)Landroid/widget/TextView;
    invoke-static {p1, p2}, Laurabuyfix/ScrollFeel;->access$000(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_4a

    .line 90
    iget-object p2, p0, Laurabuyfix/ScrollFeel$2;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 p4, 0x41000000    # 8.0f

    invoke-static {p2, p4}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    int-to-float p4, p3

    const p5, 0x3e3851ec    # 0.18f

    mul-float/2addr p5, p4

    .line 91
    invoke-static {p2, p5}, Ljava/lang/Math;->min(FF)F

    move-result p2

    neg-float p2, p2

    .line 92
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 93
    iget-object p2, p0, Laurabuyfix/ScrollFeel$2;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 p5, 0x435c0000    # 220.0f

    invoke-static {p2, p5}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 p5, 0x1

    invoke-static {p5, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p4, p2

    const p2, 0x3ee66666    # 0.45f

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p4, 0x3f800000    # 1.0f

    sub-float/2addr p4, p2

    .line 94
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_4a
    int-to-float p1, p3

    .line 96
    iput p1, p0, Laurabuyfix/ScrollFeel$2;->lastY:F
    :try_end_4d
    .catchall {:try_start_0 .. :try_end_4d} :catchall_4d

    :catchall_4d
    return-void
.end method
