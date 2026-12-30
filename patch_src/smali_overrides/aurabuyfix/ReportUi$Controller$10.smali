.class Laurabuyfix/ReportUi$Controller$10;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$period:Ljava/lang/String;

.field final synthetic val$startPlays:J

.field final synthetic val$startSecs:J

.field final synthetic val$targetPlays:J

.field final synthetic val$targetSecs:J


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;JJJJLjava/lang/String;)V
    .locals 0

    .line 652
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-wide p2, p0, Laurabuyfix/ReportUi$Controller$10;->val$startPlays:J

    iput-wide p4, p0, Laurabuyfix/ReportUi$Controller$10;->val$targetPlays:J

    iput-wide p6, p0, Laurabuyfix/ReportUi$Controller$10;->val$startSecs:J

    iput-wide p8, p0, Laurabuyfix/ReportUi$Controller$10;->val$targetSecs:J

    iput-object p10, p0, Laurabuyfix/ReportUi$Controller$10;->val$period:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 654
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 655
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v1, p0, Laurabuyfix/ReportUi$Controller$10;->val$startPlays:J

    iget-wide v3, p0, Laurabuyfix/ReportUi$Controller$10;->val$targetPlays:J

    sub-long/2addr v3, v1

    long-to-float v3, v3

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    .line 656
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v1, p0, Laurabuyfix/ReportUi$Controller$10;->val$startSecs:J

    iget-wide v3, p0, Laurabuyfix/ReportUi$Controller$10;->val$targetSecs:J

    sub-long/2addr v3, v1

    long-to-float v3, v3

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v3, p1

    add-long/2addr v1, v3

    iput-wide v1, v0, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    .line 657
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p1, p1, Laurabuyfix/ReportUi$Controller;->summaryTv:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$10;->val$period:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u5171\u542c\u6b4c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v1, v1, Laurabuyfix/ReportUi$Controller;->shownPlays:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u6b21 \u00b7 \u7d2f\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$10;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-wide v1, p0, Laurabuyfix/ReportUi$Controller;->shownSecs:J

    invoke-static {v1, v2}, Laurabuyfix/ReportData;->formatDurationZh(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
