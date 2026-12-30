.class final Laurabuyfix/TrafficChart$5;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart;->ensurePreflight(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 204
    instance-of p0, p1, Laurabuyfix/TrafficChart$TrafficBarView;

    if-eqz p0, :cond_0

    .line 205
    check-cast p1, Laurabuyfix/TrafficChart$TrafficBarView;

    .line 206
    invoke-static {p1}, Laurabuyfix/TrafficChart;->access$802(Laurabuyfix/TrafficChart$TrafficBarView;)Laurabuyfix/TrafficChart$TrafficBarView;

    .line 207
    invoke-static {}, Laurabuyfix/TrafficChart;->access$700()[I

    move-result-object p0

    invoke-virtual {p1, p0}, Laurabuyfix/TrafficChart$TrafficBarView;->updateTheme([I)V

    .line 208
    invoke-virtual {p1}, Laurabuyfix/TrafficChart$TrafficBarView;->loadAsync()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
