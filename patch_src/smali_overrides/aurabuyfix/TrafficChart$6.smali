.class final Laurabuyfix/TrafficChart$6;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart;->refreshLiveViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 220
    invoke-static {}, Laurabuyfix/TrafficChart;->access$800()Laurabuyfix/TrafficChart$TrafficBarView;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 222
    invoke-static {}, Laurabuyfix/TrafficChart;->access$700()[I

    move-result-object v0

    invoke-virtual {p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView;->updateTheme([I)V

    .line 223
    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->loadAsync()V

    :cond_0
    return-void
.end method
