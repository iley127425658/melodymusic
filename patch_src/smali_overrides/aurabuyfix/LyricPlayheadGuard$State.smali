.class final Laurabuyfix/LyricPlayheadGuard$State;
.super Ljava/lang/Object;
.source "LyricPlayheadGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/LyricPlayheadGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field floorMs:J

.field hasPlayhead:Z

.field lastSpeed:F


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 19
    iput v0, p0, Laurabuyfix/LyricPlayheadGuard$State;->lastSpeed:F

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/LyricPlayheadGuard$1;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Laurabuyfix/LyricPlayheadGuard$State;-><init>()V

    return-void
.end method
