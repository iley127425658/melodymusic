.class public final Laurabuyfix/HomeRecSkeleton;
.super Ljava/lang/Object;
.source "HomeRecSkeleton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/HomeRecSkeleton$SkeletonView;
    }
.end annotation


# static fields
.field private static final GROUP_KEY:I = 0x46f10031

.field private static volatile mToArgb:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 23
    invoke-static {p0}, Laurabuyfix/HomeRecSkeleton;->renderInner(Ljava/lang/Object;)V

    return-void
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 31
    :cond_0
    :try_start_0
    new-instance v0, Laurabuyfix/HomeRecSkeleton$1;

    invoke-direct {v0, p0}, Laurabuyfix/HomeRecSkeleton$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x46f10031

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static renderInner(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    invoke-static {v0}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object v0

    .line 41
    invoke-static {p0}, Laurabuyfix/HomeRecSkeleton;->themeTint(Ljava/lang/Object;)I

    move-result v1

    .line 42
    new-instance v2, Laurabuyfix/HomeRecSkeleton$2;

    invoke-direct {v2, v1}, Laurabuyfix/HomeRecSkeleton$2;-><init>(I)V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 48
    new-instance v2, Laurabuyfix/HomeRecSkeleton$3;

    invoke-direct {v2}, Laurabuyfix/HomeRecSkeleton$3;-><init>()V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 51
    invoke-static {v1, v0, v2, p0, v3}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

.method private static themeTint(Ljava/lang/Object;)I
    .locals 8

    :try_start_0
    const-string v0, "yz0"

    .line 59
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 60
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "k"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "so5"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 62
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "y"

    new-array v3, v7, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v7, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 63
    sget-object p0, Laurabuyfix/HomeRecSkeleton;->mToArgb:Ljava/lang/reflect/Method;

    if-nez p0, :cond_0

    const-string p0, "v45"

    invoke-static {p0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "a0"

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v7

    invoke-virtual {p0, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/HomeRecSkeleton;->mToArgb:Ljava/lang/reflect/Method;

    .line 64
    :cond_0
    sget-object p0, Laurabuyfix/HomeRecSkeleton;->mToArgb:Ljava/lang/reflect/Method;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v7

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_1
    const p0, -0xdfdbd4

    return p0
.end method
