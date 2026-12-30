.class Laurabuyfix/PrivateRadio$16;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/PrivateRadio$SongRef;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 579
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)I
    .registers 6

    .line 581
    # invokes: Laurabuyfix/PrivateRadio;->scoreOf(Laurabuyfix/PrivateRadio$SongRef;)D
    invoke-static {p1}, Laurabuyfix/PrivateRadio;->access$2500(Laurabuyfix/PrivateRadio$SongRef;)D

    move-result-wide v0

    # invokes: Laurabuyfix/PrivateRadio;->scoreOf(Laurabuyfix/PrivateRadio$SongRef;)D
    invoke-static {p2}, Laurabuyfix/PrivateRadio;->access$2500(Laurabuyfix/PrivateRadio$SongRef;)D

    move-result-wide p1

    cmpg-double v2, v0, p1

    if-gez v2, :cond_e

    const/4 p1, -0x1

    goto :goto_15

    :cond_e
    cmpl-double p1, v0, p1

    if-lez p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 579
    check-cast p1, Laurabuyfix/PrivateRadio$SongRef;

    check-cast p2, Laurabuyfix/PrivateRadio$SongRef;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/PrivateRadio$16;->compare(Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)I

    move-result p1

    return p1
.end method
