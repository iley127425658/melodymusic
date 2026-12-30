.class public final Laurabuyfix/SourceSwitchGuard;
.super Ljava/lang/Object;
.source "SourceSwitchGuard.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraSourceSwitch"

.field private static mDk2b:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 13

    const-string v1, "qq"

    const-string v2, "oq2"

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x0

    .line 20
    :try_start_0
    invoke-static {}, Laurabuyfix/ReportNav;->cancelPending()V

    if-eqz p1, :cond_0

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    const-string v10, "netease"

    .line 22
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    const-string v10, "kugou"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 23
    :cond_1
    invoke-static {v0}, Laurabuyfix/KugouSync;->setSource(Ljava/lang/String;)V

    .line 25
    :cond_2
    sget-object v0, Laurabuyfix/SourceSwitchGuard;->mDk2b:Ljava/lang/reflect/Method;

    if-nez v0, :cond_3

    const-string v0, "dk2"

    .line 26
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v10, "b"

    new-array v11, v8, [Ljava/lang/Class;

    const-string v12, "v50"

    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v7

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v6

    const-string v12, "i35"

    .line 27
    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v5

    const-string v12, "yd2"

    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v4

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v3

    .line 26
    invoke-virtual {v0, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/SourceSwitchGuard;->mDk2b:Ljava/lang/reflect/Method;

    .line 29
    :cond_3
    sget-object v0, Laurabuyfix/SourceSwitchGuard;->mDk2b:Ljava/lang/reflect/Method;

    new-array v10, v8, [Ljava/lang/Object;

    aput-object p0, v10, v7

    aput-object p1, v10, v6

    aput-object p2, v10, v5

    aput-object p3, v10, v4

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v3

    invoke-virtual {v0, v9, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v10, "AuraSourceSwitch"

    const-string v11, "source switch failed, recovering to QQ"

    .line 31
    invoke-static {v10, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    :try_start_1
    sget-object v0, Laurabuyfix/SourceSwitchGuard;->mDk2b:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_4

    .line 34
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "j"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    invoke-static {v1}, Laurabuyfix/KugouSync;->setSource(Ljava/lang/String;)V

    .line 36
    sget-object v1, Laurabuyfix/SourceSwitchGuard;->mDk2b:Ljava/lang/reflect/Method;

    new-array v2, v8, [Ljava/lang/Object;

    aput-object p0, v2, v7

    aput-object v0, v2, v6

    aput-object p2, v2, v5

    aput-object p3, v2, v4

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-virtual {v1, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_4
    :goto_1
    return-void
.end method
