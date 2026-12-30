.class Laurabuyfix/AmbientSynth$1;
.super Ljava/lang/Object;
.source "AmbientSynth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSynth;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 72
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v0

    iget-boolean v0, v0, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    invoke-static {v0}, Laurabuyfix/AmbientSynth;->onMusicPlayingChanged(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
