.class Laurabuyfix/TrafficChart$TrafficBarView$2;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart$TrafficBarView;->loadAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/TrafficChart$TrafficBarView;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$range:I


# direct methods
.method constructor <init>(Laurabuyfix/TrafficChart$TrafficBarView;Landroid/content/Context;I)V
    .locals 0

    .line 672
    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    iput-object p2, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->val$ctx:Landroid/content/Context;

    iput p3, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->val$range:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 675
    :try_start_0
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->val$ctx:Landroid/content/Context;

    iget v1, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->val$range:I

    invoke-static {v0, v1}, Laurabuyfix/TrafficChart;->access$1700(Landroid/content/Context;I)Laurabuyfix/TrafficChart$CatSnap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 677
    :goto_0
    invoke-static {}, Laurabuyfix/TrafficChart;->access$1600()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Laurabuyfix/TrafficChart$TrafficBarView$2$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/TrafficChart$TrafficBarView$2$1;-><init>(Laurabuyfix/TrafficChart$TrafficBarView$2;Laurabuyfix/TrafficChart$CatSnap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
