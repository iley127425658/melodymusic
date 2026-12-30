.class public final Laurabuyfix/ReportData$WordItem;
.super Ljava/lang/Object;
.source "ReportData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WordItem"
.end annotation


# instance fields
.field public final text:Ljava/lang/String;

.field public final weight:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/ReportData$WordItem;->text:Ljava/lang/String;

    iput p2, p0, Laurabuyfix/ReportData$WordItem;->weight:I

    return-void
.end method
