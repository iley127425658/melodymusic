.class final Laurabuyfix/HomeRefresh$2;
.super Ljava/lang/Object;
.source "HomeRefresh.java"

# interfaces
.implements Laurabuyfix/CRef$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRefresh;->renderInner(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$box:[Laurabuyfix/HomeRefresh$Holder;


# direct methods
.method constructor <init>([Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0

    .line 123
    iput-object p1, p0, Laurabuyfix/HomeRefresh$2;->val$box:[Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 125
    new-instance v0, Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {v0}, Laurabuyfix/HomeRefresh$Holder;-><init>()V

    .line 126
    iget-object p0, p0, Laurabuyfix/HomeRefresh$2;->val$box:[Laurabuyfix/HomeRefresh$Holder;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    return-object v0
.end method
