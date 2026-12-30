.class final Laurabuyfix/AuraProgress$AudioLevelHolder;
.super Ljava/lang/Object;
.source "AuraProgress.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraProgress;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AudioLevelHolder"
.end annotation


# static fields
.field static final mLevel:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 363
    invoke-static {}, Laurabuyfix/AuraProgress$AudioLevelHolder;->findLevel()Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraProgress$AudioLevelHolder;->mLevel:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static findLevel()Ljava/lang/reflect/Method;
    .registers 3

    const/4 v0, 0x0

    .line 366
    :try_start_1
    const-string v1, "aurabuyfix.AudioViz"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "levelNow"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_d

    :catchall_d
    return-object v0
.end method
