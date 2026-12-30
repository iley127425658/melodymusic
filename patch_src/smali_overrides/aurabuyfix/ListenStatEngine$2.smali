.class Laurabuyfix/ListenStatEngine$2;
.super Ljava/lang/Object;
.source "ListenStatEngine.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ListenStatEngine;->compute(Landroid/content/Context;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Laurabuyfix/ListenStatEngine$Acc;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/ListenStatEngine$Acc;Laurabuyfix/ListenStatEngine$Acc;)I
    .registers 8

    .line 293
    iget-wide v0, p2, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    iget-wide v2, p1, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    iget-wide v3, p2, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    iget-wide p1, p1, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    cmp-long p1, v3, p1

    if-gez p1, :cond_13

    goto :goto_14

    :cond_13
    move v1, v2

    :goto_14
    return v1

    .line 294
    :cond_15
    iget p2, p2, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    iget p1, p1, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    if-ge p2, p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v2

    :goto_1d
    return v1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 291
    check-cast p1, Laurabuyfix/ListenStatEngine$Acc;

    check-cast p2, Laurabuyfix/ListenStatEngine$Acc;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ListenStatEngine$2;->compare(Laurabuyfix/ListenStatEngine$Acc;Laurabuyfix/ListenStatEngine$Acc;)I

    move-result p1

    return p1
.end method
