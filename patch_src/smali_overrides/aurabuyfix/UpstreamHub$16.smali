.class Laurabuyfix/UpstreamHub$16;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 184
    const-string v0, "\u5f53\u524d\u5e95\u5305\u672a\u547d\u4e2d\u951a\u70b9"

    const-string v1, "\u6b64\u529f\u80fd\u5bf9\u5e94\u7684\u5bbf\u4e3b\u6df7\u6dc6\u951a\u70b9\u672a\u5728\u672c\u6b21\u5e95\u5305\u4e2d\u547d\u4e2d\uff0c\u56e0\u6b64\u4e0d\u663e\u793a\u5047\u5f00\u5173\u3002\u8be6\u60c5\u89c1\u6784\u5efa\u4ea4\u63a5\u62a5\u544a\u4e2d\u7684\u9010\u9879\u547d\u4e2d\u8868\u3002"

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
