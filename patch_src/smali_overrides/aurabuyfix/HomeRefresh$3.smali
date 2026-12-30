.class final Laurabuyfix/HomeRefresh$3;
.super Ljava/lang/Object;
.source "HomeRefresh.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRefresh;->startRefresh(Laurabuyfix/HomeRefresh$Holder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/HomeRefresh$Holder;


# direct methods
.method constructor <init>(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0

    .line 176
    iput-object p1, p0, Laurabuyfix/HomeRefresh$3;->val$h:Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 178
    :try_start_0
    iget-object p0, p0, Laurabuyfix/HomeRefresh$3;->val$h:Laurabuyfix/HomeRefresh$Holder;

    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
