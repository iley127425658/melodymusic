.class final Laurabuyfix/TrafficChart$1;
.super Ljava/lang/Object;
.source "TrafficChart.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TrafficChart;->renderCard(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 90
    iput-object p1, p0, Laurabuyfix/TrafficChart$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 92
    invoke-static {}, Laurabuyfix/TrafficChart;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {}, Laurabuyfix/TrafficChart;->access$000()Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Laurabuyfix/TrafficChart$1;->val$composer:Ljava/lang/Object;

    const/16 v2, 0x30

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "\u6d41\u91cf\u6d88\u8017"

    filled-new-array {v3, v1, p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
