.class Laurabuyfix/VariantHub$11;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->rankAndFilter(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/VariantHub$VerCand;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/VariantHub$VerCand;Laurabuyfix/VariantHub$VerCand;)I
    .registers 7

    .line 846
    iget v0, p1, Laurabuyfix/VariantHub$VerCand;->kind:I

    iget v1, p2, Laurabuyfix/VariantHub$VerCand;->kind:I

    if-eq v0, v1, :cond_c

    iget p1, p1, Laurabuyfix/VariantHub$VerCand;->kind:I

    iget p2, p2, Laurabuyfix/VariantHub$VerCand;->kind:I

    sub-int/2addr p1, p2

    return p1

    .line 847
    :cond_c
    iget-wide v0, p2, Laurabuyfix/VariantHub$VerCand;->score:D

    iget-wide v2, p1, Laurabuyfix/VariantHub$VerCand;->score:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    if-eqz v0, :cond_17

    return v0

    .line 849
    :cond_17
    iget-object v0, p1, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    iget-object v1, p2, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    iget-object p1, p1, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    const-string v0, "qqmusic"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    const/4 p1, -0x1

    goto :goto_38

    :cond_2d
    iget-object p1, p2, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_37

    const/4 p1, 0x1

    goto :goto_38

    :cond_37
    const/4 p1, 0x0

    :goto_38
    return p1

    .line 850
    :cond_39
    iget-object p1, p1, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    iget-object p2, p2, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 844
    check-cast p1, Laurabuyfix/VariantHub$VerCand;

    check-cast p2, Laurabuyfix/VariantHub$VerCand;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/VariantHub$11;->compare(Laurabuyfix/VariantHub$VerCand;Laurabuyfix/VariantHub$VerCand;)I

    move-result p1

    return p1
.end method
