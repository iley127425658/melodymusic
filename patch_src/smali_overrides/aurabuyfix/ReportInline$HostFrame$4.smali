.class Laurabuyfix/ReportInline$HostFrame$4;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$HostFrame;->expand()V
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

    .line 539
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 542
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    iget-boolean v0, v0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {v0}, Laurabuyfix/ReportInline$HostFrame;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    const/high16 v1, 0x43160000    # 150.0f

    invoke-static {v0, v1}, Laurabuyfix/ReportInline$HostFrame;->access$700(Laurabuyfix/ReportInline$HostFrame;F)I

    move-result v0

    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    const/high16 v2, 0x42700000    # 60.0f

    invoke-static {v1, v2}, Laurabuyfix/ReportInline$HostFrame;->access$700(Laurabuyfix/ReportInline$HostFrame;F)I

    move-result v1

    iget-object v2, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {v2}, Laurabuyfix/ReportInline$HostFrame;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 544
    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    new-instance v2, Landroid/graphics/Rect;

    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$4;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getWidth()I

    move-result p0

    const/4 v3, 0x1

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2, v3}, Laurabuyfix/ReportInline$HostFrame;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
