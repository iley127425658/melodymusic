.class final Laurabuyfix/FavLib$1;
.super Ljava/lang/Object;
.source "FavLib.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLib;->sortedEntriesLocked()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/FavLib$Entry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/FavLib$Entry;Laurabuyfix/FavLib$Entry;)I
    .locals 6

    .line 291
    iget-wide v0, p1, Laurabuyfix/FavLib$Entry;->addedAt:J

    iget-wide v2, p2, Laurabuyfix/FavLib$Entry;->addedAt:J

    cmp-long p0, v0, v2

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    iget-wide p0, p1, Laurabuyfix/FavLib$Entry;->addedAt:J

    iget-wide v2, p2, Laurabuyfix/FavLib$Entry;->addedAt:J

    cmp-long p0, p0, v2

    if-gez p0, :cond_0

    move v0, v1

    :cond_0
    return v0

    .line 292
    :cond_1
    iget-wide v2, p1, Laurabuyfix/FavLib$Entry;->seq:J

    iget-wide v4, p2, Laurabuyfix/FavLib$Entry;->seq:J

    cmp-long p0, v2, v4

    if-gez p0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    iget-wide p0, p1, Laurabuyfix/FavLib$Entry;->seq:J

    iget-wide v1, p2, Laurabuyfix/FavLib$Entry;->seq:J

    cmp-long p0, p0, v1

    if-lez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 289
    check-cast p1, Laurabuyfix/FavLib$Entry;

    check-cast p2, Laurabuyfix/FavLib$Entry;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/FavLib$1;->compare(Laurabuyfix/FavLib$Entry;Laurabuyfix/FavLib$Entry;)I

    move-result p0

    return p0
.end method
