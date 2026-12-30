.class final Laurabuyfix/ReportPatch$SkinState;
.super Ljava/lang/Object;
.source "ReportPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SkinState"
.end annotation


# instance fields
.field gen:I

.field lastSig:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ReportPatch$SkinState;->lastSig:Ljava/lang/String;

    const/4 v0, 0x0

    .line 208
    iput v0, p0, Laurabuyfix/ReportPatch$SkinState;->gen:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ReportPatch$1;)V
    .registers 2

    .line 206
    invoke-direct {p0}, Laurabuyfix/ReportPatch$SkinState;-><init>()V

    return-void
.end method
