.class public final Laurabuyfix/GhUpdater$Progress;
.super Ljava/lang/Object;
.source "GhUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/GhUpdater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Progress"
.end annotation


# instance fields
.field public downloaded:J

.field public found:Z

.field public id:J

.field public percent:I

.field public status:I

.field public total:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 577
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 578
    iput-wide v0, p0, Laurabuyfix/GhUpdater$Progress;->id:J

    const/4 v0, -0x1

    .line 579
    iput v0, p0, Laurabuyfix/GhUpdater$Progress;->status:I

    const-wide/16 v0, 0x0

    .line 580
    iput-wide v0, p0, Laurabuyfix/GhUpdater$Progress;->downloaded:J

    .line 581
    iput-wide v0, p0, Laurabuyfix/GhUpdater$Progress;->total:J

    const/4 v0, 0x0

    .line 582
    iput v0, p0, Laurabuyfix/GhUpdater$Progress;->percent:I

    .line 583
    iput-boolean v0, p0, Laurabuyfix/GhUpdater$Progress;->found:Z

    return-void
.end method
