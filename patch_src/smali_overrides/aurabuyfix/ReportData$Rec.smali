.class public final Laurabuyfix/ReportData$Rec;
.super Ljava/lang/Object;
.source "ReportData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rec"
.end annotation


# instance fields
.field public artist:Ljava/lang/String;

.field public artwork:Ljava/lang/String;

.field public durationSec:I

.field public playedSec:I

.field public songKey:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public ts:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
