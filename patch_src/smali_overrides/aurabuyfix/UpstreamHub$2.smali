.class Laurabuyfix/UpstreamHub$2;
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

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 73
    const-string v0, "\u4e0a\u6e38\u589e\u5f3a\u529f\u80fd\u603b\u89c8"

    const-string v1, "\u2022 #4 CoverFlow \u7529\u52a8\u963b\u5c3c/\u5f39\u7c27/\u9634\u5f71\u4e0e\u53bb\u4e2d\u5fc3\u5361\u63cf\u8fb9\n\u2022 #5 \u4e00\u955c\u5c55\u5f00\u7edf\u4e00\u538b\u6697\u4e0e\u80cc\u666f\u6a21\u7cca\u500d\u7387\n\u2022 #6 \u542c\u6b4c\u6d77\u62a5\u6a21\u677f\uff08\u4e0a\u6e38 5 \u5957\u5468\u671f\u914d\u8272 / \u6697\u591c\u6781\u5149\uff09\n\u2022 #7 \u5fc3\u52a8\u9875\u6392\u7248\u8fb9\u8ddd\u4e0e\u672c\u5730\u6536\u85cf\u8f85\u52a9\n\u2022 #8 \u9177\u72d7\u661f\u6807\u56de\u5f39 / \u7a7a\u6b4c\u5355\u8865\u66f2 / \u6b4c\u540d\u952e\u5e8f\n\u2022 #9 \u9996\u9875\u7fbd\u5316\u6e10\u53d8\u4e0e\u52a8\u6548\u529f\u8017\u4f18\u5316\n\u2022 #11 QQ \u5b98\u65b9 vkey \u6d41\u4e0b\u8f7d\u4e0e\u9b54\u6570\u547d\u540d\n\u2022 #12 \u6279\u91cf\u53ea\u8865\u7a7a\u767d\u6807\u7b7e\u4e0e\u5c01\u9762\n\u2022 #13 ListenBrainz \u52a0\u5bc6\u4ee4\u724c\u542c\u6b4c\u4e0a\u62a5\n\u2022 #15 AI \u4e2d/\u65e5/\u82f1\u9010\u5b57\u6b4c\u8bcd\uff08\u539f\u751f\u6e32\u67d3\u6ce8\u5165\uff09\n\u2022 #17 Apple Music \u98ce\u683c\u524d\u594f\u7b49\u5f85\u70b9\n\u2022 #21 \u56db\u5c42\u4f34\u542c\u73af\u5883\u58f0\u5408\u6210\u5668\uff08\u4e0d\u5360\u97f3\u9891\u7126\u70b9\uff09\n\u2022 #27/#28/#29 AuraPlayer \u4ea4\u63a5\u3001\u9ad8\u5237\u4e0e DSP/\u53d6\u8272\u52a0\u901f"

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
