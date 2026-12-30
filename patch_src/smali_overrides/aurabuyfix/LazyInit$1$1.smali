.class Laurabuyfix/LazyInit$1$1;
.super Ljava/lang/Object;
.source "LazyInit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LazyInit$1;->doFrame(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LazyInit$1;


# direct methods
.method constructor <init>(Laurabuyfix/LazyInit$1;)V
    .registers 2

    .line 18
    iput-object p1, p0, Laurabuyfix/LazyInit$1$1;->this$0:Laurabuyfix/LazyInit$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 20
    :try_start_0
    invoke-static {}, Laurabuyfix/MemGuard;->ensureInit()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    .line 21
    :catchall_3
    :try_start_3
    invoke-static {}, Laurabuyfix/LyricDiskCache;->enforceLimitsAsync()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_6

    :catchall_6
    return-void
.end method
