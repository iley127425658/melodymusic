.class Laurabuyfix/ReportInline$HostFrame$2;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportInline$HostFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$HostFrame;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$HostFrame;)V
    .locals 0

    .line 435
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .line 438
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-boolean v0, v0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-object v0, v0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_1

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-boolean v0, v0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {v0}, Laurabuyfix/ReportInline$HostFrame;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 439
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-static {v0}, Laurabuyfix/ReportInline$HostFrame;->access$400(Laurabuyfix/ReportInline$HostFrame;)I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_1

    .line 440
    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget v1, v1, Laurabuyfix/ReportInline$HostFrame;->curH:I

    sub-int v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x4

    if-le v1, v2, :cond_1

    .line 441
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$2;->this$0:Laurabuyfix/ReportInline$HostFrame;

    const-wide/16 v1, 0x118

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/ReportInline$HostFrame;->access$500(Laurabuyfix/ReportInline$HostFrame;IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
