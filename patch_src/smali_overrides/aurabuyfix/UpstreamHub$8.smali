.class Laurabuyfix/UpstreamHub$8;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->renderInner(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 123
    const-string v0, "\u9177\u72d7\u4fee\u590d\u8be6\u60c5"

    invoke-static {}, Laurabuyfix/KugouFix;->statusSummary()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
