.class Laurabuyfix/StreamTrialOpt$Verdict;
.super Ljava/lang/Object;
.source "StreamTrialOpt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/StreamTrialOpt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Verdict"
.end annotation


# instance fields
.field final code:I

.field final ts:J


# direct methods
.method constructor <init>(IJ)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Laurabuyfix/StreamTrialOpt$Verdict;->code:I

    iput-wide p2, p0, Laurabuyfix/StreamTrialOpt$Verdict;->ts:J

    return-void
.end method
