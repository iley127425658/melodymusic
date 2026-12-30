.class public final Laurabuyfix/ReportData$ArtistAgg;
.super Ljava/lang/Object;
.source "ReportData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ArtistAgg"
.end annotation


# instance fields
.field public avatarUrl:Ljava/lang/String;

.field public mid:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public plays:I

.field public seconds:I

.field public share:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 57
    iput-object v0, p0, Laurabuyfix/ReportData$ArtistAgg;->mid:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/ReportData$ArtistAgg;->avatarUrl:Ljava/lang/String;

    return-void
.end method
