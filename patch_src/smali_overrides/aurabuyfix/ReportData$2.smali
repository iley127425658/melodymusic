.class final Laurabuyfix/ReportData$2;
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
        "Laurabuyfix/ReportData$SongAgg;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/ReportData$SongAgg;Laurabuyfix/ReportData$SongAgg;)I
    .locals 2

    .line 240
    iget p0, p1, Laurabuyfix/ReportData$SongAgg;->plays:I

    iget v0, p2, Laurabuyfix/ReportData$SongAgg;->plays:I

    if-eq p0, v0, :cond_0

    iget p0, p2, Laurabuyfix/ReportData$SongAgg;->plays:I

    iget p1, p1, Laurabuyfix/ReportData$SongAgg;->plays:I

    sub-int/2addr p0, p1

    return p0

    .line 241
    :cond_0
    iget p0, p2, Laurabuyfix/ReportData$SongAgg;->seconds:I

    int-to-long v0, p0

    iget p0, p1, Laurabuyfix/ReportData$SongAgg;->seconds:I

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 238
    check-cast p1, Laurabuyfix/ReportData$SongAgg;

    check-cast p2, Laurabuyfix/ReportData$SongAgg;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ReportData$2;->compare(Laurabuyfix/ReportData$SongAgg;Laurabuyfix/ReportData$SongAgg;)I

    move-result p0

    return p0
.end method
