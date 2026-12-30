.class public final Laurabuyfix/HeartbeatMoreLambda;
.super Ljava/lang/Object;

# interfaces
.implements Lcd2;


# instance fields
.field public j:Lim2;


# direct methods
.method public constructor <init>(Lim2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/HeartbeatMoreLambda;->j:Lim2;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    move-object v0, p2

    check-cast v0, Lyd2;

    move-object v1, p3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-eq v2, v3, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    and-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3, v2}, Lyd2;->U(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Laurabuyfix/HeartbeatMoreLambda;->j:Lim2;

    invoke-static {v1, v0}, Laurabuyfix/HeartbeatMore;->onBottom(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lyd2;->X()V

    :goto_1
    sget-object v0, Ltb7;->a:Ltb7;

    return-object v0
.end method
