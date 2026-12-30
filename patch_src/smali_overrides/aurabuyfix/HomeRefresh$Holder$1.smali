.class Laurabuyfix/HomeRefresh$Holder$1;
.super Ljava/lang/Object;
.source "HomeRefresh.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRefresh$Holder;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HomeRefresh$Holder;


# direct methods
.method constructor <init>(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0

    .line 75
    iput-object p1, p0, Laurabuyfix/HomeRefresh$Holder$1;->this$0:Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 77
    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder$1;->this$0:Laurabuyfix/HomeRefresh$Holder;

    invoke-static {p0}, Laurabuyfix/HomeRefresh;->access$000(Laurabuyfix/HomeRefresh$Holder;)V

    .line 78
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
