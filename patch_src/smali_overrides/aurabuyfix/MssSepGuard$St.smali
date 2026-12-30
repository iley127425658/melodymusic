.class final Laurabuyfix/MssSepGuard$St;
.super Ljava/lang/Object;
.source "MssSepGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MssSepGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "St"
.end annotation


# instance fields
.field carryLen:I

.field crossDone:I

.field crossTotal:I

.field dryRing:[F

.field headPos44:J

.field holdCount:I

.field lastGood:Z

.field loggedActive:Z

.field outCarry:[F

.field outSlotSr:J

.field primed:Z

.field sr:I

.field underrunCount:J


# direct methods
.method constructor <init>()V
    .locals 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Laurabuyfix/MssSepGuard$St;->primed:Z

    .line 74
    iput-boolean v0, p0, Laurabuyfix/MssSepGuard$St;->lastGood:Z

    .line 75
    iput v0, p0, Laurabuyfix/MssSepGuard$St;->crossDone:I

    .line 76
    const/16 v1, 0x800

    iput v1, p0, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    .line 77
    iput v0, p0, Laurabuyfix/MssSepGuard$St;->holdCount:I

    .line 78
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Laurabuyfix/MssSepGuard$St;->headPos44:J

    .line 79
    iput-wide v1, p0, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 80
    iput v0, p0, Laurabuyfix/MssSepGuard$St;->sr:I

    .line 81
    const/4 v1, 0x0

    iput-object v1, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    .line 82
    iput-object v1, p0, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    .line 83
    iput v0, p0, Laurabuyfix/MssSepGuard$St;->carryLen:I

    .line 84
    return-void
.end method
