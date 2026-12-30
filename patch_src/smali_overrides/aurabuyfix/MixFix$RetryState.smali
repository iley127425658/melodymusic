.class Laurabuyfix/MixFix$RetryState;
.super Ljava/lang/Object;
.source "MixFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MixFix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RetryState"
.end annotation


# instance fields
.field attempts:I

.field lastPos:J

.field lastTime:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 26
    iput-wide v0, p0, Laurabuyfix/MixFix$RetryState;->lastPos:J

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/MixFix$1;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Laurabuyfix/MixFix$RetryState;-><init>()V

    return-void
.end method
