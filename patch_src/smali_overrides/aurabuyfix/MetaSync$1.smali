.class Laurabuyfix/MetaSync$1;
.super Ljava/lang/Object;
.source "MetaSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MetaSync;->onSessionMeta(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$meta:Landroid/media/MediaMetadata;

.field final synthetic val$session:Landroid/media/session/MediaSession;


# direct methods
.method constructor <init>(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Laurabuyfix/MetaSync$1;->val$session:Landroid/media/session/MediaSession;

    iput-object p2, p0, Laurabuyfix/MetaSync$1;->val$meta:Landroid/media/MediaMetadata;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 64
    :try_start_0
    iget-object v0, p0, Laurabuyfix/MetaSync$1;->val$session:Landroid/media/session/MediaSession;

    iget-object v1, p0, Laurabuyfix/MetaSync$1;->val$meta:Landroid/media/MediaMetadata;

    invoke-static {v0, v1}, Laurabuyfix/MetaSync;->access$000(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
