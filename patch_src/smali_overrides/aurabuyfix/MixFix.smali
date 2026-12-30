.class public final Laurabuyfix/MixFix;
.super Ljava/lang/Object;
.source "MixFix.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/MixFix$RetryState;
    }
.end annotation


# static fields
.field private static final RETRY_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Laurabuyfix/MixFix$RetryState;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "AuraMixFix"

.field private static final UI_HANDLER:Landroid/os/Handler;

.field private static volatile inited:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MixFix;->RETRY_MAP:Ljava/util/Map;

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/MixFix;->UI_HANDLER:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 33
    sput-boolean v0, Laurabuyfix/MixFix;->inited:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/view/View;)V
    .locals 0

    .line 22
    invoke-static {p0}, Laurabuyfix/MixFix;->guardWebViews(Landroid/view/View;)V

    return-void
.end method

.method private static guardWebViews(Landroid/view/View;)V
    .locals 4

    const-string v0, "set WebView software layer to prevent Vulkan drawVk crash: "

    if-nez p0, :cond_0

    return-void

    .line 158
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 159
    instance-of v2, p0, Landroid/webkit/WebView;

    if-nez v2, :cond_1

    const-string v2, "WebView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 160
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayerType()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v2, 0x0

    .line 161
    invoke-virtual {p0, v3, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    const-string v2, "AuraMixFix"

    .line 162
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 166
    check-cast p0, Landroid/view/ViewGroup;

    .line 167
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 169
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/MixFix;->guardWebViews(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return-void
.end method

.method private static migrateMixPrefs(Landroid/content/Context;)V
    .locals 4

    const-string v0, "transition_enabled_v2"

    const-string v1, "test54_mix_enabled_once"

    :try_start_0
    const-string v2, "aura.mix.v1"

    const/4 v3, 0x0

    .line 143
    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 144
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 145
    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 146
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 147
    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 149
    :cond_0
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p0, "AuraMixFix"

    const-string v0, "migrated aura.mix.v1 transition_enabled_v2 -> true"

    .line 150
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static onMainResume(Landroid/app/Activity;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 121
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 122
    invoke-static {v0}, Laurabuyfix/MixFix;->migrateMixPrefs(Landroid/content/Context;)V

    .line 123
    invoke-static {v0}, Laurabuyfix/SingFix;->initContext(Landroid/content/Context;)V

    .line 124
    invoke-static {}, Laurabuyfix/DiagCenter;->noteProcessStart()V

    .line 125
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 126
    sget-object p0, Laurabuyfix/MixFix;->UI_HANDLER:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/MixFix$1;

    invoke-direct {v1, v0}, Laurabuyfix/MixFix$1;-><init>(Ljava/lang/ref/WeakReference;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 132
    new-instance v1, Laurabuyfix/MixFix$2;

    invoke-direct {v1, v0}, Laurabuyfix/MixFix$2;-><init>(Ljava/lang/ref/WeakReference;)V

    const-wide/16 v2, 0x708

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static retryRemoteRead(Ljava/lang/Object;J)Z
    .locals 11

    const-string v0, "retry remote read error at pos="

    const-string v1, "remote read retry limit reached at pos="

    const/4 v2, 0x0

    if-nez p0, :cond_0

    return v2

    .line 90
    :cond_0
    :try_start_0
    sget-object v3, Laurabuyfix/MixFix;->RETRY_MAP:Ljava/util/Map;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 91
    :try_start_1
    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/MixFix$RetryState;

    if-nez v4, :cond_2

    .line 93
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    const/16 v5, 0x40

    if-le v4, v5, :cond_1

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 94
    :cond_1
    new-instance v4, Laurabuyfix/MixFix$RetryState;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Laurabuyfix/MixFix$RetryState;-><init>(Laurabuyfix/MixFix$1;)V

    .line 95
    invoke-interface {v3, p0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    :cond_2
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 99
    iget-wide v7, v4, Laurabuyfix/MixFix$RetryState;->lastPos:J

    cmp-long p0, v7, p1

    const/4 v3, 0x1

    if-nez p0, :cond_3

    iget-wide v7, v4, Laurabuyfix/MixFix$RetryState;->lastTime:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0x1388

    cmp-long p0, v7, v9

    if-gez p0, :cond_3

    .line 100
    iget p0, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    add-int/2addr p0, v3

    iput p0, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    goto :goto_0

    .line 102
    :cond_3
    iput-wide p1, v4, Laurabuyfix/MixFix$RetryState;->lastPos:J

    .line 103
    iput v3, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    .line 105
    :goto_0
    iput-wide v5, v4, Laurabuyfix/MixFix$RetryState;->lastTime:J

    .line 106
    iget p0, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    const/4 v5, 0x2

    if-le p0, v5, :cond_5

    .line 107
    iget p0, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_4

    const-string p0, "AuraMixFix"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    return v2

    .line 110
    :cond_5
    :try_start_3
    iget p0, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    int-to-long v5, p0

    const-wide/16 v7, 0x50

    mul-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catch_0
    :try_start_4
    const-string p0, "AuraMixFix"

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " attempt="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v4, Laurabuyfix/MixFix$RetryState;->attempts:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return v3

    :catchall_0
    move-exception p0

    .line 97
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    return v2
.end method

.method public static shouldRetryEarlyEof(Ljava/lang/Object;J)Z
    .locals 13

    const-string v0, "retry early EOF at pos="

    const-string v1, "early EOF retry limit reached at pos="

    const/4 v2, 0x0

    if-nez p0, :cond_0

    return v2

    .line 43
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "p"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 44
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-wide/16 v3, -0x1

    :goto_0
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_1

    const-wide/32 v5, 0x8000

    sub-long v5, v3, v5

    cmp-long v5, p1, v5

    if-ltz v5, :cond_1

    return v2

    .line 50
    :cond_1
    :try_start_1
    sget-object v5, Laurabuyfix/MixFix;->RETRY_MAP:Ljava/util/Map;

    monitor-enter v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 51
    :try_start_2
    invoke-interface {v5, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/MixFix$RetryState;

    if-nez v6, :cond_3

    .line 53
    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v6

    const/16 v7, 0x40

    if-le v6, v7, :cond_2

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 54
    :cond_2
    new-instance v6, Laurabuyfix/MixFix$RetryState;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Laurabuyfix/MixFix$RetryState;-><init>(Laurabuyfix/MixFix$1;)V

    .line 55
    invoke-interface {v5, p0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    :cond_3
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 58
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 59
    iget-wide v9, v6, Laurabuyfix/MixFix$RetryState;->lastPos:J

    cmp-long p0, v9, p1

    const/4 v5, 0x1

    if-nez p0, :cond_4

    iget-wide v9, v6, Laurabuyfix/MixFix$RetryState;->lastTime:J

    sub-long v9, v7, v9

    const-wide/16 v11, 0x7d0

    cmp-long p0, v9, v11

    if-gez p0, :cond_4

    .line 60
    iget p0, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    add-int/2addr p0, v5

    iput p0, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    goto :goto_1

    .line 62
    :cond_4
    iput-wide p1, v6, Laurabuyfix/MixFix$RetryState;->lastPos:J

    .line 63
    iput v5, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    .line 65
    :goto_1
    iput-wide v7, v6, Laurabuyfix/MixFix$RetryState;->lastTime:J

    .line 67
    iget p0, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    const/4 v7, 0x3

    if-le p0, v7, :cond_6

    .line 68
    iget p0, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_5

    const-string p0, "AuraMixFix"

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " totalP="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " -> normal EOF"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    return v2

    .line 74
    :cond_6
    :try_start_4
    iget p0, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    int-to-long v7, p0

    const-wide/16 v9, 0x3c

    mul-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catch_0
    :try_start_5
    const-string p0, "AuraMixFix"

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " totalP="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " attempt="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v6, Laurabuyfix/MixFix$RetryState;->attempts:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return v5

    :catchall_1
    move-exception p0

    .line 57
    :try_start_6
    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    return v2
.end method
