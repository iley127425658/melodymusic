.class public final Laurabuyfix/ReportData;
.super Ljava/lang/Object;
.source "ReportData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportData$DataUpdated;,
        Laurabuyfix/ReportData$Stats;,
        Laurabuyfix/ReportData$WordItem;,
        Laurabuyfix/ReportData$ArtistAgg;,
        Laurabuyfix/ReportData$SongAgg;,
        Laurabuyfix/ReportData$Rec;
    }
.end annotation


# static fields
.field private static final IO_POOL:Ljava/util/concurrent/ExecutorService;

.field public static final MODE_MONTH:I = 0x3

.field public static final MODE_TODAY:I = 0x1

.field public static final MODE_WEEK:I = 0x2

.field public static final SLOT_NAMES:[Ljava/lang/String;

.field public static final SLOT_RANGES:[Ljava/lang/String;

.field private static final STOP_WORDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static cachedRecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$Rec;",
            ">;"
        }
    .end annotation
.end field

.field private static dictSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final inflightArtist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final inflightGenre:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final inflightLyric:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile listener:Laurabuyfix/ReportData$DataUpdated;

.field private static final lock:Ljava/lang/Object;

.field private static final mainHandler:Landroid/os/Handler;

.field private static final memArtistMid:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final memGenres:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final memLyricTokens:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final memLyrics:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final memSongMid:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final notifyTask:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x4

    .line 84
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Laurabuyfix/ReportData;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    .line 85
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->inflightGenre:Ljava/util/Set;

    .line 86
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->inflightLyric:Ljava/util/Set;

    .line 87
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->inflightArtist:Ljava/util/Set;

    .line 88
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->memGenres:Ljava/util/Map;

    .line 89
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->memLyrics:Ljava/util/Map;

    .line 90
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->memSongMid:Ljava/util/Map;

    .line 91
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->memArtistMid:Ljava/util/Map;

    .line 92
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->memLyricTokens:Ljava/util/Map;

    const/4 v1, 0x0

    .line 93
    sput-object v1, Laurabuyfix/ReportData;->dictSet:Ljava/util/Set;

    .line 95
    sput-object v1, Laurabuyfix/ReportData;->cachedRecs:Ljava/util/List;

    .line 96
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->lock:Ljava/lang/Object;

    .line 345
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Laurabuyfix/ReportData;->mainHandler:Landroid/os/Handler;

    .line 346
    new-instance v1, Laurabuyfix/ReportData$5;

    invoke-direct {v1}, Laurabuyfix/ReportData$5;-><init>()V

    sput-object v1, Laurabuyfix/ReportData;->notifyTask:Ljava/lang/Runnable;

    .line 727
    new-instance v1, Ljava/util/HashSet;

    const/16 v2, 0x16c

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u6211\u4eec"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "\u4f60\u4eec"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "\u4ed6\u4eec"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "\u5979\u4eec"

    aput-object v4, v2, v3

    const-string v3, "\u5b83\u4eec"

    aput-object v3, v2, v0

    const/4 v0, 0x5

    const-string v3, "\u81ea\u5df1"

    aput-object v3, v2, v0

    const/4 v0, 0x6

    const-string v3, "\u522b\u4eba"

    aput-object v3, v2, v0

    const/4 v0, 0x7

    const-string v3, "\u4eba\u5bb6"

    aput-object v3, v2, v0

    const/16 v0, 0x8

    const-string v3, "\u4f60\u7684"

    aput-object v3, v2, v0

    const/16 v0, 0x9

    const-string v3, "\u6211\u7684"

    aput-object v3, v2, v0

    const/16 v0, 0xa

    const-string v3, "\u4ed6\u7684"

    aput-object v3, v2, v0

    const/16 v0, 0xb

    const-string v3, "\u5979\u7684"

    aput-object v3, v2, v0

    const/16 v0, 0xc

    const-string v3, "\u5927\u5bb6"

    aput-object v3, v2, v0

    const/16 v0, 0xd

    const-string v3, "\u5f7c\u6b64"

    aput-object v3, v2, v0

    const/16 v0, 0xe

    const-string v3, "\u662f\u8c01"

    aput-object v3, v2, v0

    const/16 v0, 0xf

    const-string v3, "\u54ea\u4e2a"

    aput-object v3, v2, v0

    const/16 v0, 0x10

    const-string v3, "\u54ea\u4e9b"

    aput-object v3, v2, v0

    const/16 v0, 0x11

    const-string v3, "\u54ea\u513f"

    aput-object v3, v2, v0

    const/16 v0, 0x12

    const-string v3, "\u54ea\u91cc"

    aput-object v3, v2, v0

    const/16 v0, 0x13

    const-string v3, "\u600e\u6837"

    aput-object v3, v2, v0

    const/16 v0, 0x14

    const-string v3, "\u4e3a\u4f55"

    aput-object v3, v2, v0

    const/16 v0, 0x15

    const-string v3, "\u4e0d\u5f97\u4e0d"

    aput-object v3, v2, v0

    const/16 v0, 0x16

    const-string v3, "\u4e0d\u5230"

    aput-object v3, v2, v0

    const/16 v0, 0x17

    const-string v3, "\u4e0d\u77e5"

    aput-object v3, v2, v0

    const/16 v0, 0x18

    const-string v3, "\u4e0d\u77e5\u9053"

    aput-object v3, v2, v0

    const/16 v0, 0x19

    const-string v3, "\u4e0d\u5f97"

    aput-object v3, v2, v0

    const/16 v0, 0x1a

    const-string v3, "\u4e0d\u80af"

    aput-object v3, v2, v0

    const/16 v0, 0x1b

    const-string v3, "\u4e0d\u6562"

    aput-object v3, v2, v0

    const/16 v0, 0x1c

    const-string v3, "\u4e0d\u613f"

    aput-object v3, v2, v0

    const/16 v0, 0x1d

    const-string v3, "\u4e0d\u7528"

    aput-object v3, v2, v0

    const/16 v0, 0x1e

    const-string v3, "\u4e0d\u5fc5"

    aput-object v3, v2, v0

    const/16 v0, 0x1f

    const-string v3, "\u4e0d\u5982"

    aput-object v3, v2, v0

    const/16 v0, 0x20

    const-string v3, "\u4e0d\u53ef"

    aput-object v3, v2, v0

    const/16 v0, 0x21

    const-string v3, "\u4e0d\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x22

    const-string v3, "\u4e0d\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0x23

    const-string v3, "\u4e0d\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0x24

    const-string v3, "\u4e0d\u518d"

    aput-object v3, v2, v0

    const/16 v0, 0x25

    const-string v3, "\u4e0d\u4e86"

    aput-object v3, v2, v0

    const/16 v0, 0x26

    const-string v3, "\u6ca1\u6709"

    aput-object v3, v2, v0

    const/16 v0, 0x27

    const-string v3, "\u6ca1\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x28

    const-string v3, "\u6ca1\u6cd5"

    aput-object v3, v2, v0

    const/16 v0, 0x29

    const-string v3, "\u65e0\u4eba"

    aput-object v3, v2, v0

    const/16 v0, 0x2a

    const-string v3, "\u6ca1\u4eba"

    aput-object v3, v2, v0

    const/16 v0, 0x2b

    const-string v3, "\u6709\u8c01"

    aput-object v3, v2, v0

    const/16 v0, 0x2c

    const-string v3, "\u4ec0\u4e48"

    aput-object v3, v2, v0

    const/16 v0, 0x2d

    const-string v3, "\u600e\u4e48"

    aput-object v3, v2, v0

    const/16 v0, 0x2e

    const-string v3, "\u4e3a\u4ec0\u4e48"

    aput-object v3, v2, v0

    const/16 v0, 0x2f

    const-string v3, "\u5c31\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0x30

    const-string v3, "\u8fd8\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0x31

    const-string v3, "\u53ea\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0x32

    const-string v3, "\u53ef\u4ee5"

    aput-object v3, v2, v0

    const/16 v0, 0x33

    const-string v3, "\u56e0\u4e3a"

    aput-object v3, v2, v0

    const/16 v0, 0x34

    const-string v3, "\u6240\u4ee5"

    aput-object v3, v2, v0

    const/16 v0, 0x35

    const-string v3, "\u5982\u679c"

    aput-object v3, v2, v0

    const/16 v0, 0x36

    const-string v3, "\u867d\u7136"

    aput-object v3, v2, v0

    const/16 v0, 0x37

    const-string v3, "\u5c3d\u7ba1"

    aput-object v3, v2, v0

    const/16 v0, 0x38

    const-string v3, "\u5373\u4f7f"

    aput-object v3, v2, v0

    const/16 v0, 0x39

    const-string v3, "\u53ea\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0x3a

    const-string v3, "\u53ea\u6709"

    aput-object v3, v2, v0

    const/16 v0, 0x3b

    const-string v3, "\u5df2\u7ecf"

    aput-object v3, v2, v0

    const/16 v0, 0x3c

    const-string v3, "\u66fe\u7ecf"

    aput-object v3, v2, v0

    const/16 v0, 0x3d

    const-string v3, "\u8fd9\u4e2a"

    aput-object v3, v2, v0

    const/16 v0, 0x3e

    const-string v3, "\u90a3\u4e2a"

    aput-object v3, v2, v0

    const/16 v0, 0x3f

    const-string v3, "\u8fd9\u6837"

    aput-object v3, v2, v0

    const/16 v0, 0x40

    const-string v3, "\u90a3\u6837"

    aput-object v3, v2, v0

    const/16 v0, 0x41

    const-string v3, "\u8fd9\u4e9b"

    aput-object v3, v2, v0

    const/16 v0, 0x42

    const-string v3, "\u90a3\u4e9b"

    aput-object v3, v2, v0

    const/16 v0, 0x43

    const-string v3, "\u4e00\u4e2a"

    aput-object v3, v2, v0

    const/16 v0, 0x44

    const-string v3, "\u4e00\u4e9b"

    aput-object v3, v2, v0

    const/16 v0, 0x45

    const-string v3, "\u4e00\u79cd"

    aput-object v3, v2, v0

    const/16 v0, 0x46

    const-string v3, "\u4e00\u6b21"

    aput-object v3, v2, v0

    const/16 v0, 0x47

    const-string v3, "\u4e00\u6837"

    aput-object v3, v2, v0

    const/16 v0, 0x48

    const-string v3, "\u4e00\u5207"

    aput-object v3, v2, v0

    const/16 v0, 0x49

    const-string v3, "\u6bcf\u4e2a"

    aput-object v3, v2, v0

    const/16 v0, 0x4a

    const-string v3, "\u6bcf\u6b21"

    aput-object v3, v2, v0

    const/16 v0, 0x4b

    const-string v3, "\u4e00\u70b9"

    aput-object v3, v2, v0

    const/16 v0, 0x4c

    const-string v3, "\u6709\u70b9\u513f"

    aput-object v3, v2, v0

    const/16 v0, 0x4d

    const-string v3, "\u6709\u4e9b"

    aput-object v3, v2, v0

    const/16 v0, 0x4e

    const-string v3, "\u77e5\u9053"

    aput-object v3, v2, v0

    const/16 v0, 0x4f

    const-string v3, "\u89c9\u5f97"

    aput-object v3, v2, v0

    const/16 v0, 0x50

    const-string v3, "\u4ee5\u4e3a"

    aput-object v3, v2, v0

    const/16 v0, 0x51

    const-string v3, "\u597d\u50cf"

    aput-object v3, v2, v0

    const/16 v0, 0x52

    const-string v3, "\u4eff\u4f5b"

    aput-object v3, v2, v0

    const/16 v0, 0x53

    const-string v3, "\u4f3c\u4e4e"

    aput-object v3, v2, v0

    const/16 v0, 0x54

    const-string v3, "\u4e5f\u8bb8"

    aput-object v3, v2, v0

    const/16 v0, 0x55

    const-string v3, "\u6216\u8bb8"

    aput-object v3, v2, v0

    const/16 v0, 0x56

    const-string v3, "\u53ef\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x57

    const-string v3, "\u5e94\u8be5"

    aput-object v3, v2, v0

    const/16 v0, 0x58

    const-string v3, "\u5e94\u5f53"

    aput-object v3, v2, v0

    const/16 v0, 0x59

    const-string v3, "\u5fc5\u987b"

    aput-object v3, v2, v0

    const/16 v0, 0x5a

    const-string v3, "\u4e00\u5b9a"

    aput-object v3, v2, v0

    const/16 v0, 0x5b

    const-string v3, "\u80af\u5b9a"

    aput-object v3, v2, v0

    const/16 v0, 0x5c

    const-string v3, "\u6839\u672c"

    aput-object v3, v2, v0

    const/16 v0, 0x5d

    const-string v3, "\u7b80\u76f4"

    aput-object v3, v2, v0

    const/16 v0, 0x5e

    const-string v3, "\u5c45\u7136"

    aput-object v3, v2, v0

    const/16 v0, 0x5f

    const-string v3, "\u7adf\u7136"

    aput-object v3, v2, v0

    const/16 v0, 0x60

    const-string v3, "\u53cd\u6b63"

    aput-object v3, v2, v0

    const/16 v0, 0x61

    const-string v3, "\u6bd5\u7adf"

    aput-object v3, v2, v0

    const/16 v0, 0x62

    const-string v3, "\u96be\u602a"

    aput-object v3, v2, v0

    const/16 v0, 0x63

    const-string v3, "\u751a\u81f3"

    aput-object v3, v2, v0

    const/16 v0, 0x64

    const-string v3, "\u4f55\u51b5"

    aput-object v3, v2, v0

    const/16 v0, 0x65

    const-string v3, "\u51b5\u4e14"

    aput-object v3, v2, v0

    const/16 v0, 0x66

    const-string v3, "\u65f6\u5019"

    aput-object v3, v2, v0

    const/16 v0, 0x67

    const-string v3, "\u5730\u65b9"

    aput-object v3, v2, v0

    const/16 v0, 0x68

    const-string v3, "\u4e1c\u897f"

    aput-object v3, v2, v0

    const/16 v0, 0x69

    const-string v3, "\u4e8b\u60c5"

    aput-object v3, v2, v0

    const/16 v0, 0x6a

    const-string v3, "\u65b9\u5f0f"

    aput-object v3, v2, v0

    const/16 v0, 0x6b

    const-string v3, "\u6837\u5b50"

    aput-object v3, v2, v0

    const/16 v0, 0x6c

    const-string v3, "\u4e0b\u53bb"

    aput-object v3, v2, v0

    const/16 v0, 0x6d

    const-string v3, "\u4e0b\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x6e

    const-string v3, "\u51fa\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x6f

    const-string v3, "\u8fdb\u53bb"

    aput-object v3, v2, v0

    const/16 v0, 0x70

    const-string v3, "\u8fdb\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x71

    const-string v3, "\u8fc7\u53bb"

    aput-object v3, v2, v0

    const/16 v0, 0x72

    const-string v3, "\u8fc7\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x73

    const-string v3, "\u8d77\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x74

    const-string v3, "\u5f00\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x75

    const-string v3, "\u5f00\u53bb"

    aput-object v3, v2, v0

    const/16 v0, 0x76

    const-string v3, "\u6211\u60f3"

    aput-object v3, v2, v0

    const/16 v0, 0x77

    const-string v3, "\u4f60\u8bf4"

    aput-object v3, v2, v0

    const/16 v0, 0x78

    const-string v3, "\u6211\u8bf4"

    aput-object v3, v2, v0

    const/16 v0, 0x79

    const-string v3, "\u6211\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0x7a

    const-string v3, "\u4f60\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0x7b

    const-string v3, "\u4ed6\u60f3"

    aput-object v3, v2, v0

    const/16 v0, 0x7c

    const-string v3, "\u542c\u5979"

    aput-object v3, v2, v0

    const/16 v0, 0x7d

    const-string v3, "\u542c\u4f60"

    aput-object v3, v2, v0

    const/16 v0, 0x7e

    const-string v3, "\u8ba9\u6211"

    aput-object v3, v2, v0

    const/16 v0, 0x7f

    const-string v3, "\u8ba9\u4f60"

    aput-object v3, v2, v0

    const/16 v0, 0x80

    const-string v3, "\u8ba9\u4ed6"

    aput-object v3, v2, v0

    const/16 v0, 0x81

    const-string v3, "\u60f3\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0x82

    const-string v3, "\u539f\u6765"

    aput-object v3, v2, v0

    const/16 v0, 0x83

    const-string v3, "\u5176\u5b9e"

    aput-object v3, v2, v0

    const/16 v0, 0x84

    const-string v3, "\u771f\u7684"

    aput-object v3, v2, v0

    const/16 v0, 0x85

    const-string v3, "\u771f\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0x86

    const-string v3, "\u4f9d\u7136"

    aput-object v3, v2, v0

    const/16 v0, 0x87

    const-string v3, "\u4ecd\u7136"

    aput-object v3, v2, v0

    const/16 v0, 0x88

    const-string v3, "\u603b\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0x89

    const-string v3, "\u4e00\u76f4"

    aput-object v3, v2, v0

    const/16 v0, 0x8a

    const-string v3, "\u4ece\u4e0d"

    aput-object v3, v2, v0

    const/16 v0, 0x8b

    const-string v3, "\u6211\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0x8c

    const-string v3, "\u4f60\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x8d

    const-string v3, "\u6211\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x8e

    const-string v3, "\u4ed6\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0x8f

    const-string v3, "\u5979\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0x90

    const-string v3, "\u4f60\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0x91

    const-string v3, "\u8fd8\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0x92

    const-string v3, "\u8fd8\u5728"

    aput-object v3, v2, v0

    const/16 v0, 0x93

    const-string v3, "\u8fd8\u6709"

    aput-object v3, v2, v0

    const/16 v0, 0x94

    const-string v3, "\u90fd\u5728"

    aput-object v3, v2, v0

    const/16 v0, 0x95

    const-string v3, "\u90fd\u4e0d"

    aput-object v3, v2, v0

    const/16 v0, 0x96

    const-string v3, "\u4e5f\u6ca1"

    aput-object v3, v2, v0

    const/16 v0, 0x97

    const-string v3, "\u6211\u6ca1"

    aput-object v3, v2, v0

    const/16 v0, 0x98

    const-string v3, "\u4f60\u6ca1"

    aput-object v3, v2, v0

    const/16 v0, 0x99

    const-string v3, "\u4ed6\u6ca1"

    aput-object v3, v2, v0

    const/16 v0, 0x9a

    const-string v3, "\u5979\u6ca1"

    aput-object v3, v2, v0

    const/16 v0, 0x9b

    const-string v3, "\u54b1\u4eec"

    aput-object v3, v2, v0

    const/16 v0, 0x9c

    const-string v3, "\u5927\u4f19"

    aput-object v3, v2, v0

    const/16 v0, 0x9d

    const-string v3, "\u4e00\u8fb9"

    aput-object v3, v2, v0

    const/16 v0, 0x9e

    const-string v3, "\u4e00\u65b9\u9762"

    aput-object v3, v2, v0

    const/16 v0, 0x9f

    const-string v3, "\u65b9\u9762"

    aput-object v3, v2, v0

    const/16 v0, 0xa0

    const-string v3, "\u4e4b\u4e2d"

    aput-object v3, v2, v0

    const/16 v0, 0xa1

    const-string v3, "\u4e4b\u95f4"

    aput-object v3, v2, v0

    const/16 v0, 0xa2

    const-string v3, "\u4e4b\u5185"

    aput-object v3, v2, v0

    const/16 v0, 0xa3

    const-string v3, "\u4e4b\u5916"

    aput-object v3, v2, v0

    const/16 v0, 0xa4

    const-string v3, "\u4e2d\u95f4"

    aput-object v3, v2, v0

    const/16 v0, 0xa5

    const-string v3, "\u91cc\u9762"

    aput-object v3, v2, v0

    const/16 v0, 0xa6

    const-string v3, "\u5916\u9762"

    aput-object v3, v2, v0

    const/16 v0, 0xa7

    const-string v3, "\u65c1\u8fb9"

    aput-object v3, v2, v0

    const/16 v0, 0xa8

    const-string v3, "\u4e00\u4e0b"

    aput-object v3, v2, v0

    const/16 v0, 0xa9

    const-string v3, "\u7740\u4e86"

    aput-object v3, v2, v0

    const/16 v0, 0xaa

    const-string v3, "\u662f\u5426"

    aput-object v3, v2, v0

    const/16 v0, 0xab

    const-string v3, "\u662f\u4e0d\u662f"

    aput-object v3, v2, v0

    const/16 v0, 0xac

    const-string v3, "\u4f1a\u4e0d\u4f1a"

    aput-object v3, v2, v0

    const/16 v0, 0xad

    const-string v3, "\u80fd\u4e0d\u80fd"

    aput-object v3, v2, v0

    const/16 v0, 0xae

    const-string v3, "\u597d\u4e0d\u597d"

    aput-object v3, v2, v0

    const/16 v0, 0xaf

    const-string v3, "\u8981\u4e0d\u8981"

    aput-object v3, v2, v0

    const/16 v0, 0xb0

    const-string v3, "\u884c\u4e0d\u884c"

    aput-object v3, v2, v0

    const/16 v0, 0xb1

    const-string v3, "\u5bf9\u4e0d\u5bf9"

    aput-object v3, v2, v0

    const/16 v0, 0xb2

    const-string v3, "\u8be5\u4e0d\u8be5"

    aput-object v3, v2, v0

    const/16 v0, 0xb3

    const-string v3, "\u5f55\u97f3"

    aput-object v3, v2, v0

    const/16 v0, 0xb4

    const-string v3, "\u5236\u4f5c"

    aput-object v3, v2, v0

    const/16 v0, 0xb5

    const-string v3, "\u4f5c\u8bcd"

    aput-object v3, v2, v0

    const/16 v0, 0xb6

    const-string v3, "\u4f5c\u66f2"

    aput-object v3, v2, v0

    const/16 v0, 0xb7

    const-string v3, "\u7f16\u66f2"

    aput-object v3, v2, v0

    const/16 v0, 0xb8

    const-string v3, "\u6df7\u97f3"

    aput-object v3, v2, v0

    const/16 v0, 0xb9

    const-string v3, "\u5409\u4ed6"

    aput-object v3, v2, v0

    const/16 v0, 0xba

    const-string v3, "\u8d1d\u65af"

    aput-object v3, v2, v0

    const/16 v0, 0xbb

    const-string v3, "\u9f13\u624b"

    aput-object v3, v2, v0

    const/16 v0, 0xbc

    const-string v3, "don"

    aput-object v3, v2, v0

    const/16 v0, 0xbd

    const-string v3, "don\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xbe

    const-string v3, "dont"

    aput-object v3, v2, v0

    const/16 v0, 0xbf

    const-string v3, "doesn"

    aput-object v3, v2, v0

    const/16 v0, 0xc0

    const-string v3, "doesn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xc1

    const-string v3, "doesnt"

    aput-object v3, v2, v0

    const/16 v0, 0xc2

    const-string v3, "didn"

    aput-object v3, v2, v0

    const/16 v0, 0xc3

    const-string v3, "didn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xc4

    const-string v3, "didnt"

    aput-object v3, v2, v0

    const/16 v0, 0xc5

    const-string v3, "isn"

    aput-object v3, v2, v0

    const/16 v0, 0xc6

    const-string v3, "isn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xc7

    const-string v3, "isnt"

    aput-object v3, v2, v0

    const/16 v0, 0xc8

    const-string v3, "aren"

    aput-object v3, v2, v0

    const/16 v0, 0xc9

    const-string v3, "aren\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xca

    const-string v3, "arent"

    aput-object v3, v2, v0

    const/16 v0, 0xcb

    const-string v3, "wasn"

    aput-object v3, v2, v0

    const/16 v0, 0xcc

    const-string v3, "wasn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xcd

    const-string v3, "wasnt"

    aput-object v3, v2, v0

    const/16 v0, 0xce

    const-string v3, "weren"

    aput-object v3, v2, v0

    const/16 v0, 0xcf

    const-string v3, "weren\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xd0

    const-string v3, "werent"

    aput-object v3, v2, v0

    const/16 v0, 0xd1

    const-string v3, "won"

    aput-object v3, v2, v0

    const/16 v0, 0xd2

    const-string v3, "won\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xd3

    const-string v3, "wont"

    aput-object v3, v2, v0

    const/16 v0, 0xd4

    const-string v3, "wouldn"

    aput-object v3, v2, v0

    const/16 v0, 0xd5

    const-string v3, "wouldn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xd6

    const-string v3, "wouldnt"

    aput-object v3, v2, v0

    const/16 v0, 0xd7

    const-string v3, "couldn"

    aput-object v3, v2, v0

    const/16 v0, 0xd8

    const-string v3, "couldn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xd9

    const-string v3, "couldnt"

    aput-object v3, v2, v0

    const/16 v0, 0xda

    const-string v3, "shouldn"

    aput-object v3, v2, v0

    const/16 v0, 0xdb

    const-string v3, "shouldn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xdc

    const-string v3, "shouldnt"

    aput-object v3, v2, v0

    const/16 v0, 0xdd

    const-string v3, "hasn"

    aput-object v3, v2, v0

    const/16 v0, 0xde

    const-string v3, "hasn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xdf

    const-string v3, "hasnt"

    aput-object v3, v2, v0

    const/16 v0, 0xe0

    const-string v3, "haven"

    aput-object v3, v2, v0

    const/16 v0, 0xe1

    const-string v3, "haven\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xe2

    const-string v3, "havent"

    aput-object v3, v2, v0

    const/16 v0, 0xe3

    const-string v3, "hadn"

    aput-object v3, v2, v0

    const/16 v0, 0xe4

    const-string v3, "hadn\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xe5

    const-string v3, "hadnt"

    aput-object v3, v2, v0

    const/16 v0, 0xe6

    const-string v3, "ain\'t"

    aput-object v3, v2, v0

    const/16 v0, 0xe7

    const-string v3, "aint"

    aput-object v3, v2, v0

    const/16 v0, 0xe8

    const-string v3, "gonna"

    aput-object v3, v2, v0

    const/16 v0, 0xe9

    const-string v3, "wanna"

    aput-object v3, v2, v0

    const/16 v0, 0xea

    const-string v3, "gotta"

    aput-object v3, v2, v0

    const/16 v0, 0xeb

    const-string v3, "every"

    aput-object v3, v2, v0

    const/16 v0, 0xec

    const-string v3, "each"

    aput-object v3, v2, v0

    const/16 v0, 0xed

    const-string v3, "much"

    aput-object v3, v2, v0

    const/16 v0, 0xee

    const-string v3, "many"

    aput-object v3, v2, v0

    const/16 v0, 0xef

    const-string v3, "very"

    aput-object v3, v2, v0

    const/16 v0, 0xf0

    const-string v3, "really"

    aput-object v3, v2, v0

    const/16 v0, 0xf1

    const-string v3, "quite"

    aput-object v3, v2, v0

    const/16 v0, 0xf2

    const-string v3, "almost"

    aput-object v3, v2, v0

    const/16 v0, 0xf3

    const-string v3, "always"

    aput-object v3, v2, v0

    const/16 v0, 0xf4

    const-string v3, "never"

    aput-object v3, v2, v0

    const/16 v0, 0xf5

    const-string v3, "often"

    aput-object v3, v2, v0

    const/16 v0, 0xf6

    const-string v3, "the"

    aput-object v3, v2, v0

    const/16 v0, 0xf7

    const-string v3, "and"

    aput-object v3, v2, v0

    const/16 v0, 0xf8

    const-string v3, "for"

    aput-object v3, v2, v0

    const/16 v0, 0xf9

    const-string v3, "are"

    aput-object v3, v2, v0

    const/16 v0, 0xfa

    const-string v3, "but"

    aput-object v3, v2, v0

    const/16 v0, 0xfb

    const-string v3, "not"

    aput-object v3, v2, v0

    const/16 v0, 0xfc

    const-string v3, "you"

    aput-object v3, v2, v0

    const/16 v0, 0xfd

    const-string v3, "all"

    aput-object v3, v2, v0

    const/16 v0, 0xfe

    const-string v3, "any"

    aput-object v3, v2, v0

    const/16 v0, 0xff

    const-string v3, "can"

    aput-object v3, v2, v0

    const/16 v0, 0x100

    const-string v3, "had"

    aput-object v3, v2, v0

    const/16 v0, 0x101

    const-string v3, "her"

    aput-object v3, v2, v0

    const/16 v0, 0x102

    const-string v3, "was"

    aput-object v3, v2, v0

    const/16 v0, 0x103

    const-string v3, "one"

    aput-object v3, v2, v0

    const/16 v0, 0x104

    const-string v3, "our"

    aput-object v3, v2, v0

    const/16 v0, 0x105

    const-string v3, "out"

    aput-object v3, v2, v0

    const/16 v0, 0x106

    const-string v3, "day"

    aput-object v3, v2, v0

    const/16 v0, 0x107

    const-string v3, "get"

    aput-object v3, v2, v0

    const/16 v0, 0x108

    const-string v3, "got"

    aput-object v3, v2, v0

    const/16 v0, 0x109

    const-string v3, "has"

    aput-object v3, v2, v0

    const/16 v0, 0x10a

    const-string v3, "him"

    aput-object v3, v2, v0

    const/16 v0, 0x10b

    const-string v3, "his"

    aput-object v3, v2, v0

    const/16 v0, 0x10c

    const-string v3, "how"

    aput-object v3, v2, v0

    const/16 v0, 0x10d

    const-string v3, "man"

    aput-object v3, v2, v0

    const/16 v0, 0x10e

    const-string v3, "new"

    aput-object v3, v2, v0

    const/16 v0, 0x10f

    const-string v3, "now"

    aput-object v3, v2, v0

    const/16 v0, 0x110

    const-string v3, "old"

    aput-object v3, v2, v0

    const/16 v0, 0x111

    const-string v3, "see"

    aput-object v3, v2, v0

    const/16 v0, 0x112

    const-string v3, "two"

    aput-object v3, v2, v0

    const/16 v0, 0x113

    const-string v3, "way"

    aput-object v3, v2, v0

    const/16 v0, 0x114

    const-string v3, "who"

    aput-object v3, v2, v0

    const/16 v0, 0x115

    const-string v3, "did"

    aput-object v3, v2, v0

    const/16 v0, 0x116

    const-string v3, "its"

    aput-object v3, v2, v0

    const/16 v0, 0x117

    const-string v3, "let"

    aput-object v3, v2, v0

    const/16 v0, 0x118

    const-string v3, "put"

    aput-object v3, v2, v0

    const/16 v0, 0x119

    const-string v3, "say"

    aput-object v3, v2, v0

    const/16 v0, 0x11a

    const-string v3, "she"

    aput-object v3, v2, v0

    const/16 v0, 0x11b

    const-string v3, "too"

    aput-object v3, v2, v0

    const/16 v0, 0x11c

    const-string v3, "use"

    aput-object v3, v2, v0

    const/16 v0, 0x11d

    const-string v3, "feat"

    aput-object v3, v2, v0

    const/16 v0, 0x11e

    const-string v3, "off"

    aput-object v3, v2, v0

    const/16 v0, 0x11f

    const-string v3, "from"

    aput-object v3, v2, v0

    const/16 v0, 0x120

    const-string v3, "with"

    aput-object v3, v2, v0

    const/16 v0, 0x121

    const-string v3, "that"

    aput-object v3, v2, v0

    const/16 v0, 0x122

    const-string v3, "this"

    aput-object v3, v2, v0

    const/16 v0, 0x123

    const-string v3, "have"

    aput-object v3, v2, v0

    const/16 v0, 0x124

    const-string v3, "what"

    aput-object v3, v2, v0

    const/16 v0, 0x125

    const-string v3, "when"

    aput-object v3, v2, v0

    const/16 v0, 0x126

    const-string v3, "your"

    aput-object v3, v2, v0

    const/16 v0, 0x127

    const-string v3, "just"

    aput-object v3, v2, v0

    const/16 v0, 0x128

    const-string v3, "into"

    aput-object v3, v2, v0

    const/16 v0, 0x129

    const-string v3, "over"

    aput-object v3, v2, v0

    const/16 v0, 0x12a

    const-string v3, "only"

    aput-object v3, v2, v0

    const/16 v0, 0x12b

    const-string v3, "come"

    aput-object v3, v2, v0

    const/16 v0, 0x12c

    const-string v3, "make"

    aput-object v3, v2, v0

    const/16 v0, 0x12d

    const-string v3, "like"

    aput-object v3, v2, v0

    const/16 v0, 0x12e

    const-string v3, "know"

    aput-object v3, v2, v0

    const/16 v0, 0x12f

    const-string v3, "take"

    aput-object v3, v2, v0

    const/16 v0, 0x130

    const-string v3, "back"

    aput-object v3, v2, v0

    const/16 v0, 0x131

    const-string v3, "time"

    aput-object v3, v2, v0

    const/16 v0, 0x132

    const-string v3, "been"

    aput-object v3, v2, v0

    const/16 v0, 0x133

    const-string v3, "will"

    aput-object v3, v2, v0

    const/16 v0, 0x134

    const-string v3, "more"

    aput-object v3, v2, v0

    const/16 v0, 0x135

    const-string v3, "some"

    aput-object v3, v2, v0

    const/16 v0, 0x136

    const-string v3, "none"

    aput-object v3, v2, v0

    const/16 v0, 0x137

    const-string v3, "both"

    aput-object v3, v2, v0

    const/16 v0, 0x138

    const-string v3, "other"

    aput-object v3, v2, v0

    const/16 v0, 0x139

    const-string v3, "others"

    aput-object v3, v2, v0

    const/16 v0, 0x13a

    const-string v3, "another"

    aput-object v3, v2, v0

    const/16 v0, 0x13b

    const-string v3, "same"

    aput-object v3, v2, v0

    const/16 v0, 0x13c

    const-string v3, "such"

    aput-object v3, v2, v0

    const/16 v0, 0x13d

    const-string v3, "then"

    aput-object v3, v2, v0

    const/16 v0, 0x13e

    const-string v3, "than"

    aput-object v3, v2, v0

    const/16 v0, 0x13f

    const-string v3, "there"

    aput-object v3, v2, v0

    const/16 v0, 0x140

    const-string v3, "here"

    aput-object v3, v2, v0

    const/16 v0, 0x141

    const-string v3, "where"

    aput-object v3, v2, v0

    const/16 v0, 0x142

    const-string v3, "which"

    aput-object v3, v2, v0

    const/16 v0, 0x143

    const-string v3, "whose"

    aput-object v3, v2, v0

    const/16 v0, 0x144

    const-string v3, "them"

    aput-object v3, v2, v0

    const/16 v0, 0x145

    const-string v3, "they"

    aput-object v3, v2, v0

    const/16 v0, 0x146

    const-string v3, "their"

    aput-object v3, v2, v0

    const/16 v0, 0x147

    const-string v3, "mine"

    aput-object v3, v2, v0

    const/16 v0, 0x148

    const-string v3, "yours"

    aput-object v3, v2, v0

    const/16 v0, 0x149

    const-string v3, "hers"

    aput-object v3, v2, v0

    const/16 v0, 0x14a

    const-string v3, "himself"

    aput-object v3, v2, v0

    const/16 v0, 0x14b

    const-string v3, "herself"

    aput-object v3, v2, v0

    const/16 v0, 0x14c

    const-string v3, "myself"

    aput-object v3, v2, v0

    const/16 v0, 0x14d

    const-string v3, "yourself"

    aput-object v3, v2, v0

    const/16 v0, 0x14e

    const-string v3, "itself"

    aput-object v3, v2, v0

    const/16 v0, 0x14f

    const-string v3, "themselves"

    aput-object v3, v2, v0

    const/16 v0, 0x150

    const-string v3, "would"

    aput-object v3, v2, v0

    const/16 v0, 0x151

    const-string v3, "could"

    aput-object v3, v2, v0

    const/16 v0, 0x152

    const-string v3, "should"

    aput-object v3, v2, v0

    const/16 v0, 0x153

    const-string v3, "shall"

    aput-object v3, v2, v0

    const/16 v0, 0x154

    const-string v3, "must"

    aput-object v3, v2, v0

    const/16 v0, 0x155

    const-string v3, "may"

    aput-object v3, v2, v0

    const/16 v0, 0x156

    const-string v3, "might"

    aput-object v3, v2, v0

    const/16 v0, 0x157

    const-string v3, "does"

    aput-object v3, v2, v0

    const/16 v0, 0x158

    const-string v3, "doing"

    aput-object v3, v2, v0

    const/16 v0, 0x159

    const-string v3, "done"

    aput-object v3, v2, v0

    const/16 v0, 0x15a

    const-string v3, "being"

    aput-object v3, v2, v0

    const/16 v0, 0x15b

    const-string v3, "cause"

    aput-object v3, v2, v0

    const/16 v0, 0x15c

    const-string v3, "because"

    aput-object v3, v2, v0

    const/16 v0, 0x15d

    const-string v3, "since"

    aput-object v3, v2, v0

    const/16 v0, 0x15e

    const-string v3, "while"

    aput-object v3, v2, v0

    const/16 v0, 0x15f

    const-string v3, "until"

    aput-object v3, v2, v0

    const/16 v0, 0x160

    const-string v3, "though"

    aput-object v3, v2, v0

    const/16 v0, 0x161

    const-string v3, "although"

    aput-object v3, v2, v0

    const/16 v0, 0x162

    const-string v3, "even"

    aput-object v3, v2, v0

    const/16 v0, 0x163

    const-string v3, "also"

    aput-object v3, v2, v0

    const/16 v0, 0x164

    const-string v3, "still"

    aput-object v3, v2, v0

    const/16 v0, 0x165

    const-string v3, "ooh"

    aput-object v3, v2, v0

    const/16 v0, 0x166

    const-string v3, "woah"

    aput-object v3, v2, v0

    const/16 v0, 0x167

    const-string v3, "whoa"

    aput-object v3, v2, v0

    const/16 v0, 0x168

    const-string v3, "yeah"

    aput-object v3, v2, v0

    const/16 v0, 0x169

    const-string v3, "yep"

    aput-object v3, v2, v0

    const/16 v0, 0x16a

    const-string v3, "nah"

    aput-object v3, v2, v0

    const/16 v0, 0x16b

    const-string v3, "haha"

    aput-object v3, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v1, Laurabuyfix/ReportData;->STOP_WORDS:Ljava/util/Set;

    const-string v2, "\u51cc\u6668"

    const-string v3, "\u6e05\u6668"

    const-string v4, "\u4e0a\u5348"

    const-string v5, "\u5348\u540e"

    const-string v6, "\u508d\u665a"

    const-string v7, "\u591c\u665a"

    .line 835
    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportData;->SLOT_NAMES:[Ljava/lang/String;

    const-string v1, "0:00\u20134:00"

    const-string v2, "4:00\u20138:00"

    const-string v3, "8:00\u201312:00"

    const-string v4, "12:00\u201316:00"

    const-string v5, "16:00\u201320:00"

    const-string v6, "20:00\u201324:00"

    .line 836
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportData;->SLOT_RANGES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Laurabuyfix/ReportData$DataUpdated;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->listener:Laurabuyfix/ReportData$DataUpdated;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 0

    .line 38
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->fetchGenreForSong(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()Ljava/util/Map;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->memLyricTokens:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/util/Set;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->inflightLyric:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->memGenres:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300()Ljava/util/Set;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->inflightGenre:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$400()V
    .locals 0

    .line 38
    invoke-static {}, Laurabuyfix/ReportData;->scheduleNotify()V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Laurabuyfix/ReportData;->fetchSingerMid(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600()Ljava/util/Map;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->memArtistMid:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Set;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->inflightArtist:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$800(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 0

    .line 38
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->fetchPlainLyric(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900()Ljava/util/Map;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/ReportData;->memLyrics:Ljava/util/Map;

    return-object v0
.end method

.method private static buildTopWords(Ljava/util/Map;I)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;I)",
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportData$WordItem;",
            ">;"
        }
    .end annotation

    .line 773
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 774
    new-instance p0, Laurabuyfix/ReportData$9;

    invoke-direct {p0}, Laurabuyfix/ReportData$9;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 781
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 782
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 783
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v2, p1, :cond_0

    goto :goto_1

    .line 784
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 785
    invoke-static {v2}, Laurabuyfix/ReportData;->isBadWord(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 786
    :cond_1
    new-instance v3, Laurabuyfix/ReportData$WordItem;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v3, v2, v1}, Laurabuyfix/ReportData$WordItem;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    return-object p0
.end method

.method private static cleanLrcToPlain(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    .line 551
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 553
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_6

    aget-object v4, p0, v2

    const-string v5, "\\[[0-9]{1,4}:[0-9]{1,2}(\\.[0-9]{1,3})?\\]"

    const-string v6, ""

    .line 554
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "<[^>]{1,20}>"

    .line 555
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 556
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    const-string v5, "["

    .line 557
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x4

    if-ge v3, v5, :cond_3

    add-int/lit8 v3, v3, 0x1

    const-string v5, " - "

    if-eqz p1, :cond_2

    .line 560
    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "\u2014"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x2

    if-gt v6, v7, :cond_2

    goto :goto_1

    :cond_2
    if-eqz p2, :cond_3

    .line 561
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_3

    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x28

    if-ge v5, v6, :cond_3

    goto :goto_1

    .line 563
    :cond_3
    invoke-static {v4}, Laurabuyfix/ReportData;->isCreditLine(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_1

    .line 564
    :cond_4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 566
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ListenStatEngine;->compute(Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :legacy

    check-cast v0, Laurabuyfix/ReportData$Stats;

    goto :return_stats

    :legacy
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->computeLegacy(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;

    move-result-object v0

    :return_stats
    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V

    return-object v0

    :catch_0
    move-exception v1

    goto :legacy
.end method

.method public static computeLegacy(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;
    .locals 19

    move-object/from16 v0, p0

    .line 192
    new-instance v1, Laurabuyfix/ReportData$Stats;

    invoke-direct {v1}, Laurabuyfix/ReportData$Stats;-><init>()V

    move/from16 v2, p1

    .line 193
    iput v2, v1, Laurabuyfix/ReportData$Stats;->rangeMode:I

    .line 194
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 195
    invoke-static/range {p1 .. p1}, Laurabuyfix/ReportData;->cutoffFor(I)J

    move-result-wide v5

    .line 196
    iput-wide v5, v1, Laurabuyfix/ReportData$Stats;->rangeStartMs:J

    .line 198
    invoke-static/range {p0 .. p0}, Laurabuyfix/ReportData;->loadRecords(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 199
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 200
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const/4 v9, 0x0

    move v10, v9

    .line 202
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x1

    if-ge v10, v11, :cond_8

    .line 203
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Laurabuyfix/ReportData$Rec;

    .line 204
    iget-wide v13, v11, Laurabuyfix/ReportData$Rec;->ts:J

    cmp-long v13, v13, v5

    if-ltz v13, :cond_7

    iget-wide v13, v11, Laurabuyfix/ReportData$Rec;->ts:J

    const-wide/32 v15, 0xea60

    add-long/2addr v15, v3

    cmp-long v13, v13, v15

    if-lez v13, :cond_0

    goto/16 :goto_2

    .line 205
    :cond_0
    iget v13, v11, Laurabuyfix/ReportData$Rec;->playedSec:I

    if-lez v13, :cond_1

    iget v13, v11, Laurabuyfix/ReportData$Rec;->playedSec:I

    goto :goto_1

    :cond_1
    iget v13, v11, Laurabuyfix/ReportData$Rec;->durationSec:I

    const/16 v14, 0x258

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v9, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    :goto_1
    const/16 v14, 0x78

    if-ge v13, v14, :cond_2

    goto/16 :goto_2

    .line 208
    :cond_2
    iget v14, v1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    add-int/2addr v14, v12

    iput v14, v1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    .line 209
    iget-wide v14, v1, Laurabuyfix/ReportData$Stats;->totalSeconds:J

    move/from16 v16, v10

    int-to-long v9, v13

    add-long/2addr v14, v9

    iput-wide v14, v1, Laurabuyfix/ReportData$Stats;->totalSeconds:J

    .line 210
    new-instance v9, Ljava/util/Date;

    iget-wide v14, v11, Laurabuyfix/ReportData$Rec;->ts:J

    invoke-direct {v9, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v9}, Ljava/util/Date;->getHours()I

    move-result v9

    div-int/lit8 v9, v9, 0x4

    if-ltz v9, :cond_3

    const/4 v10, 0x5

    if-le v9, v10, :cond_4

    :cond_3
    const/4 v9, 0x0

    .line 212
    :cond_4
    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    aget-wide v14, v10, v9

    const-wide/16 v17, 0x1

    add-long v14, v14, v17

    aput-wide v14, v10, v9

    .line 214
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v11, Laurabuyfix/ReportData$Rec;->title:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\u0001"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v11, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 215
    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/ReportData$SongAgg;

    if-nez v10, :cond_5

    .line 217
    new-instance v10, Laurabuyfix/ReportData$SongAgg;

    invoke-direct {v10}, Laurabuyfix/ReportData$SongAgg;-><init>()V

    .line 218
    iget-object v14, v11, Laurabuyfix/ReportData$Rec;->title:Ljava/lang/String;

    iput-object v14, v10, Laurabuyfix/ReportData$SongAgg;->title:Ljava/lang/String;

    iget-object v14, v11, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    iput-object v14, v10, Laurabuyfix/ReportData$SongAgg;->artist:Ljava/lang/String;

    iget-object v14, v11, Laurabuyfix/ReportData$Rec;->artwork:Ljava/lang/String;

    iput-object v14, v10, Laurabuyfix/ReportData$SongAgg;->artwork:Ljava/lang/String;

    iget-object v14, v11, Laurabuyfix/ReportData$Rec;->songKey:Ljava/lang/String;

    iput-object v14, v10, Laurabuyfix/ReportData$SongAgg;->songKey:Ljava/lang/String;

    .line 219
    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    :cond_5
    iget v9, v10, Laurabuyfix/ReportData$SongAgg;->plays:I

    add-int/2addr v9, v12

    iput v9, v10, Laurabuyfix/ReportData$SongAgg;->plays:I

    .line 222
    iget v9, v10, Laurabuyfix/ReportData$SongAgg;->seconds:I

    add-int/2addr v9, v13

    iput v9, v10, Laurabuyfix/ReportData$SongAgg;->seconds:I

    .line 224
    iget-object v9, v11, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Laurabuyfix/ReportData$ArtistAgg;

    if-nez v9, :cond_6

    .line 225
    new-instance v9, Laurabuyfix/ReportData$ArtistAgg;

    invoke-direct {v9}, Laurabuyfix/ReportData$ArtistAgg;-><init>()V

    iget-object v10, v11, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    iput-object v10, v9, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    iget-object v10, v11, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    :cond_6
    iget v10, v9, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    add-int/2addr v10, v12

    iput v10, v9, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    .line 227
    iget v10, v9, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    add-int/2addr v10, v13

    iput v10, v9, Laurabuyfix/ReportData$ArtistAgg;->seconds:I

    goto :goto_3

    :cond_7
    :goto_2
    move/from16 v16, v10

    :goto_3
    add-int/lit8 v10, v16, 0x1

    const/4 v9, 0x0

    goto/16 :goto_0

    .line 230
    :cond_8
    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v2

    iput v2, v1, Laurabuyfix/ReportData$Stats;->uniqueSongs:I

    const-wide/16 v2, 0x0

    move-wide v5, v2

    const/4 v4, 0x0

    :goto_4
    const/4 v9, 0x6

    if-ge v4, v9, :cond_a

    .line 232
    iget-object v9, v1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    aget-wide v9, v9, v4

    cmp-long v9, v9, v5

    if-lez v9, :cond_9

    iget-object v5, v1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    aget-wide v5, v5, v4

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_a
    cmp-long v2, v5, v2

    if-lez v2, :cond_c

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v9, :cond_c

    .line 234
    iget-object v3, v1, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    aget-wide v3, v3, v2

    cmp-long v3, v3, v5

    if-nez v3, :cond_b

    iput v2, v1, Laurabuyfix/ReportData$Stats;->peakSlot:I

    goto :goto_6

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 237
    :cond_c
    :goto_6
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 238
    new-instance v3, Laurabuyfix/ReportData$2;

    invoke-direct {v3}, Laurabuyfix/ReportData$2;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    const/4 v3, 0x0

    :goto_7
    const/16 v4, 0x24

    .line 244
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_d

    iget-object v4, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 246
    :cond_d
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 247
    new-instance v4, Laurabuyfix/ReportData$3;

    invoke-direct {v4}, Laurabuyfix/ReportData$3;-><init>()V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 254
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const/4 v5, 0x0

    .line 255
    :goto_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_f

    .line 256
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/ReportData$SongAgg;

    .line 257
    iget-object v7, v6, Laurabuyfix/ReportData$SongAgg;->artist:Ljava/lang/String;

    invoke-interface {v4, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    iget-object v7, v6, Laurabuyfix/ReportData$SongAgg;->artist:Ljava/lang/String;

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_f
    const-string v2, "aurareport_artist_mid"

    const/4 v5, 0x0

    .line 260
    invoke-virtual {v0, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 261
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v7, 0xa

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v8, 0x0

    :goto_9
    const/4 v10, 0x0

    const-string v11, "?"

    if-ge v8, v6, :cond_14

    .line 264
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Laurabuyfix/ReportData$ArtistAgg;

    .line 265
    iget v14, v1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    if-lez v14, :cond_10

    iget v14, v13, Laurabuyfix/ReportData$ArtistAgg;->plays:I

    int-to-float v14, v14

    const/high16 v15, 0x3f800000    # 1.0f

    mul-float/2addr v14, v15

    iget v15, v1, Laurabuyfix/ReportData$Stats;->totalPlays:I

    int-to-float v15, v15

    div-float/2addr v14, v15

    goto :goto_a

    :cond_10
    const/4 v14, 0x0

    :goto_a
    iput v14, v13, Laurabuyfix/ReportData$ArtistAgg;->share:F

    .line 266
    sget-object v14, Laurabuyfix/ReportData;->memArtistMid:Ljava/util/Map;

    iget-object v15, v13, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_11

    iget-object v10, v13, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-interface {v14, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    goto :goto_b

    :cond_11
    iget-object v14, v13, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-interface {v2, v14, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_b
    if-eqz v10, :cond_12

    .line 267
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    if-lt v14, v7, :cond_12

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_12

    .line 268
    iput-object v10, v13, Laurabuyfix/ReportData$ArtistAgg;->mid:Ljava/lang/String;

    .line 269
    invoke-static {v10}, Laurabuyfix/ReportData;->singerAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v13, Laurabuyfix/ReportData$ArtistAgg;->avatarUrl:Ljava/lang/String;

    goto :goto_c

    :cond_12
    if-nez v10, :cond_13

    .line 271
    iget-object v10, v13, Laurabuyfix/ReportData$ArtistAgg;->name:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    :cond_13
    :goto_c
    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    .line 276
    :cond_14
    iget-object v2, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-static {v0, v2}, Laurabuyfix/ReportData;->readGenreCache(Landroid/content/Context;Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    .line 277
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 279
    :goto_d
    iget-object v13, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v6, v13, :cond_18

    .line 280
    iget-object v13, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Laurabuyfix/ReportData$SongAgg;

    .line 281
    invoke-virtual {v13}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_16

    .line 282
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_16

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_16

    const-string v15, "Other"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_17

    .line 283
    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    if-nez v15, :cond_15

    const/4 v15, 0x0

    goto :goto_e

    .line 284
    :cond_15
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    :goto_e
    iget v10, v13, Laurabuyfix/ReportData$SongAgg;->plays:I

    add-int/2addr v15, v10

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v3, v14, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget v10, v13, Laurabuyfix/ReportData$SongAgg;->plays:I

    add-int/2addr v7, v10

    goto :goto_f

    :cond_16
    if-nez v14, :cond_17

    add-int/lit8 v8, v8, 0x1

    :cond_17
    :goto_f
    add-int/lit8 v6, v6, 0x1

    const/4 v10, 0x0

    goto :goto_d

    .line 288
    :cond_18
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 289
    new-instance v3, Laurabuyfix/ReportData$4;

    invoke-direct {v3}, Laurabuyfix/ReportData$4;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 294
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v6, 0x0

    :goto_10
    if-ge v6, v3, :cond_19

    .line 296
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 297
    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float/2addr v14, v15

    invoke-static {v12, v7}, Ljava/lang/Math;->max(II)I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 298
    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->genrePct:Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-float v9, v9

    const/high16 v13, 0x42c80000    # 100.0f

    mul-float/2addr v9, v13

    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v9, v13

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    .line 300
    :cond_19
    iget-object v2, v1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    iget-object v2, v1, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    aget-object v2, v2, v3

    iput-object v2, v1, Laurabuyfix/ReportData$Stats;->topGenreLabel:Ljava/lang/String;

    goto :goto_11

    :cond_1a
    const/4 v3, 0x0

    :goto_11
    if-lez v8, :cond_1b

    move v2, v12

    goto :goto_12

    :cond_1b
    move v2, v3

    .line 301
    :goto_12
    iput-boolean v2, v1, Laurabuyfix/ReportData$Stats;->genreLoading:Z

    const-string v2, "aurareport_lyrics"

    .line 303
    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 304
    invoke-static/range {p0 .. p0}, Laurabuyfix/ReportData;->getDict(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v6

    .line 305
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 306
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move v9, v3

    .line 307
    :goto_13
    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/16 v13, 0x1e

    invoke-static {v13, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v9, v10, :cond_1c

    iget-object v10, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_13

    .line 309
    :cond_1c
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 310
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_14
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_21

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/ReportData$SongAgg;

    .line 311
    invoke-virtual {v10}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v13

    .line 312
    sget-object v14, Laurabuyfix/ReportData;->memLyrics:Ljava/util/Map;

    invoke-interface {v14, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1d

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    move-object v15, v14

    const/4 v14, 0x0

    goto :goto_15

    :cond_1d
    const/4 v14, 0x0

    invoke-interface {v2, v13, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :goto_15
    if-eqz v15, :cond_1f

    .line 314
    invoke-virtual {v15, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_20

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    if-lez v16, :cond_20

    .line 315
    invoke-static {v6, v13, v15}, Laurabuyfix/ReportData;->getTokensForLyric(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v13

    .line 316
    invoke-interface {v13}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_16
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_20

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    .line 317
    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Ljava/lang/String;

    .line 318
    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    iget v14, v10, Laurabuyfix/ReportData$SongAgg;->plays:I

    mul-int/2addr v15, v14

    .line 319
    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    if-nez v14, :cond_1e

    const/4 v14, 0x0

    goto :goto_17

    .line 320
    :cond_1e
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    :goto_17
    add-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v7, v3, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v14, 0x0

    goto :goto_16

    .line 324
    :cond_1f
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    const/4 v3, 0x0

    goto :goto_14

    .line 327
    :cond_21
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v12

    iput-boolean v2, v1, Laurabuyfix/ReportData$Stats;->lyricLoading:Z

    const/16 v2, 0x32

    .line 328
    invoke-static {v7, v2}, Laurabuyfix/ReportData;->buildTopWords(Ljava/util/Map;I)Ljava/util/ArrayList;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/ReportData$Stats;->words:Ljava/util/ArrayList;

    .line 330
    iget-boolean v2, v1, Laurabuyfix/ReportData$Stats;->genreLoading:Z

    if-eqz v2, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Laurabuyfix/ReportData;->startGenreFetch(Landroid/content/Context;Ljava/util/List;)V

    .line 331
    :cond_22
    iget-boolean v2, v1, Laurabuyfix/ReportData$Stats;->lyricLoading:Z

    if-eqz v2, :cond_23

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v9}, Laurabuyfix/ReportData;->startLyricFetch(Landroid/content/Context;Ljava/util/List;)V

    .line 332
    :cond_23
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5, v4}, Laurabuyfix/ReportData;->startArtistFetch(Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V

    :cond_24
    invoke-static {v1}, Laurabuyfix/ReportPatch;->cleanStats(Ljava/lang/Object;)V

    return-object v1
.end method

.method public static cutoffFor(I)J
    .locals 5

    .line 106
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    .line 107
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 108
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 109
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 110
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/4 v1, 0x5

    const/4 v3, 0x2

    if-ne p0, v3, :cond_0

    const/4 p0, -0x6

    .line 112
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->add(II)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x3

    if-ne p0, v4, :cond_1

    .line 114
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const/4 p0, 0x1

    .line 115
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    .line 117
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static fetchGenreForSong(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 10

    .line 497
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->resolveSongMid(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object p1

    .line 498
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "?"

    if-nez v0, :cond_0

    return-object v1

    .line 499
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "{\"song_mid\":\""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "music.pf_song_detail_svr"

    const-string v3, "get_song_detail"

    invoke-static {v2, v3, v0}, Laurabuyfix/Bridge;->qqMusicu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "genre"

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    const-string v4, "info"

    .line 501
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_4

    move v5, v3

    .line 503
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 504
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    const-string v7, "title"

    const-string v8, ""

    .line 506
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v9, "\u6b4c\u66f2\u6d41\u6d3e"

    .line 507
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    const-string v9, "\u6d41\u6d3e"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    const-string v9, "\u98ce\u683c"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    :cond_2
    const-string v7, "content"

    .line 508
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 509
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_3

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 510
    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "value"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 511
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    invoke-static {v6}, Laurabuyfix/ReportData;->normalizeGenre(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    const-string v4, "track_info"

    .line 516
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 517
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_2

    :cond_5
    move v0, v3

    .line 518
    :goto_2
    invoke-static {v0}, Laurabuyfix/ReportData;->mapGenreId(I)Ljava/lang/String;

    move-result-object v0

    .line 519
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    return-object v0

    .line 522
    :cond_6
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://c.y.qq.com/v8/fcg-bin/fcg_play_single_song.fcg?songmid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&format=json"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/ReportData;->httpGet(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 524
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 525
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_7

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Laurabuyfix/ReportData;->mapGenreId(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_7
    return-object v1
.end method

.method private static fetchPlainLyric(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 4

    const-string v0, "?"

    const-string v1, "https://c.y.qq.com/lyric/fcgi-bin/fcg_query_lyric_new.fcg?songmid="

    .line 533
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->resolveSongMid(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object v2

    .line 534
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    return-object v0

    .line 535
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&g_tk=5381&loginUin=0&hostUin=0&format=json&inCharset=utf8&outCharset=utf-8&notice=0&platform=yqq.json&needNewCode=0"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 537
    invoke-static {p0, v1}, Laurabuyfix/ReportData;->httpGet(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 538
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 539
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "lyric"

    const-string v2, ""

    .line 540
    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 541
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    const/4 v1, 0x0

    .line 542
    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 543
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 544
    iget-object p0, p1, Laurabuyfix/ReportData$SongAgg;->title:Ljava/lang/String;

    iget-object p1, p1, Laurabuyfix/ReportData$SongAgg;->artist:Ljava/lang/String;

    invoke-static {v1, p0, p1}, Laurabuyfix/ReportData;->cleanLrcToPlain(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 545
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x4

    if-lt p1, v1, :cond_3

    move-object v0, p0

    :catchall_0
    :cond_3
    :goto_0
    return-object v0
.end method

.method private static fetchSingerMid(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 7

    const-string v0, "?"

    if-nez p2, :cond_0

    return-object v0

    .line 423
    :cond_0
    invoke-static {p0, p2}, Laurabuyfix/ReportData;->resolveSongMid(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object p2

    .line 424
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 425
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://c.y.qq.com/v8/fcg-bin/fcg_play_single_song.fcg?songmid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&format=json"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 427
    :try_start_0
    invoke-static {p0, p2}, Laurabuyfix/ReportData;->httpGet(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 429
    :cond_2
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 430
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_3

    :cond_3
    const/4 p2, 0x0

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_0

    .line 431
    :cond_4
    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "singer"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_a

    .line 432
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_5

    goto :goto_3

    .line 433
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    move v1, p2

    .line 434
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0xa

    const-string v4, "mid"

    const-string v5, ""

    if-ge v1, v2, :cond_9

    .line 435
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    const-string v6, "name"

    .line 437
    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 438
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 439
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v3, :cond_8

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v6, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    :cond_7
    return-object v2

    :cond_8
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 441
    :cond_9
    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 442
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lt p1, v3, :cond_a

    move-object v0, p0

    :catchall_0
    :cond_a
    :goto_3
    return-object v0
.end method

.method public static formatDurationZh(J)Ljava/lang/String;
    .locals 4

    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 827
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u79d2"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 828
    :cond_0
    div-long/2addr p0, v0

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    .line 829
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u5206\u949f"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 830
    :cond_1
    div-long v2, p0, v0

    rem-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_2

    .line 831
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5c0f\u65f6"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 832
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u5c0f\u65f6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u5206"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getDict(Landroid/content/Context;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 653
    const-class v0, Laurabuyfix/ReportData;

    monitor-enter v0

    .line 654
    :try_start_0
    sget-object v1, Laurabuyfix/ReportData;->dictSet:Ljava/util/Set;

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 655
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 657
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "report_dict.txt"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 658
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 660
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 661
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 662
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_1

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 664
    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 666
    :catchall_0
    :try_start_2
    sput-object v1, Laurabuyfix/ReportData;->dictSet:Ljava/util/Set;

    .line 667
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception p0

    .line 668
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static getTokensForLyric(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 672
    sget-object v1, Laurabuyfix/ReportData;->memLyricTokens:Ljava/util/Map;

    monitor-enter v1

    .line 673
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-eqz v2, :cond_0

    .line 674
    monitor-exit v1

    return-object v2

    .line 675
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 676
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "\n"

    move-object/from16 v3, p2

    .line 677
    invoke-virtual {v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 678
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_f

    aget-object v6, v2, v5

    .line 679
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    move-object/from16 v15, p0

    goto/16 :goto_8

    :cond_1
    const-string v7, "[\\u4e00-\\u9fa5]{2,}"

    .line 680
    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 681
    :goto_1
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_9

    .line 682
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v8

    .line 683
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    move v11, v4

    :cond_2
    :goto_2
    if-ge v11, v10, :cond_8

    const/4 v12, 0x4

    :goto_3
    const/4 v13, 0x2

    if-lt v12, v13, :cond_7

    add-int v13, v11, v12

    if-gt v13, v10, :cond_5

    .line 688
    invoke-virtual {v8, v11, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v15, p0

    .line 689
    invoke-interface {v15, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_6

    .line 690
    invoke-static {v14}, Laurabuyfix/ReportData;->isBadWord(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 691
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-nez v11, :cond_3

    move v11, v9

    goto :goto_4

    .line 692
    :cond_3
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    add-int/2addr v11, v9

    :goto_4
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v1, v14, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    move v12, v9

    move v11, v13

    goto :goto_5

    :cond_5
    move-object/from16 v15, p0

    :cond_6
    add-int/lit8 v12, v12, -0x1

    goto :goto_3

    :cond_7
    move-object/from16 v15, p0

    move v12, v4

    :goto_5
    if-nez v12, :cond_2

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_8
    move-object/from16 v15, p0

    goto :goto_1

    :cond_9
    move-object/from16 v15, p0

    const-string v7, "[A-Za-z]+(?:\'[A-Za-z]+)?"

    .line 703
    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 704
    :cond_a
    :goto_6
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_e

    .line 705
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 706
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v10, 0x3

    if-ge v8, v10, :cond_b

    goto :goto_6

    :cond_b
    const-string v8, "\'"

    const-string v11, ""

    .line 707
    invoke-virtual {v7, v8, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    .line 708
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-lt v11, v10, :cond_a

    sget-object v10, Laurabuyfix/ReportData;->STOP_WORDS:Ljava/util/Set;

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_6

    .line 709
    :cond_c
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v7, :cond_d

    move v7, v9

    goto :goto_7

    .line 710
    :cond_d
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v9

    :goto_7
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_e
    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 713
    :cond_f
    sget-object v2, Laurabuyfix/ReportData;->memLyricTokens:Ljava/util/Map;

    monitor-enter v2

    :try_start_1
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 675
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private static httpGet(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/16 p0, 0xa28

    const/16 v0, 0x708

    const/4 v1, 0x0

    .line 584
    :try_start_0
    invoke-static {p1, v0, p0}, Laurabuyfix/Bridge;->httpGetPlain(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_0

    .line 585
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    return-object v2

    .line 588
    :cond_0
    :try_start_1
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 589
    :try_start_2
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 590
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string p0, "User-Agent"

    const-string v0, "Mozilla/5.0"

    .line 591
    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "Referer"

    const-string v0, "https://y.qq.com/"

    .line 592
    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0, p1}, Laurabuyfix/NetMeter;->wrapHttpStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object p0

    .line 594
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-direct {v1, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 597
    :goto_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 598
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 599
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_2

    .line 601
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-object p0

    :catchall_1
    move-object v1, p1

    :catchall_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-object v2
.end method

.method private static isBadWord(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_4

    .line 718
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 719
    :cond_0
    sget-object v1, Laurabuyfix/ReportData;->STOP_WORDS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    .line 720
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x7684

    if-eq v2, v4, :cond_4

    if-eq v3, v4, :cond_4

    const/16 v2, 0x4e0d    # 2.8E-41f

    if-eq v3, v2, :cond_4

    const/16 v2, 0x6ca1

    if-ne v3, v2, :cond_2

    goto :goto_0

    :cond_2
    const-string v2, ".*[^\\u4e00-\\u9fa5A-Za-z].*"

    .line 723
    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "^[0-9]+$"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v0
.end method

.method private static isCreditLine(Ljava/lang/String;)Z
    .locals 4

    .line 570
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    :cond_0
    const-string v0, "(?i)^(lyrics|music|composed|written|produced|arranged|mixing|mastering|recording|vocals|guitar|bass|drums|keys|piano)\\s+(by|:).*"

    .line 571
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const v0, 0xff1a

    .line 572
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    const/16 v0, 0x3a

    .line 573
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :cond_2
    if-lez v0, :cond_3

    const/16 v3, 0xe

    if-gt v0, v3, :cond_3

    .line 575
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".*(\u8bcd|\u66f2|\u7f16\u66f2|\u6df7\u97f3|\u6bcd\u5e26|\u5f55\u97f3|\u5236\u4f5c|\u76d1\u5236|\u51fa\u54c1|\u53d1\u884c|\u4f01\u5212|\u7edf\u7b79|\u5ba3\u53d1|\u5409\u4ed6|\u8d1d\u65af|\u9f13|\u952e\u76d8|\u94a2\u7434|\u5f26\u4e50|\u7ba1\u4e50|\u548c\u58f0|\u5408\u58f0|\u4f34\u5531|\u914d\u5531|\u5668\u4e50|\u4e50\u624b|\u97f3\u9891|\u5de5\u7a0b|\u7248\u6743|OP|SP).*"

    .line 577
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v1

    :cond_3
    return v2
.end method

.method public static loadRecords(Landroid/content/Context;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$Rec;",
            ">;"
        }
    .end annotation

    .line 127
    sget-object v0, Laurabuyfix/ReportData;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 128
    :try_start_0
    sget-object v1, Laurabuyfix/ReportData;->cachedRecs:Ljava/util/List;

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 129
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 132
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "listening-profile-log.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v1}, Laurabuyfix/ReportData;->readLogFile(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 133
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "netease-listen-log.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v1}, Laurabuyfix/ReportData;->readLogFile(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 134
    new-instance p0, Laurabuyfix/ReportData$1;

    invoke-direct {p0}, Laurabuyfix/ReportData$1;-><init>()V

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 137
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 138
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 139
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/ReportData$Rec;

    .line 140
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v3, Laurabuyfix/ReportData$Rec;->title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u0001"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 141
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_1

    .line 142
    iget-wide v6, v3, Laurabuyfix/ReportData$Rec;->ts:J

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v6, v8

    const-wide/32 v8, 0x493e0

    cmp-long v5, v6, v8

    if-gez v5, :cond_1

    goto :goto_0

    .line 143
    :cond_1
    iget-wide v5, v3, Laurabuyfix/ReportData$Rec;->ts:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 146
    :cond_2
    sput-object p0, Laurabuyfix/ReportData;->cachedRecs:Ljava/util/List;

    .line 147
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 148
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static mapGenreId(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xc

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const-string p0, "?"

    return-object p0

    :pswitch_0
    const-string p0, "\u4e61\u6751"

    return-object p0

    :pswitch_1
    const-string p0, "\u7235\u58eb"

    return-object p0

    :pswitch_2
    const-string p0, "\u53e4\u5178"

    return-object p0

    :pswitch_3
    const-string p0, "R&B"

    return-object p0

    :pswitch_4
    const-string p0, "\u8bf4\u5531"

    return-object p0

    :pswitch_5
    const-string p0, "\u7535\u5b50"

    return-object p0

    :pswitch_6
    const-string p0, "\u6c11\u8c23"

    return-object p0

    :pswitch_7
    const-string p0, "\u6447\u6eda"

    return-object p0

    :pswitch_8
    const-string p0, "\u6d41\u884c"

    return-object p0

    :cond_0
    const-string p0, "\u91d1\u5c5e"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static normalizeGenre(Ljava/lang/String;)Ljava/lang/String;
    .locals 36

    .line 792
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 793
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chinese pop"

    const-string v3, "\u534e\u8bed\u6d41\u884c"

    .line 794
    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v2, "mandopop"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "cantopop"

    const-string v3, "\u7ca4\u8bed\u6d41\u884c"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v6

    const-string v2, "pop"

    const-string v3, "\u6d41\u884c"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v7

    const-string v2, "rock"

    const-string v3, "\u6447\u6eda"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v8

    const-string v2, "hip-hop"

    const-string v3, "\u8bf4\u5531"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v9

    const-string v2, "hip hop"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v10

    const-string v2, "rap"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v11

    const-string v2, "electronic"

    const-string v3, "\u7535\u5b50"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v12

    const-string v2, "edm"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v13

    const-string v2, "dance"

    const-string v3, "\u821e\u66f2"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v14

    const-string v2, "r&b"

    const-string v3, "R&B"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v15

    const-string v2, "soul"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v16

    const-string v2, "folk"

    const-string v3, "\u6c11\u8c23"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v17

    const-string v2, "country"

    const-string v3, "\u4e61\u6751"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v18

    const-string v2, "jazz"

    const-string v3, "\u7235\u58eb"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v19

    const-string v2, "classical"

    const-string v3, "\u53e4\u5178"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v20

    const-string v2, "alternative"

    const-string v3, "\u72ec\u7acb/\u53e6\u7c7b"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v21

    const-string v2, "indie"

    const-string v3, "\u72ec\u7acb\u97f3\u4e50"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v22

    const-string v2, "metal"

    const-string v3, "\u91d1\u5c5e"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v23

    const-string v2, "punk"

    const-string v3, "\u670b\u514b"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v24

    const-string v2, "blues"

    const-string v3, "\u5e03\u9c81\u65af"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v25

    const-string v2, "soundtrack"

    const-string v3, "\u5f71\u89c6\u539f\u58f0"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v26

    const-string v2, "latin"

    const-string v3, "\u62c9\u4e01"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v27

    const-string v2, "reggae"

    const-string v3, "\u96f7\u9b3c"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v28

    const-string v2, "funk"

    const-string v3, "\u653e\u514b"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v29

    const-string v2, "ambient"

    const-string v3, "\u6c1b\u56f4\u97f3\u4e50"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v30

    const-string v2, "new age"

    const-string v3, "\u65b0\u4e16\u7eaa"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v31

    const-string v2, "instrumental"

    const-string v3, "\u7eaf\u97f3\u4e50"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v32

    const-string v2, "world"

    const-string v3, "\u4e16\u754c\u97f3\u4e50"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v33

    const-string v2, "anime"

    const-string v3, "\u52a8\u6f2b"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v34

    const-string v2, "acg"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array/range {v4 .. v35}, [[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x20

    if-ge v4, v5, :cond_2

    .line 804
    aget-object v5, v2, v4

    aget-object v6, v5, v3

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v0, 0x1

    aget-object v0, v5, v0

    return-object v0

    :cond_2
    const-string v1, "[,\uff0c\u3001;\uff1b]"

    .line 805
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 806
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0xa

    if-gt v2, v4, :cond_3

    return-object v1

    .line 807
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v1, v4, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method public static rangeLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u4eca\u5929"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\u8fd17\u5929"

    return-object p0

    :cond_1
    const-string p0, "\u4eca\u5e74"

    return-object p0
.end method

.method private static readFileString(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 179
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 180
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 183
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 184
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 185
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private static readGenreCache(Landroid/content/Context;Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$SongAgg;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 362
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "aurareport_genre"

    const/4 v2, 0x0

    .line 363
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 364
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/ReportData$SongAgg;

    .line 365
    invoke-virtual {v1}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v1

    .line 366
    sget-object v2, Laurabuyfix/ReportData;->memGenres:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_0

    .line 367
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static readLogFile(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportData$Rec;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_7

    .line 152
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 153
    :cond_0
    invoke-static {p0}, Laurabuyfix/ReportData;->readFileString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 156
    :cond_1
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    move v1, p0

    .line 157
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 158
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_2

    goto/16 :goto_1

    :cond_2
    const-string v3, "title"

    const-string v4, ""

    .line 160
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v5, "timestampMs"

    const-wide/16 v6, 0x0

    .line 161
    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 162
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_6

    cmp-long v5, v8, v6

    if-gtz v5, :cond_3

    goto :goto_1

    .line 163
    :cond_3
    new-instance v5, Laurabuyfix/ReportData$Rec;

    invoke-direct {v5}, Laurabuyfix/ReportData$Rec;-><init>()V

    .line 164
    iput-object v3, v5, Laurabuyfix/ReportData$Rec;->title:Ljava/lang/String;

    const-string v3, "artist"

    .line 165
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    .line 166
    iget-object v3, v5, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "\u672a\u77e5\u6b4c\u624b"

    iput-object v3, v5, Laurabuyfix/ReportData$Rec;->artist:Ljava/lang/String;

    :cond_4
    const-string v3, "artwork"

    .line 167
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/ReportData$Rec;->artwork:Ljava/lang/String;

    const-string v3, "playedSec"

    .line 168
    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v5, Laurabuyfix/ReportData$Rec;->playedSec:I

    const-string v3, "durationSec"

    .line 169
    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v5, Laurabuyfix/ReportData$Rec;->durationSec:I

    .line 170
    iput-wide v8, v5, Laurabuyfix/ReportData$Rec;->ts:J

    const-string v3, "songKey"

    .line 171
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/ReportData$Rec;->songKey:Ljava/lang/String;

    .line 172
    iget-object v3, v5, Laurabuyfix/ReportData$Rec;->songKey:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "songId"

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, Laurabuyfix/ReportData$Rec;->songKey:Ljava/lang/String;

    .line 173
    :cond_5
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :catchall_0
    :cond_7
    :goto_2
    return-void
.end method

.method public static refreshRecords()V
    .locals 2

    .line 101
    sget-object v0, Laurabuyfix/ReportData;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Laurabuyfix/ReportData;->cachedRecs:Ljava/util/List;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static resolveSongMid(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;
    .locals 5

    .line 476
    invoke-virtual {p1}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v0

    .line 477
    sget-object v1, Laurabuyfix/ReportData;->memSongMid:Ljava/util/Map;

    monitor-enter v1

    .line 478
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 479
    monitor-exit v1

    return-object v2

    .line 480
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v1, "aurareport_song_mid"

    const/4 v2, 0x0

    .line 481
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v1, 0x0

    .line 482
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    const-string v1, ""

    .line 485
    iget-object v2, p1, Laurabuyfix/ReportData$SongAgg;->songKey:Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, ""

    goto :goto_0

    :cond_2
    iget-object v2, p1, Laurabuyfix/ReportData$SongAgg;->songKey:Ljava/lang/String;

    :goto_0
    const-string v3, ".*[A-Za-z0-9]{14}.*"

    .line 486
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, ".*\\d{14,}.*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "[A-Za-z0-9]{14}"

    .line 487
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 488
    :cond_3
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\d{14}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    move-object v1, v3

    .line 490
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    iget-object v1, p1, Laurabuyfix/ReportData$SongAgg;->title:Ljava/lang/String;

    iget-object p1, p1, Laurabuyfix/ReportData$SongAgg;->artist:Ljava/lang/String;

    invoke-static {v1, p1}, Laurabuyfix/ReportData;->searchMid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 491
    :cond_5
    :try_start_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 492
    :catchall_0
    sget-object p0, Laurabuyfix/ReportData;->memSongMid:Ljava/util/Map;

    monitor-enter p0

    :try_start_2
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :catchall_2
    move-exception p0

    .line 480
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method

.method private static scheduleNotify()V
    .locals 4

    .line 357
    sget-object v0, Laurabuyfix/ReportData;->mainHandler:Landroid/os/Handler;

    sget-object v1, Laurabuyfix/ReportData;->notifyTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x258

    .line 358
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static searchMid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "UTF-8"

    const-string v1, ""

    const-string v2, "https://c.y.qq.com/splcloud/fcgi-bin/smartbox_new.fcg?format=json&key="

    .line 607
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    move-object v4, v1

    goto :goto_0

    :cond_0
    move-object v4, p1

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 608
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v3, 0x0

    .line 611
    :try_start_1
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v4, 0x5dc

    .line 612
    :try_start_2
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x708

    .line 613
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0"

    .line 614
    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Referer"

    const-string v5, "https://y.qq.com/"

    .line 615
    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6, v2}, Laurabuyfix/NetMeter;->wrapHttpStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 619
    :goto_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 620
    :cond_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 621
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "data"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    move-object v0, v3

    goto :goto_2

    :cond_2
    const-string v4, "song"

    .line 622
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_2
    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    const-string v3, "itemlist"

    .line 623
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    :goto_3
    if-eqz v3, :cond_10

    .line 625
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_4

    move-object p1, v1

    goto :goto_4

    .line 626
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    :goto_4
    const/4 v0, 0x0

    move v4, v0

    .line 627
    :goto_5
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v6, "name"

    const-string v7, "mid"

    if-ge v4, v5, :cond_a

    .line 628
    :try_start_3
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_6

    .line 630
    :cond_5
    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 631
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_6

    goto :goto_6

    .line 632
    :cond_6
    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v8, "singer"

    .line 633
    invoke-virtual {v5, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 634
    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v5, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v5, :cond_9

    :cond_7
    if-eqz v2, :cond_8

    .line 645
    :try_start_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_8
    return-object v7

    :cond_9
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_a
    move p1, v0

    .line 636
    :goto_7
    :try_start_5
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge p1, v4, :cond_e

    .line 637
    invoke-virtual {v3, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_b

    goto :goto_8

    .line 639
    :cond_b
    invoke-virtual {v4, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 640
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_d

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v4, :cond_d

    if-eqz v2, :cond_c

    .line 645
    :try_start_6
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_c
    return-object v5

    :cond_d
    :goto_8
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    .line 642
    :cond_e
    :try_start_7
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 643
    invoke-virtual {p0, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v2, :cond_f

    .line 645
    :try_start_8
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_f
    return-object p0

    :cond_10
    if-eqz v2, :cond_12

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_a

    :catchall_0
    move-exception p0

    move-object v3, v2

    goto :goto_9

    :catchall_1
    move-exception p0

    :goto_9
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_11
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    :cond_12
    :goto_a
    return-object v1
.end method

.method public static setListener(Laurabuyfix/ReportData$DataUpdated;)V
    .locals 1

    .line 353
    sput-object p0, Laurabuyfix/ReportData;->listener:Laurabuyfix/ReportData$DataUpdated;

    if-nez p0, :cond_0

    .line 354
    sget-object p0, Laurabuyfix/ReportData;->mainHandler:Landroid/os/Handler;

    sget-object v0, Laurabuyfix/ReportData;->notifyTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V

    return-void
.end method

.method public static singerAvatarUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://y.qq.com/music/photo_new/T001R300x300M000"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".jpg"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static startArtistFetch(Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Laurabuyfix/ReportData$SongAgg;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 398
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 399
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 400
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/ReportData$SongAgg;

    .line 401
    sget-object v4, Laurabuyfix/ReportData;->inflightArtist:Ljava/util/Set;

    monitor-enter v4

    .line 402
    :try_start_0
    sget-object v5, Laurabuyfix/ReportData;->memArtistMid:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_0
    const-string v5, "aurareport_artist_mid"

    .line 403
    invoke-virtual {p0, v5, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v5, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    if-nez v5, :cond_2

    .line 404
    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 405
    :cond_1
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 406
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 407
    sget-object v4, Laurabuyfix/ReportData;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Laurabuyfix/ReportData$7;

    invoke-direct {v5, p0, v2, v3}, Laurabuyfix/ReportData$7;-><init>(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 404
    :cond_2
    :goto_2
    :try_start_1
    monitor-exit v4

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 406
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_3
    return-void
.end method

.method private static startGenreFetch(Landroid/content/Context;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$SongAgg;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 373
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 374
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ReportData$SongAgg;

    .line 375
    invoke-virtual {v2}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v3

    .line 376
    sget-object v4, Laurabuyfix/ReportData;->inflightGenre:Ljava/util/Set;

    monitor-enter v4

    .line 377
    :try_start_0
    sget-object v5, Laurabuyfix/ReportData;->memGenres:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_0
    const-string v5, "aurareport_genre"

    .line 378
    invoke-virtual {p0, v5, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v5, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    if-nez v5, :cond_2

    .line 379
    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 380
    :cond_1
    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 381
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    sget-object v4, Laurabuyfix/ReportData;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Laurabuyfix/ReportData$6;

    invoke-direct {v5, p0, v2, v3}, Laurabuyfix/ReportData$6;-><init>(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 379
    :cond_2
    :goto_2
    :try_start_1
    monitor-exit v4

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 381
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_3
    return-void
.end method

.method private static startLyricFetch(Landroid/content/Context;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Laurabuyfix/ReportData$SongAgg;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 447
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 448
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/ReportData$SongAgg;

    .line 449
    invoke-virtual {v2}, Laurabuyfix/ReportData$SongAgg;->key()Ljava/lang/String;

    move-result-object v3

    .line 450
    sget-object v4, Laurabuyfix/ReportData;->inflightLyric:Ljava/util/Set;

    monitor-enter v4

    .line 451
    :try_start_0
    sget-object v5, Laurabuyfix/ReportData;->memLyrics:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_0
    const-string v5, "aurareport_lyrics"

    .line 452
    invoke-virtual {p0, v5, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v5, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    if-nez v5, :cond_2

    .line 453
    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 454
    :cond_1
    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 455
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 456
    sget-object v4, Laurabuyfix/ReportData;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Laurabuyfix/ReportData$8;

    invoke-direct {v5, p0, v2, v3}, Laurabuyfix/ReportData$8;-><init>(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_3

    .line 453
    :cond_2
    :goto_2
    :try_start_1
    monitor-exit v4

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 455
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_3
    return-void
.end method
