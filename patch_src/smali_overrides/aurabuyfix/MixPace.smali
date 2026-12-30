.class public final Laurabuyfix/MixPace;
.super Ljava/lang/Object;
.source "MixPace.java"


# static fields
.field private static volatile armedField:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static refine(JLjava/lang/Object;)J
    .locals 5

    .line 13
    const-wide/16 v0, 0x14

    cmp-long v2, p0, v0

    if-lez v2, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 17
    :cond_0
    :try_start_0
    sget-object v2, Laurabuyfix/MixPace;->armedField:Ljava/lang/reflect/Field;

    .line 18
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_2

    .line 19
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "B"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 20
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 21
    sput-object v2, Laurabuyfix/MixPace;->armedField:Ljava/lang/reflect/Field;

    .line 23
    :cond_2
    invoke-virtual {v2, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_3

    .line 24
    return-wide v0

    .line 27
    :cond_3
    goto :goto_0

    .line 26
    :catchall_0
    move-exception p2

    .line 28
    :goto_0
    return-wide p0

    .line 14
    :cond_4
    :goto_1
    return-wide p0
.end method
