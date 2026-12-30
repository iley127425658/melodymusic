.class Laurabuyfix/TrafficChart$TrafficBarView$1;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/TrafficChart$TrafficBarView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/TrafficChart$TrafficBarView;


# direct methods
.method constructor <init>(Laurabuyfix/TrafficChart$TrafficBarView;)V
    .locals 0

    .line 630
    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView$1;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 632
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$1;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    invoke-static {v0}, Laurabuyfix/TrafficChart$TrafficBarView;->access$1200(Laurabuyfix/TrafficChart$TrafficBarView;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 633
    :cond_0
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$1;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    invoke-virtual {v0}, Laurabuyfix/TrafficChart$TrafficBarView;->loadAsync()V

    .line 634
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$1;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Laurabuyfix/TrafficChart$TrafficBarView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
