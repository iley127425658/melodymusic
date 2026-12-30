.class Laurabuyfix/LyricCacheRow$1;
.super Ljava/lang/Object;
.source "LyricCacheRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricCacheRow;->render(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 29
    :try_start_0
    # invokes: Laurabuyfix/LyricCacheRow;->confirmClear()V
    invoke-static {}, Laurabuyfix/LyricCacheRow;->access$000()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method
