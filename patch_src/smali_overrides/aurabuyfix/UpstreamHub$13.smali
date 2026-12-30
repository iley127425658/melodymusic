.class Laurabuyfix/UpstreamHub$13;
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

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Laurabuyfix/NativePatchInfo;->statusText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\u7eaf Java DspOptim \u9884\u8ba1\u7b97\u6a21\u5757\u5df2\u968f\u5305\u5e76\u901a\u8fc7\u5355\u6d4b\uff1b\u4e3a\u4e0d\u7834\u574f Java \u56de\u9000\u97f3\u9891\u94fe\u6570\u636e\u6d41\uff0c\u672a\u5bf9\u6df7\u6dc6 DSP \u5185\u5c42\u5faa\u73af\u505a\u5f3a\u6539\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSP \u4f18\u5316\u8bf4\u660e"

    invoke-static {v1, v0}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
