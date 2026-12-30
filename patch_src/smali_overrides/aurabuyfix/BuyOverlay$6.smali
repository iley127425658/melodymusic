.class final Laurabuyfix/BuyOverlay$6;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyOverlay;->pollWebReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 667
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 667
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Laurabuyfix/BuyOverlay$6;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_1

    const-string p0, "1"

    .line 669
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    .line 670
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$1202(Z)Z

    .line 672
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1400()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1500()F

    move-result p0

    const p1, 0x3f7f9db2    # 0.9985f

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_0

    .line 673
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1600()V

    goto :goto_0

    .line 674
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1300()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 675
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1700()V

    goto :goto_0

    .line 678
    :cond_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$1800()V

    :cond_2
    :goto_0
    return-void
.end method
