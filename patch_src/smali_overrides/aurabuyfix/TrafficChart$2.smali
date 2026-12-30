.class final Laurabuyfix/TrafficChart$2;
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

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 154
    invoke-static {p1}, Laurabuyfix/TrafficChart;->access$200(Ljava/lang/Object;)I

    move-result p0

    const/4 p1, 0x0

    if-gez p0, :cond_0

    return-object p1

    .line 156
    :cond_0
    invoke-static {p0}, Laurabuyfix/TrafficChart;->access$300(I)V

    .line 157
    :try_start_0
    invoke-static {}, Laurabuyfix/TrafficChart;->access$400()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/TrafficChart;->access$400()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    :catchall_0
    :cond_1
    invoke-static {}, Laurabuyfix/TrafficChart;->access$500()V

    return-object p1
.end method
