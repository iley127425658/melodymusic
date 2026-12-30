.class public final Laurabuyfix/PlaybackProbe$Track;
.super Ljava/lang/Object;
.source "PlaybackProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PlaybackProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Track"
.end annotation


# instance fields
.field public album:Ljava/lang/String;

.field public albumMid:Ljava/lang/String;

.field public artist:Ljava/lang/String;

.field public artwork:Ljava/lang/String;

.field public count:I

.field public durationMs:J

.field public id:Ljava/lang/String;

.field public index:I

.field public key:Ljava/lang/String;

.field public mid:Ljava/lang/String;

.field public playing:Z

.field public positionMs:J

.field public sourceId:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    .line 33
    iput-wide v0, p0, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    .line 35
    iput v0, p0, Laurabuyfix/PlaybackProbe$Track;->index:I

    .line 36
    iput v0, p0, Laurabuyfix/PlaybackProbe$Track;->count:I

    return-void
.end method


# virtual methods
.method public isQq()Z
    .locals 3

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 40
    const-string v1, "qq"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method
