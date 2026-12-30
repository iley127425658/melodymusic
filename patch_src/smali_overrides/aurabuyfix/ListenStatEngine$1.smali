.class Laurabuyfix/ListenStatEngine$1;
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

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Laurabuyfix/ListenStatEngine$Acc;Laurabuyfix/ListenStatEngine$Acc;)I
    .registers 5

    .line 286
    iget v0, p2, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    iget v1, p1, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    if-eq v0, v1, :cond_10

    iget p2, p2, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    iget p1, p1, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    if-ge p2, p1, :cond_e

    const/4 p1, -0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x1

    :goto_f
    return p1

    .line 287
    :cond_10
    iget-wide v0, p2, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    iget-wide p1, p1, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 284
    check-cast p1, Laurabuyfix/ListenStatEngine$Acc;

    check-cast p2, Laurabuyfix/ListenStatEngine$Acc;

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ListenStatEngine$1;->compare(Laurabuyfix/ListenStatEngine$Acc;Laurabuyfix/ListenStatEngine$Acc;)I

    move-result p1

    return p1
.end method
