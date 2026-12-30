.class final Laurabuyfix/AuraPoster$TopArtist;
.super Ljava/lang/Object;
.source "AuraPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraPoster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TopArtist"
.end annotation


# instance fields
.field avatarUrl:Ljava/lang/String;

.field mid:Ljava/lang/String;

.field name:Ljava/lang/String;

.field plays:I

.field seconds:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/AuraPoster$TopArtist;->name:Ljava/lang/String;

    .line 303
    iput-object v0, p0, Laurabuyfix/AuraPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    .line 304
    iput-object v0, p0, Laurabuyfix/AuraPoster$TopArtist;->mid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 305
    iput v0, p0, Laurabuyfix/AuraPoster$TopArtist;->plays:I

    .line 306
    iput v0, p0, Laurabuyfix/AuraPoster$TopArtist;->seconds:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/AuraPoster$1;)V
    .registers 2

    .line 301
    invoke-direct {p0}, Laurabuyfix/AuraPoster$TopArtist;-><init>()V

    return-void
.end method
