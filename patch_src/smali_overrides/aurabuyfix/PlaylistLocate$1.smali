.class Laurabuyfix/PlaylistLocate$1;
.super Ljava/lang/Object;
.source "PlaylistLocate.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PlaylistLocate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 2

    .line 159
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$000()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 161
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$100()Laurabuyfix/PlaylistLocate$OverlayView;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$200()V

    goto :goto_0

    .line 163
    :cond_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$300()Landroid/app/Activity;

    move-result-object v1

    if-ne v0, v1, :cond_1

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$100()Laurabuyfix/PlaylistLocate$OverlayView;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$100()Laurabuyfix/PlaylistLocate$OverlayView;

    move-result-object v1

    invoke-virtual {v1}, Laurabuyfix/PlaylistLocate$OverlayView;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {v0}, Laurabuyfix/PlaylistLocate;->access$400(Landroid/app/Activity;)V

    .line 164
    :cond_2
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$100()Laurabuyfix/PlaylistLocate$OverlayView;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {p1, p2}, Laurabuyfix/PlaylistLocate;->access$500(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 166
    const-string p2, "PlaylistLocate"

    const-string v0, "frame"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    :cond_3
    :goto_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
