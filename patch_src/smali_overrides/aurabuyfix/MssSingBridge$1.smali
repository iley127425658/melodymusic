.class final Laurabuyfix/MssSingBridge$1;
.super Ljava/lang/Object;
.source "MssSingBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MssSingBridge;->preloadModelAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 172
    invoke-static {}, Laurabuyfix/MssSingBridge;->access$100()Z

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    invoke-static {v1}, Laurabuyfix/MssSingBridge;->access$200(Z)Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Laurabuyfix/MssSingBridge;->access$200(Z)Z

    move-result p0

    :goto_0
    if-nez p0, :cond_1

    .line 173
    invoke-static {}, Laurabuyfix/MssSingBridge;->access$100()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1}, Laurabuyfix/MssSingBridge;->access$200(Z)Z

    move-result p0

    .line 174
    :cond_1
    invoke-static {v0}, Laurabuyfix/MssSingBridge;->access$302(Z)Z

    if-nez p0, :cond_2

    .line 176
    invoke-static {v1}, Laurabuyfix/MssSingBridge;->access$402(Z)Z

    const-string p0, "ALL BACKENDS FAILED (cascade then cpu-only)"

    .line 177
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->access$500(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
