.class final Laurabuyfix/ReportData$3;
.super Ljava/lang/Object;
.source "ReportData.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportData;->compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/ReportData$ArtistAgg;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/ReportData$ArtistAgg;Laurabuyfix/ReportData$ArtistAgg;)I
    .locals 2

    .line 249
    iget p0, p1, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    iget v0, p2, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    if-eq p0, v0, :cond_0

    iget p0, p2, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    iget p1, p1, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    sub-int/2addr p0, p1

    return p0

    .line 250
    :cond_0
    iget p0, p2, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    int-to-long v0, p0

    iget p0, p1, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 247
    check-cast p1, Laurabuyfix/ReportData$ArtistAgg;

    check-cast p2, Laurabuyfix/ReportData$ArtistAgg;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ReportData$3;->compare(Laurabuyfix/ReportData$ArtistAgg;Laurabuyfix/ReportData$ArtistAgg;)I

    move-result p0

    return p0
.end method
