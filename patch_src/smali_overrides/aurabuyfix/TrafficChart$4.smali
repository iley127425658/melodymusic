.class final Laurabuyfix/TrafficChart$4;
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

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 198
    instance-of p0, p1, Landroid/content/Context;

    if-eqz p0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p1

    .line 199
    :goto_0
    new-instance p0, Laurabuyfix/TrafficChart$TrafficBarView;

    invoke-static {}, Laurabuyfix/TrafficChart;->access$700()[I

    move-result-object v0

    invoke-direct {p0, p1, v0}, Laurabuyfix/TrafficChart$TrafficBarView;-><init>(Landroid/content/Context;[I)V

    return-object p0
.end method
