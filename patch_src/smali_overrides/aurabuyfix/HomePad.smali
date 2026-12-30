.class public final Laurabuyfix/HomePad;
.super Ljava/lang/Object;
.source "HomePad.java"


# static fields
.field private static final F0:Ljava/lang/Float;

.field private static final F16:Ljava/lang/Float;

.field private static final I2:Ljava/lang/Integer;

.field private static sB0Method:Ljava/lang/reflect/Method;

.field private static sSecCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sZeroCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sZeroCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sZeroFB:Ljava/lang/reflect/Field;

.field private static volatile sZeroFD:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x41800000    # 16.0f

    .line 11
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Laurabuyfix/HomePad;->F16:Ljava/lang/Float;

    const/4 v0, 0x0

    .line 12
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Laurabuyfix/HomePad;->F0:Ljava/lang/Float;

    const/4 v0, 0x2

    .line 13
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Laurabuyfix/HomePad;->I2:Ljava/lang/Integer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static b0Method()Ljava/lang/reflect/Method;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    sget-object v0, Laurabuyfix/HomePad;->sB0Method:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 25
    const-string v0, "ql7"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 26
    const-string v1, "kf4"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 27
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b0"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 28
    sput-object v0, Laurabuyfix/HomePad;->sB0Method:Ljava/lang/reflect/Method;

    :cond_0
    return-object v0
.end method

.method public static bannerRowMod(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 38
    :try_start_0
    invoke-static {}, Laurabuyfix/HomePad;->b0Method()Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Laurabuyfix/HomePad;->F16:Ljava/lang/Float;

    sget-object v2, Laurabuyfix/HomePad;->F0:Ljava/lang/Float;

    sget-object v3, Laurabuyfix/HomePad;->I2:Ljava/lang/Integer;

    filled-new-array {p0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public static padMod(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 61
    :try_start_0
    invoke-static {}, Laurabuyfix/HomePad;->b0Method()Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Laurabuyfix/HomePad;->F16:Ljava/lang/Float;

    sget-object v2, Laurabuyfix/HomePad;->F0:Ljava/lang/Float;

    sget-object v3, Laurabuyfix/HomePad;->I2:Ljava/lang/Integer;

    filled-new-array {p0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public static section()Ljava/lang/Object;
    .locals 5

    .line 46
    :try_start_0
    sget-object v0, Laurabuyfix/HomePad;->sSecCtor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_0

    .line 48
    const-string v0, "i35"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 49
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 50
    sput-object v0, Laurabuyfix/HomePad;->sSecCtor:Ljava/lang/reflect/Constructor;

    .line 52
    :cond_0
    sget-object v1, Laurabuyfix/HomePad;->F16:Ljava/lang/Float;

    sget-object v2, Laurabuyfix/HomePad;->F0:Ljava/lang/Float;

    filled-new-array {v1, v2, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static zeroHoriz(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 73
    sget-object v1, Laurabuyfix/HomePad;->sZeroCtor:Ljava/lang/reflect/Constructor;

    .line 74
    sget-object v2, Laurabuyfix/HomePad;->sZeroFB:Ljava/lang/reflect/Field;

    .line 75
    sget-object v3, Laurabuyfix/HomePad;->sZeroFD:Ljava/lang/reflect/Field;

    .line 76
    sget-object v4, Laurabuyfix/HomePad;->sZeroCls:Ljava/lang/Class;

    if-ne v4, v0, :cond_1

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    if-nez v3, :cond_2

    .line 77
    :cond_1
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 78
    const-string v2, "b"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 79
    const-string v3, "d"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 80
    sput-object v2, Laurabuyfix/HomePad;->sZeroFB:Ljava/lang/reflect/Field;

    .line 81
    sput-object v3, Laurabuyfix/HomePad;->sZeroFD:Ljava/lang/reflect/Field;

    .line 82
    sput-object v1, Laurabuyfix/HomePad;->sZeroCtor:Ljava/lang/reflect/Constructor;

    .line 83
    sput-object v0, Laurabuyfix/HomePad;->sZeroCls:Ljava/lang/Class;

    .line 85
    :cond_2
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    .line 86
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    .line 87
    sget-object v3, Laurabuyfix/HomePad;->F0:Ljava/lang/Float;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v3, v0, v3, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 88
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method
