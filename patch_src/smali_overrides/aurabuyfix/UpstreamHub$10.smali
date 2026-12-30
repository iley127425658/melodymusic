.class Laurabuyfix/UpstreamHub$10;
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

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 129
    const-string v0, ""

    const-string v1, "qq_custom_api"

    invoke-static {v1, v0}, Laurabuyfix/HubEnv;->prefStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u81ea\u5b9a\u4e49\u89e3\u6790\u63a5\u53e3"

    const-string v3, "https://example.com/api?mid={mid}"

    invoke-static {v2, v3, v0, v1}, Laurabuyfix/HubDialogs;->showTextInputDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
