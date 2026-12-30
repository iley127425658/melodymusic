.class final Laurabuyfix/HomeRefresh$Holder;
.super Ljava/lang/Object;
.source "HomeRefresh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/HomeRefresh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Holder"
.end annotation


# instance fields
.field app:Ljava/lang/Object;

.field final contentProxy:Ljava/lang/Object;

.field f:F

.field gen:I

.field lastComposer:Ljava/lang/Object;

.field lc2a:Ljava/lang/Object;

.field lc2b:Ljava/lang/Object;

.field final onRefresh:Ljava/lang/Object;

.field pad:Ljava/lang/Object;

.field final refreshing:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Laurabuyfix/HomeRefresh$Holder;->gen:I

    .line 74
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    .line 75
    new-instance v0, Laurabuyfix/HomeRefresh$Holder$1;

    invoke-direct {v0, p0}, Laurabuyfix/HomeRefresh$Holder$1;-><init>(Laurabuyfix/HomeRefresh$Holder;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/HomeRefresh$Holder;->onRefresh:Ljava/lang/Object;

    .line 81
    new-instance v0, Laurabuyfix/HomeRefresh$Holder$2;

    invoke-direct {v0, p0}, Laurabuyfix/HomeRefresh$Holder$2;-><init>(Laurabuyfix/HomeRefresh$Holder;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f2(Laurabuyfix/CRef$Cb2;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/HomeRefresh$Holder;->contentProxy:Ljava/lang/Object;

    return-void
.end method
