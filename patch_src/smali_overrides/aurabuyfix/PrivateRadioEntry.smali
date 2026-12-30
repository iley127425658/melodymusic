.class public final Laurabuyfix/PrivateRadioEntry;
.super Ljava/lang/Object;
.source "PrivateRadioEntry.java"


# static fields
.field private static final GROUP_KEY:I = 0x5b7a1001


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 7
    invoke-static {}, Laurabuyfix/PrivateRadioEntry;->unitSafe()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static render(Ljava/lang/Object;Z)V
    .locals 1

    .line 13
    if-nez p0, :cond_0

    return-void

    .line 15
    :cond_0
    :try_start_0
    new-instance v0, Laurabuyfix/PrivateRadioEntry$1;

    invoke-direct {v0, p1, p0}, Laurabuyfix/PrivateRadioEntry$1;-><init>(ZLjava/lang/Object;)V

    const p1, 0x5b7a1001

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 43
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 44
    return-void
.end method

.method public static renderForItem(Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 0

    .line 48
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadioEntry;->render(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 49
    :goto_0
    :try_start_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static unitSafe()Ljava/lang/Object;
    .locals 1

    .line 53
    :try_start_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method
