.class final Laurabuyfix/PrivateRadio$SongRef;
.super Ljava/lang/Object;
.source "PrivateRadio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PrivateRadio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SongRef"
.end annotation


# instance fields
.field art:Ljava/lang/String;

.field artist:Ljava/lang/String;

.field extId:Ljava/lang/String;

.field mid:Ljava/lang/String;

.field nk6:Ljava/lang/Object;

.field source:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->art:Ljava/lang/String;

    const-string v1, "netease"

    iput-object v1, p0, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->extId:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->mid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 125
    iput-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/PrivateRadio$1;)V
    .registers 2

    .line 123
    invoke-direct {p0}, Laurabuyfix/PrivateRadio$SongRef;-><init>()V

    return-void
.end method


# virtual methods
.method key()Ljava/lang/String;
    .registers 3

    .line 126
    iget-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    # invokes: Laurabuyfix/PrivateRadio;->normKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
