.class Laurabuyfix/UpstreamHub$3;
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

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 98
    const-string v0, "seamlessBackdropBlurScale"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefFloat(Ljava/lang/String;F)F

    move-result v4

    const-string v7, "seamlessBackdropBlurScale"

    const/high16 v8, 0x3f800000    # 1.0f

    const-string v2, "\u80cc\u666f\u6a21\u7cca\u500d\u7387"

    const-string v3, "\u6a21\u7cca\u5f3a\u5ea6"

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static/range {v2 .. v8}, Laurabuyfix/HubDialogs;->showFloatSliderDialog(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;F)V

    return-void
.end method
