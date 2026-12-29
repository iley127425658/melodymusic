.class public final Laurabuyfix/GhUpdater$Info;
.super Ljava/lang/Object;
.source "GhUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/GhUpdater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Info"
.end annotation


# instance fields
.field public apkSize:J

.field public apkUrl:Ljava/lang/String;

.field public assetName:Ljava/lang/String;

.field public currentCode:J

.field public currentVersion:Ljava/lang/String;

.field public errorHint:Ljava/lang/String;

.field public htmlUrl:Ljava/lang/String;

.field public newer:Z

.field public notes:Ljava/lang/String;

.field public remoteRawTag:Ljava/lang/String;

.field public repoFullName:Ljava/lang/String;

.field public sha256:Ljava/lang/String;

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->currentVersion:Ljava/lang/String;

    const-wide/32 v1, 0x2dc78e

    .line 47
    iput-wide v1, p0, Laurabuyfix/GhUpdater$Info;->currentCode:J

    .line 48
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->remoteRawTag:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 52
    iput-wide v1, p0, Laurabuyfix/GhUpdater$Info;->apkSize:J

    .line 53
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->sha256:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    .line 55
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->htmlUrl:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 57
    iput-boolean v1, p0, Laurabuyfix/GhUpdater$Info;->newer:Z

    .line 58
    iput-object v0, p0, Laurabuyfix/GhUpdater$Info;->errorHint:Ljava/lang/String;

    return-void
.end method
