.class public final Laurabuyfix/InlineBackCb;
.super Ljava/lang/Object;
.source "InlineBackCb.java"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# instance fields
.field private final host:Laurabuyfix/ReportInline$HostFrame;


# direct methods
.method public constructor <init>(Laurabuyfix/ReportInline$HostFrame;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/InlineBackCb;->host:Laurabuyfix/ReportInline$HostFrame;

    return-void
.end method


# virtual methods
.method public onBackCancelled()V
    .locals 0

    .line 16
    iget-object p0, p0, Laurabuyfix/InlineBackCb;->host:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->onBackCancel()V

    return-void
.end method

.method public onBackInvoked()V
    .locals 0

    .line 17
    iget-object p0, p0, Laurabuyfix/InlineBackCb;->host:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->onBackCommit()V

    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 13
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 14
    :goto_0
    iget-object p0, p0, Laurabuyfix/InlineBackCb;->host:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->onBackProgress(F)V

    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
    .locals 0

    .line 11
    iget-object p0, p0, Laurabuyfix/InlineBackCb;->host:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->onBackStart()V

    return-void
.end method
