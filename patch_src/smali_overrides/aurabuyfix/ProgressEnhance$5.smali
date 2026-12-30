.class Laurabuyfix/ProgressEnhance$5;
.super Ljava/lang/Object;
.source "ProgressEnhance.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ProgressEnhance;->analyzeClimax(J)[F
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[F>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 688
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 688
    check-cast p1, [F

    check-cast p2, [F

    invoke-virtual {p0, p1, p2}, Laurabuyfix/ProgressEnhance$5;->compare([F[F)I

    move-result p1

    return p1
.end method

.method public compare([F[F)I
    .registers 4

    const/4 v0, 0x1

    .line 691
    aget p2, p2, v0

    aget p1, p1, v0

    invoke-static {p2, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method
