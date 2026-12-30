.class Laurabuyfix/TagHub$1;
.super Ljava/lang/Object;
.source "TagHub.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/TagHub;->searchCandidates(Laurabuyfix/TagHub$LocalSong;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/TagHub$MatchInfo;",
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
.method public compare(Laurabuyfix/TagHub$MatchInfo;Laurabuyfix/TagHub$MatchInfo;)I
    .locals 0

    .line 239
    iget p2, p2, Laurabuyfix/TagHub$MatchInfo;->score:I

    iget p1, p1, Laurabuyfix/TagHub$MatchInfo;->score:I

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 238
    check-cast p1, Laurabuyfix/TagHub$MatchInfo;

    check-cast p2, Laurabuyfix/TagHub$MatchInfo;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/TagHub$1;->compare(Laurabuyfix/TagHub$MatchInfo;Laurabuyfix/TagHub$MatchInfo;)I

    move-result p1

    return p1
.end method
