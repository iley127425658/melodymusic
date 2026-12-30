.class final Laurabuyfix/AiWordLyrics$BorrowResult;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AiWordLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BorrowResult"
.end annotation


# instance fields
.field final exact:I

.field final matched:I

.field final medianErr:I

.field final timings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;III)V"
        }
    .end annotation

    .line 617
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/AiWordLyrics$BorrowResult;->timings:Ljava/util/List;

    iput p2, p0, Laurabuyfix/AiWordLyrics$BorrowResult;->matched:I

    iput p3, p0, Laurabuyfix/AiWordLyrics$BorrowResult;->exact:I

    iput p4, p0, Laurabuyfix/AiWordLyrics$BorrowResult;->medianErr:I

    return-void
.end method
