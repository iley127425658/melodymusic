.class public final Laurabuyfix/ListenStatEngine$StatExtra;
.super Ljava/lang/Object;
.source "ListenStatEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ListenStatEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StatExtra"
.end annotation


# instance fields
.field public activeDays:I

.field public albumCount:I

.field public artistCount:I

.field public dailyAvg:J

.field public genreDetail:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public mainTitle:Ljava/lang/String;

.field public mainValue:Ljava/lang/String;

.field public mode:I

.field public newArtists:I

.field public newSongs:I

.field public slotDetail:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[J>;"
        }
    .end annotation
.end field

.field public subText:Ljava/lang/String;

.field public totalPlays:I

.field public totalSeconds:J


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 26
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->mode:I

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->artistCount:I

    .line 28
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->albumCount:I

    .line 29
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->activeDays:I

    const-wide/16 v1, 0x0

    .line 30
    iput-wide v1, p0, Laurabuyfix/ListenStatEngine$StatExtra;->dailyAvg:J

    .line 31
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->newSongs:I

    .line 32
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->newArtists:I

    .line 33
    iput-wide v1, p0, Laurabuyfix/ListenStatEngine$StatExtra;->totalSeconds:J

    .line 34
    iput v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->totalPlays:I

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->genreDetail:Ljava/util/ArrayList;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->slotDetail:Ljava/util/ArrayList;

    .line 37
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->mainTitle:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->mainValue:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Laurabuyfix/ListenStatEngine$StatExtra;->subText:Ljava/lang/String;

    return-void
.end method
