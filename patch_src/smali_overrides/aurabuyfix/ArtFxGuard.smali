.class public final Laurabuyfix/ArtFxGuard;
.super Ljava/lang/Object;
.source "ArtFxGuard.java"


# static fields
.field private static sLastRoute:Ljava/lang/Object;

.field private static sLastSession:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method public static onPlaylistEntry(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2

    .line 19
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    sget-object v1, Laurabuyfix/ArtFxGuard;->sLastRoute:Ljava/lang/Object;

    if-ne p0, v1, :cond_0

    sget-object v1, Laurabuyfix/ArtFxGuard;->sLastSession:Ljava/lang/Object;

    if-ne p1, v1, :cond_0

    .line 20
    return v0

    .line 22
    :cond_0
    sput-object p0, Laurabuyfix/ArtFxGuard;->sLastRoute:Ljava/lang/Object;

    .line 23
    sput-object p1, Laurabuyfix/ArtFxGuard;->sLastSession:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    const/4 p0, 0x1

    return p0

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    return v0
.end method
