.class final Laurabuyfix/PrivateRadio$TrackInfo;
.super Ljava/lang/Object;
.source "PrivateRadio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PrivateRadio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackInfo"
.end annotation


# instance fields
.field artist:Ljava/lang/String;

.field count:I

.field dur:J

.field id:Ljava/lang/String;

.field index:I

.field key:Ljava/lang/String;

.field mid:Ljava/lang/String;

.field playing:Z

.field pos:J

.field sourceId:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->title:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->artist:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->key:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->sourceId:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->id:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->mid:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 131
    iput-wide v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->pos:J

    iput-wide v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->dur:J

    const/4 v0, 0x0

    .line 132
    iput-boolean v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->playing:Z

    const/4 v1, -0x1

    .line 133
    iput v1, p0, Laurabuyfix/PrivateRadio$TrackInfo;->index:I

    iput v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->count:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/PrivateRadio$1;)V
    .registers 2

    .line 129
    invoke-direct {p0}, Laurabuyfix/PrivateRadio$TrackInfo;-><init>()V

    return-void
.end method


# virtual methods
.method normKey()Ljava/lang/String;
    .registers 3

    .line 134
    iget-object v0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->title:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$TrackInfo;->artist:Ljava/lang/String;

    # invokes: Laurabuyfix/PrivateRadio;->normKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
