.class final Laurabuyfix/ReportData$1;
.super Ljava/lang/Object;
.source "ReportData.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportData;->loadRecords(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/ReportData$Rec;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/ReportData$Rec;Laurabuyfix/ReportData$Rec;)I
    .locals 2

    .line 135
    iget-wide p0, p1, Laurabuyfix/ReportData$Rec;->ts:J

    iget-wide v0, p2, Laurabuyfix/ReportData$Rec;->ts:J

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 134
    check-cast p1, Laurabuyfix/ReportData$Rec;

    check-cast p2, Laurabuyfix/ReportData$Rec;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ReportData$1;->compare(Laurabuyfix/ReportData$Rec;Laurabuyfix/ReportData$Rec;)I

    move-result p0

    return p0
.end method
