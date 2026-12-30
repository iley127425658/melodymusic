.class public final Laurabuyfix/HbRowFx;
.super Ljava/lang/Object;
.source "HbRowFx.java"


# static fields
.field private static final DEPTH:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Laurabuyfix/HbRowFx;->DEPTH:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static enter()V
    .locals 4

    .line 20
    sget-object v0, Laurabuyfix/HbRowFx;->DEPTH:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 21
    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 22
    new-array v1, v2, [I

    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 25
    :cond_0
    const/4 v0, 0x0

    aget v3, v1, v0

    add-int/2addr v3, v2

    aput v3, v1, v0

    .line 26
    return-void
.end method

.method public static exit()V
    .locals 3

    .line 29
    sget-object v0, Laurabuyfix/HbRowFx;->DEPTH:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 30
    if-eqz v0, :cond_0

    const/4 v1, 0x0

    aget v2, v0, v1

    if-lez v2, :cond_0

    .line 31
    add-int/lit8 v2, v2, -0x1

    aput v2, v0, v1

    .line 33
    :cond_0
    return-void
.end method

.method public static suppressing()Z
    .locals 2

    .line 36
    sget-object v0, Laurabuyfix/HbRowFx;->DEPTH:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 37
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    aget v0, v0, v1

    if-lez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
