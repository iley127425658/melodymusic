.class public final Laurabuyfix/MixPreload;
.super Ljava/lang/Object;
.source "MixPreload.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extraFrames(II)I
    .locals 3

    .line 23
    nop

    .line 24
    const/16 v0, 0x1f40

    if-lt p0, v0, :cond_0

    const v0, 0x2ee00

    if-le p0, v0, :cond_1

    :cond_0
    const p0, 0xbb80

    .line 25
    :cond_1
    nop

    .line 26
    if-gez p1, :cond_2

    const/4 p1, 0x0

    .line 27
    :cond_2
    const/16 v0, 0xa

    if-le p1, v0, :cond_3

    move p1, v0

    .line 28
    :cond_3
    mul-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, 0x8

    .line 29
    const/16 v0, 0x1e

    if-le p1, v0, :cond_4

    move p1, v0

    .line 30
    :cond_4
    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    .line 31
    const-wide/32 p0, 0x7fefffff

    cmp-long v2, v0, p0

    if-lez v2, :cond_5

    move-wide v0, p0

    .line 32
    :cond_5
    long-to-int p0, v0

    return p0
.end method
