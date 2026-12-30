.class Laurabuyfix/ReportUi$Controller$11;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;->animateSummary(Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;

.field final synthetic val$anim:Landroid/animation/ValueAnimator;

.field final synthetic val$cancelled:[Z

.field final synthetic val$period:Ljava/lang/String;

.field final synthetic val$targetPlays:J

.field final synthetic val$targetSecs:J


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;[ZLandroid/animation/ValueAnimator;JJLjava/lang/String;)V
    .locals 0

    .line 660
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$11;->val$cancelled:[Z

    iput-object p3, p0, Laurabuyfix/ReportUi$Controller$11;->val$anim:Landroid/animation/ValueAnimator;

    iput-wide p4, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetPlays:J

    iput-wide p6, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetSecs:J

    iput-object p8, p0, Laurabuyfix/ReportUi$Controller$11;->val$period:Ljava/lang/String;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 661
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$11;->val$cancelled:[Z

    const/4 p1, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p0, p1

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .line 663
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->val$cancelled:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_0

    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p1, p1, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$11;->val$anim:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_0

    .line 664
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v0, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetPlays:J

    iput-wide v0, p1, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v0, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetSecs:J

    iput-wide v0, p1, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    .line 665
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p1, p1, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$11;->val$period:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u5171\u542c\u6b4c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetPlays:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u6b21 \u00b7 \u7d2f\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Laurabuyfix/ReportUi$Controller$11;->val$targetSecs:J

    invoke-static {v1, v2}, Laurabuyfix/ReportData;->formatDurationZh(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 666
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$11;->this$0:Laurabuyfix/ReportUi$Controller;

    const/4 p1, 0x0

    iput-object p1, p0, Laurabuyfix/ReportUi$Controller;->summaryAnim:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method
