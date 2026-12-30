.class Laurabuyfix/MemGuard$2;
.super Ljava/lang/Object;
.source "MemGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MemGuard;->submitTrim(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$divisor:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 59
    iput p1, p0, Laurabuyfix/MemGuard$2;->val$divisor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 61
    :try_start_0
    iget v0, p0, Laurabuyfix/MemGuard$2;->val$divisor:I

    # invokes: Laurabuyfix/MemGuard;->trimCaches(I)V
    invoke-static {v0}, Laurabuyfix/MemGuard;->access$100(I)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    :catchall_5
    return-void
.end method
