.class final Laurabuyfix/MssSingBridge$StreamState;
.super Ljava/lang/Object;
.source "MssSingBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MssSingBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StreamState"
.end annotation


# instance fields
.field aiMix:F

.field blockCount:J

.field dryPrev:[F

.field fifo:[F

.field fifoFrames:I

.field fifoHead:I

.field fromEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

.field inferErrors:I

.field lastFrames:I

.field lastLogMs:J

.field lastPosUs:J

.field pending:[F

.field pendingFrames:I

.field procCalls:I

.field rampedMix:F

.field rampedRatio:F

.field rampedVocalWeight:F

.field sr:I

.field toEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

.field zeroBlocks:I


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 79
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 80
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 81
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    .line 82
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->aiMix:F

    const/16 v0, 0x2000

    new-array v1, v0, [F

    .line 83
    iput-object v1, p0, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    const/4 v1, 0x0

    .line 84
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    new-array v0, v0, [F

    .line 85
    iput-object v0, p0, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F

    const/high16 v0, 0x10000

    new-array v0, v0, [F

    .line 86
    iput-object v0, p0, Laurabuyfix/MssSingBridge$StreamState;->fifo:[F

    .line 87
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    .line 89
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->sr:I

    const-wide/high16 v2, -0x8000000000000000L

    .line 90
    iput-wide v2, p0, Laurabuyfix/MssSingBridge$StreamState;->lastPosUs:J

    .line 91
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->lastFrames:I

    const-wide/16 v2, 0x0

    .line 92
    iput-wide v2, p0, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    .line 93
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    .line 94
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    .line 95
    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->procCalls:I

    .line 96
    iput-wide v2, p0, Laurabuyfix/MssSingBridge$StreamState;->lastLogMs:J

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/MssSingBridge$1;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Laurabuyfix/MssSingBridge$StreamState;-><init>()V

    return-void
.end method


# virtual methods
.method clearBuffers()V
    .locals 3

    invoke-static {p0}, Laurabuyfix/MssSepGuard;->markUnprimed(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 99
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    .line 100
    iget-object v1, p0, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 101
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    .line 102
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    .line 103
    iget-object v0, p0, Laurabuyfix/MssSingBridge$StreamState;->toEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Laurabuyfix/MssSingBridge$HermiteResampler;->reset()V

    .line 104
    :cond_0
    iget-object p0, p0, Laurabuyfix/MssSingBridge$StreamState;->fromEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Laurabuyfix/MssSingBridge$HermiteResampler;->reset()V

    :cond_1
    return-void
.end method
