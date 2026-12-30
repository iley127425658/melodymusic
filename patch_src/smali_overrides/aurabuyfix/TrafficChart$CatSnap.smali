.class final Laurabuyfix/TrafficChart$CatSnap;
.super Ljava/lang/Object;
.source "TrafficChart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/TrafficChart;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CatSnap"
.end annotation


# instance fields
.field cats:[J

.field fromSystem:Z

.field mobile:J

.field perm:Z

.field range:I

.field sumCat:J

.field totalRx:J

.field totalTx:J

.field wifi:J


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    new-array v0, v0, [J

    .line 564
    iput-object v0, p0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/TrafficChart$1;)V
    .locals 0

    .line 563
    invoke-direct {p0}, Laurabuyfix/TrafficChart$CatSnap;-><init>()V

    return-void
.end method
