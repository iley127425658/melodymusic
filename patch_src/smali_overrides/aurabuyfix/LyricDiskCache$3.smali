.class Laurabuyfix/LyricDiskCache$3;
.super Ljava/lang/Object;
.source "LyricDiskCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricDiskCache;->enforceLimitsAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 195
    :try_start_0
    # invokes: Laurabuyfix/LyricDiskCache;->enforceLimitsNow()V
    invoke-static {}, Laurabuyfix/LyricDiskCache;->access$300()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method
