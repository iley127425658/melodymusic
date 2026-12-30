.class Laurabuyfix/KugouSessionKeeper$2;
.super Ljava/lang/Object;
.source "KugouSessionKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouSessionKeeper;->onAppCreate(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 152
    const-wide/16 v0, 0x898

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 153
    :goto_0
    const/4 v0, 0x1

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$000(Z)V

    .line 154
    return-void
.end method
