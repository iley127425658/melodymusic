.class Laurabuyfix/TrafficChart$3$1;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart$3;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/TrafficChart$3;

.field final synthetic val$innerComp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/TrafficChart$3;Ljava/lang/Object;)V
    .locals 0

    .line 184
    iput-object p1, p0, Laurabuyfix/TrafficChart$3$1;->this$0:Laurabuyfix/TrafficChart$3;

    iput-object p2, p0, Laurabuyfix/TrafficChart$3$1;->val$innerComp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 186
    iget-object p0, p0, Laurabuyfix/TrafficChart$3$1;->val$innerComp:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/TrafficChart;->access$600(Ljava/lang/Object;)V

    return-void
.end method
