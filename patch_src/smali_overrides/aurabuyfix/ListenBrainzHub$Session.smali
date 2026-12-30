.class final Laurabuyfix/ListenBrainzHub$Session;
.super Ljava/lang/Object;
.source "ListenBrainzHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ListenBrainzHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field accumMs:J

.field album:Ljava/lang/String;

.field announced:Z

.field artist:Ljava/lang/String;

.field durationMs:J

.field playingSinceElapsed:J

.field reported:Z

.field songKey:Ljava/lang/String;

.field startedAtWall:J

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ListenBrainzHub$Session;->songKey:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Laurabuyfix/ListenBrainzHub$Session;->title:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/ListenBrainzHub$Session;->artist:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/ListenBrainzHub$Session;->album:Ljava/lang/String;

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Laurabuyfix/ListenBrainzHub$Session;->startedAtWall:J

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ListenBrainzHub$1;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Laurabuyfix/ListenBrainzHub$Session;-><init>()V

    return-void
.end method
