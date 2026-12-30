.class public final Laurabuyfix/ListenStatStore$Ev;
.super Ljava/lang/Object;
.source "ListenStatStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ListenStatStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Ev"
.end annotation


# instance fields
.field public album:Ljava/lang/String;

.field public artist:Ljava/lang/String;

.field public artistsJson:Ljava/lang/String;

.field public artwork:Ljava/lang/String;

.field public dateKey:Ljava/lang/String;

.field public durMs:J

.field public id:J

.field public listenedMs:J

.field public mid:Ljava/lang/String;

.field public songKey:Ljava/lang/String;

.field public source:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public ts:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->dateKey:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->title:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->artist:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->artistsJson:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->album:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->source:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Laurabuyfix/ListenStatStore$Ev;->artwork:Ljava/lang/String;

    return-void
.end method
