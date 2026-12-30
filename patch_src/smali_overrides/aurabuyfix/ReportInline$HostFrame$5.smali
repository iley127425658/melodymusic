.class Laurabuyfix/ReportInline$HostFrame$5;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$myToken:I


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$HostFrame;I)V
    .locals 0

    .line 578
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$5;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iput p2, p0, Laurabuyfix/ReportInline$HostFrame$5;->val$myToken:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 580
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame$5;->val$myToken:I

    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame$5;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget v1, v1, Laurabuyfix/ReportInline$HostFrame;->token:I

    if-eq v0, v1, :cond_0

    return-void

    .line 581
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 582
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$5;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-static {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->access$900(Laurabuyfix/ReportInline$HostFrame;I)V

    return-void
.end method
