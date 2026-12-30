.class Laurabuyfix/TrafficChart$TrafficBarView$2$1;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart$TrafficBarView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/TrafficChart$TrafficBarView$2;

.field final synthetic val$res:Laurabuyfix/TrafficChart$CatSnap;


# direct methods
.method constructor <init>(Laurabuyfix/TrafficChart$TrafficBarView$2;Laurabuyfix/TrafficChart$CatSnap;)V
    .locals 0

    .line 677
    iput-object p1, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->this$1:Laurabuyfix/TrafficChart$TrafficBarView$2;

    iput-object p2, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->val$res:Laurabuyfix/TrafficChart$CatSnap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 679
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->this$1:Laurabuyfix/TrafficChart$TrafficBarView$2;

    iget-object v0, v0, Laurabuyfix/TrafficChart$TrafficBarView$2;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->access$1802(Laurabuyfix/TrafficChart$TrafficBarView;Z)Z

    .line 680
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->val$res:Laurabuyfix/TrafficChart$CatSnap;

    if-eqz v0, :cond_0

    .line 681
    iget-object v0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->this$1:Laurabuyfix/TrafficChart$TrafficBarView$2;

    iget-object v0, v0, Laurabuyfix/TrafficChart$TrafficBarView$2;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    iget-object v1, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->val$res:Laurabuyfix/TrafficChart$CatSnap;

    invoke-static {v0, v1}, Laurabuyfix/TrafficChart$TrafficBarView;->access$1902(Laurabuyfix/TrafficChart$TrafficBarView;Laurabuyfix/TrafficChart$CatSnap;)Laurabuyfix/TrafficChart$CatSnap;

    .line 682
    iget-object p0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2$1;->this$1:Laurabuyfix/TrafficChart$TrafficBarView$2;

    iget-object p0, p0, Laurabuyfix/TrafficChart$TrafficBarView$2;->this$0:Laurabuyfix/TrafficChart$TrafficBarView;

    invoke-virtual {p0}, Laurabuyfix/TrafficChart$TrafficBarView;->invalidate()V

    :cond_0
    return-void
.end method
