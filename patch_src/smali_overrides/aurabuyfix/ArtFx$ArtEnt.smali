.class final Laurabuyfix/ArtFx$ArtEnt;
.super Ljava/lang/Object;
.source "ArtFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ArtFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ArtEnt"
.end annotation


# instance fields
.field cachedInitially:Z

.field finished:Z

.field scheduled:Z

.field st:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ArtFx$1;)V
    .registers 2

    .line 72
    invoke-direct {p0}, Laurabuyfix/ArtFx$ArtEnt;-><init>()V

    return-void
.end method
