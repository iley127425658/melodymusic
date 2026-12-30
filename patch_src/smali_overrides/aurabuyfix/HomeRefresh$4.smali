.class final Laurabuyfix/HomeRefresh$4;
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

    .line 187
    iput-object p1, p0, Laurabuyfix/HomeRefresh$4;->val$h:Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 189
    iget-object p0, p0, Laurabuyfix/HomeRefresh$4;->val$h:Laurabuyfix/HomeRefresh$Holder;

    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder;->app:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/HomeRefresh;->access$300(Ljava/lang/Object;)V

    .line 190
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtFx;->noteForceRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
