.class public final Laurabuyfix/ArtistAlbumMenu;
.super Ljava/lang/Object;
.source "ArtistAlbumMenu.java"


# static fields
.field private static final PH_OPTIONS:[Ljava/lang/String;

.field private static mRg3Item:Ljava/lang/reflect/Method;

.field private static sCardAlbum:Ljava/lang/Object;

.field private static sCardArtist:Ljava/lang/Object;

.field private static sCardPh:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    const-string v0, "\u9ed8\u8ba4\u526a\u5f71"

    const-string v1, "\u9996\u5b57\u6bcd\u5360\u4f4d"

    const-string v2, "\u6b4c\u624b\u827a\u672f\u5b57"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumMenu;->PH_OPTIONS:[Ljava/lang/String;

    .line 15
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/ArtistAlbumMenu;->sCardArtist:Ljava/lang/Object;

    .line 16
    sput-object v0, Laurabuyfix/ArtistAlbumMenu;->sCardAlbum:Ljava/lang/Object;

    .line 17
    sput-object v0, Laurabuyfix/ArtistAlbumMenu;->sCardPh:Ljava/lang/Object;

    .line 18
    sput-object v0, Laurabuyfix/ArtistAlbumMenu;->mRg3Item:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/ArtistAlbumMenu;->addPrefSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .line 12
    sget-object v0, Laurabuyfix/ArtistAlbumMenu;->PH_OPTIONS:[Ljava/lang/String;

    return-object v0
.end method

.method private static addPrefSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 80
    const/4 v0, 0x1

    invoke-static {p4, v0}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v5

    new-instance v6, Laurabuyfix/ArtistAlbumMenu$4;

    invoke-direct {v6, p4}, Laurabuyfix/ArtistAlbumMenu$4;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v1 .. v6}, Laurabuyfix/AuraPanelUi;->addSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/AuraPanelUi$SwitchCb;)V

    .line 87
    return-void
.end method

.method public static append(Ljava/lang/Object;)V
    .locals 9

    .line 25
    if-nez p0, :cond_0

    return-void

    .line 26
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumMenu;->ensureInit()V

    .line 27
    sget-object v0, Laurabuyfix/ArtistAlbumMenu;->mRg3Item:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3

    .line 28
    sget-object v1, Laurabuyfix/ArtistAlbumMenu;->sCardArtist:Ljava/lang/Object;

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x0

    if-eqz v1, :cond_1

    new-array v8, v5, [Ljava/lang/Object;

    aput-object p0, v8, v4

    aput-object v7, v8, v3

    aput-object v1, v8, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v6

    invoke-virtual {v0, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    :cond_1
    sget-object v0, Laurabuyfix/ArtistAlbumMenu;->sCardAlbum:Ljava/lang/Object;

    if-eqz v0, :cond_2

    sget-object v1, Laurabuyfix/ArtistAlbumMenu;->mRg3Item:Ljava/lang/reflect/Method;

    new-array v8, v5, [Ljava/lang/Object;

    aput-object p0, v8, v4

    aput-object v7, v8, v3

    aput-object v0, v8, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v8, v6

    invoke-virtual {v1, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    :cond_2
    sget-object v0, Laurabuyfix/ArtistAlbumMenu;->sCardPh:Ljava/lang/Object;

    if-eqz v0, :cond_3

    sget-object v1, Laurabuyfix/ArtistAlbumMenu;->mRg3Item:Ljava/lang/reflect/Method;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p0, v5, v4

    aput-object v7, v5, v3

    aput-object v0, v5, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v6

    invoke-virtual {v1, v7, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    :cond_3
    goto :goto_0

    .line 32
    :catchall_0
    move-exception p0

    .line 33
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 35
    :goto_0
    return-void
.end method

.method private static declared-synchronized ensureInit()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-class v0, Laurabuyfix/ArtistAlbumMenu;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Laurabuyfix/ArtistAlbumMenu;->sCardArtist:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 39
    :cond_0
    :try_start_1
    const-string v1, "rg3"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 40
    const-string v2, "m0"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-class v4, Ljava/lang/Object;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    const-string v6, "cd2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v3, v4

    const/4 v4, 0x3

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtistAlbumMenu;->mRg3Item:Ljava/lang/reflect/Method;

    .line 41
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 43
    const v1, 0x51a3c101

    const-string v2, "\u6b4c\u624b\u9875\u663e\u793a\u5b57\u6bb5"

    new-instance v3, Laurabuyfix/ArtistAlbumMenu$1;

    invoke-direct {v3}, Laurabuyfix/ArtistAlbumMenu$1;-><init>()V

    invoke-static {v1, v2, v3}, Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtistAlbumMenu;->sCardArtist:Ljava/lang/Object;

    .line 54
    const v1, 0x51a3c102

    const-string v2, "\u4e13\u8f91\u9875\u663e\u793a\u5b57\u6bb5"

    new-instance v3, Laurabuyfix/ArtistAlbumMenu$2;

    invoke-direct {v3}, Laurabuyfix/ArtistAlbumMenu$2;-><init>()V

    invoke-static {v1, v2, v3}, Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtistAlbumMenu;->sCardAlbum:Ljava/lang/Object;

    .line 65
    const v1, 0x51a3c103

    const-string v2, "\u65e0\u56fe\u5360\u4f4d\u6837\u5f0f"

    new-instance v3, Laurabuyfix/ArtistAlbumMenu$3;

    invoke-direct {v3}, Laurabuyfix/ArtistAlbumMenu$3;-><init>()V

    invoke-static {v1, v2, v3}, Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtistAlbumMenu;->sCardPh:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    monitor-exit v0

    return-void

    .line 37
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
