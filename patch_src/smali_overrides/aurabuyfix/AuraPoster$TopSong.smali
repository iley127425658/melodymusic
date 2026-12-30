.class final Laurabuyfix/AuraPoster$TopSong;
.super Ljava/lang/Object;
.source "AuraPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraPoster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TopSong"
.end annotation


# instance fields
.field artist:Ljava/lang/String;

.field artwork:Ljava/lang/String;

.field plays:I

.field seconds:I

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/AuraPoster$TopSong;->title:Ljava/lang/String;

    .line 295
    iput-object v0, p0, Laurabuyfix/AuraPoster$TopSong;->artist:Ljava/lang/String;

    .line 296
    iput-object v0, p0, Laurabuyfix/AuraPoster$TopSong;->artwork:Ljava/lang/String;

    const/4 v0, 0x0

    .line 297
    iput v0, p0, Laurabuyfix/AuraPoster$TopSong;->plays:I

    .line 298
    iput v0, p0, Laurabuyfix/AuraPoster$TopSong;->seconds:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/AuraPoster$1;)V
    .registers 2

    .line 293
    invoke-direct {p0}, Laurabuyfix/AuraPoster$TopSong;-><init>()V

    return-void
.end method
