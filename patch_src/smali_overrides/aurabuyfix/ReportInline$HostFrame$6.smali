.class Laurabuyfix/ReportInline$HostFrame$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$HostFrame;->animateTo(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$HostFrame;

.field final synthetic val$a:Landroid/animation/ValueAnimator;

.field final synthetic val$cancelled:[Z

.field final synthetic val$myToken:I

.field final synthetic val$targetH:I


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$HostFrame;[ZILandroid/animation/ValueAnimator;I)V
    .locals 0

    .line 585
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iput-object p2, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$cancelled:[Z

    iput p3, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$myToken:I

    iput-object p4, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$a:Landroid/animation/ValueAnimator;

    iput p5, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$targetH:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 586
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$cancelled:[Z

    const/4 p1, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p0, p1

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 588
    iget p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$myToken:I

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget v0, v0, Laurabuyfix/ReportInline$HostFrame;->token:I

    if-eq p1, v0, :cond_0

    return-void

    .line 589
    :cond_0
    iget-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-object p1, p1, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$a:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    const/4 v0, 0x0

    iput-object v0, p1, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    .line 590
    :cond_1
    iget-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$cancelled:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_2

    return-void

    .line 591
    :cond_2
    iget-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget v0, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$targetH:I

    invoke-static {p1, v0}, Laurabuyfix/ReportInline$HostFrame;->access$900(Laurabuyfix/ReportInline$HostFrame;I)V

    .line 592
    iget p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->val$targetH:I

    if-gtz p1, :cond_3

    iget-object p1, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-boolean p1, p1, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez p1, :cond_3

    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$6;->this$0:Laurabuyfix/ReportInline$HostFrame;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    :cond_3
    return-void
.end method
