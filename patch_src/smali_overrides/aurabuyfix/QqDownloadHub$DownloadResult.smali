.class public final Laurabuyfix/QqDownloadHub$DownloadResult;
.super Ljava/lang/Object;
.source "QqDownloadHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/QqDownloadHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DownloadResult"
.end annotation


# instance fields
.field public final fileName:Ljava/lang/String;

.field public final message:Ljava/lang/String;

.field public final ok:Z


# direct methods
.method public constructor <init>(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-boolean p1, p0, Laurabuyfix/QqDownloadHub$DownloadResult;->ok:Z

    iput-object p2, p0, Laurabuyfix/QqDownloadHub$DownloadResult;->fileName:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/QqDownloadHub$DownloadResult;->message:Ljava/lang/String;

    return-void
.end method
