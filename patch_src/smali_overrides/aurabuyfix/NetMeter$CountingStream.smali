.class final Laurabuyfix/NetMeter$CountingStream;
.super Ljava/io/FilterInputStream;
.source "NetMeter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/NetMeter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CountingStream"
.end annotation


# instance fields
.field private final mCat:I


# direct methods
.method constructor <init>(Ljava/io/InputStream;I)V
    .locals 0

    .line 124
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    iput p2, p0, Laurabuyfix/NetMeter$CountingStream;->mCat:I

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    if-ltz v0, :cond_0

    .line 127
    iget p0, p0, Laurabuyfix/NetMeter$CountingStream;->mCat:I

    const-wide/16 v1, 0x1

    invoke-static {p0, v1, v2}, Laurabuyfix/NetMeter;->access$000(IJ)V

    :cond_0
    return v0
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Laurabuyfix/NetMeter$CountingStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_0

    .line 132
    iget p0, p0, Laurabuyfix/NetMeter$CountingStream;->mCat:I

    int-to-long p2, p1

    invoke-static {p0, p2, p3}, Laurabuyfix/NetMeter;->access$000(IJ)V

    :cond_0
    return p1
.end method
