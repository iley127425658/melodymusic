.class Laurabuyfix/UpstreamHub$5;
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

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 108
    const-string v0, "\u6d77\u62a5\u6a21\u677f"

    const-string v1, "\u5728\u542c\u6b4c\u7edf\u8ba1\u9875\u5bfc\u51fa\u6d77\u62a5\u540e\uff0c\u70b9\u51fb\u9884\u89c8\u5f39\u7a97\u4e2d\u7684\u300c\u5207\u6362\u6a21\u677f\u300d\u5373\u53ef\u5728 5 \u5957\u6a21\u677f\u95f4\u5faa\u73af\u5207\u6362\uff1a\u7ecf\u5178\u6d77\u6e7e\u84dd / \u4e0a\u6e38\u5468\u671f\u914d\u8272 / \u6697\u591c\u6781\u5149\u73bb\u7483 / \u6d45\u8272\u6781\u7b80 / \u6df1\u8272\u73bb\u7483\uff1b\u9884\u89c8\u5f39\u7a97\u8fd8\u652f\u6301\u52fe\u9009\u6a21\u5757\u81ea\u52a8\u987a\u6392\u4e0e QQ/\u5fae\u4fe1\u6e20\u9053\u5206\u4eab\u3002"

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
