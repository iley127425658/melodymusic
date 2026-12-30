.class Laurabuyfix/LyricCacheRow$2;
.super Ljava/lang/Object;
.source "LyricCacheRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricCacheRow;->confirmClear()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$holder:[Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/content/Context;[Landroid/app/Dialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Laurabuyfix/LyricCacheRow$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/LyricCacheRow$2;->val$holder:[Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x1

    .line 56
    :try_start_1
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 57
    invoke-static {}, Laurabuyfix/LyricHttpCache;->clearAll()V

    .line 58
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Laurabuyfix/LyricCacheRow$2$1;

    invoke-direct {v0, p0}, Laurabuyfix/LyricCacheRow$2$1;-><init>(Laurabuyfix/LyricCacheRow$2;)V

    const-wide/16 v1, 0x50

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1a

    :catchall_1a
    return-void
.end method
