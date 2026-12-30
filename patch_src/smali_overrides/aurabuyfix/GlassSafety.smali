.class public final Laurabuyfix/GlassSafety;
.super Ljava/lang/Object;
.source "GlassSafety.java"


# static fields
.field private static sBackdropField:Ljava/lang/reflect/Field;

.field private static sFieldTried:Z

.field private static sStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/GlassSafety;->sStarted:Z

    .line 26
    const/4 v1, 0x0

    sput-object v1, Laurabuyfix/GlassSafety;->sBackdropField:Ljava/lang/reflect/Field;

    .line 27
    sput-boolean v0, Laurabuyfix/GlassSafety;->sFieldTried:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 24
    invoke-static {}, Laurabuyfix/GlassSafety;->sanitizeAll()V

    return-void
.end method

.method private static backdropField()Ljava/lang/reflect/Field;
    .locals 3

    .line 58
    sget-boolean v0, Laurabuyfix/GlassSafety;->sFieldTried:Z

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/GlassSafety;->sBackdropField:Ljava/lang/reflect/Field;

    return-object v0

    .line 59
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Laurabuyfix/GlassSafety;->sFieldTried:Z

    .line 61
    :try_start_0
    const-string v1, "aurabuyfix.NativeGlassView"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 62
    const-string v2, "backdropSource"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 63
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 64
    sput-object v1, Laurabuyfix/GlassSafety;->sBackdropField:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v0

    .line 67
    :goto_0
    sget-object v0, Laurabuyfix/GlassSafety;->sBackdropField:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method private static clearIfAncestorBackdrop(Landroid/view/View;Ljava/lang/reflect/Field;)V
    .locals 1

    .line 131
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 132
    if-nez v0, :cond_0

    return-void

    .line 133
    :cond_0
    if-eq v0, p0, :cond_1

    invoke-static {v0, p0}, Laurabuyfix/GlassSafety;->isAncestor(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 134
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 136
    :try_start_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    goto :goto_0

    .line 137
    :catchall_0
    move-exception p0

    .line 141
    :cond_2
    :goto_0
    goto :goto_1

    .line 140
    :catchall_1
    move-exception p0

    .line 142
    :goto_1
    return-void
.end method

.method private static isAncestor(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    .line 145
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 146
    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 147
    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 148
    :cond_0
    instance-of v1, p1, Landroid/view/ViewParent;

    if-nez v1, :cond_1

    return v0

    .line 149
    :cond_1
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_0

    .line 151
    :cond_2
    return v0
.end method

.method private static isGlass(Landroid/view/View;)Z
    .locals 1

    .line 123
    :try_start_0
    const-string v0, "aurabuyfix.NativeGlassView"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 124
    :catchall_0
    move-exception p0

    .line 125
    const/4 p0, 0x0

    return p0
.end method

.method private static sanitizeAll()V
    .locals 9

    .line 71
    invoke-static {}, Laurabuyfix/GlassSafety;->backdropField()Ljava/lang/reflect/Field;

    move-result-object v0

    .line 72
    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 76
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "android.app.ActivityThread"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 77
    const-string v4, "currentActivityThread"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x0

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 78
    const-string v5, "mActivities"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 79
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 80
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 81
    instance-of v4, v3, Landroid/util/ArrayMap;

    if-eqz v4, :cond_3

    .line 82
    check-cast v3, Landroid/util/ArrayMap;

    .line 83
    move v4, v2

    :goto_0
    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v6

    if-ge v4, v6, :cond_3

    .line 84
    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    .line 85
    if-nez v6, :cond_1

    goto :goto_1

    .line 86
    :cond_1
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "activity"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 87
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 88
    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 89
    instance-of v7, v6, Landroid/app/Activity;

    if-eqz v7, :cond_2

    .line 90
    check-cast v6, Landroid/app/Activity;

    .line 91
    invoke-virtual {v6}, Landroid/app/Activity;->isFinishing()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v6}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 92
    invoke-virtual {v6}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    .line 93
    if-eqz v6, :cond_2

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 99
    :cond_3
    goto :goto_2

    .line 98
    :catchall_0
    move-exception v3

    .line 100
    :goto_2
    nop

    :goto_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 101
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-static {v3, v0}, Laurabuyfix/GlassSafety;->sanitizeTree(Landroid/view/View;Ljava/lang/reflect/Field;)V

    .line 100
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 103
    :cond_4
    return-void
.end method

.method private static sanitizeTree(Landroid/view/View;Ljava/lang/reflect/Field;)V
    .locals 3

    .line 106
    if-nez p0, :cond_0

    return-void

    .line 107
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 109
    :goto_0
    invoke-static {p0}, Laurabuyfix/GlassSafety;->isGlass(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 110
    invoke-static {p0, p1}, Laurabuyfix/GlassSafety;->clearIfAncestorBackdrop(Landroid/view/View;Ljava/lang/reflect/Field;)V

    .line 112
    :cond_2
    if-eqz v0, :cond_4

    .line 113
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    .line 114
    const/4 v1, 0x0

    :goto_1
    if-ge v1, p0, :cond_4

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 116
    if-eqz v2, :cond_3

    invoke-static {v2, p1}, Laurabuyfix/GlassSafety;->sanitizeTree(Landroid/view/View;Ljava/lang/reflect/Field;)V

    .line 114
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 119
    :cond_4
    return-void
.end method

.method public static schedule(Landroid/content/Context;)V
    .locals 3

    .line 34
    :try_start_0
    sget-boolean p0, Laurabuyfix/GlassSafety;->sStarted:Z

    if-eqz p0, :cond_0

    return-void

    .line 35
    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Laurabuyfix/GlassSafety;->sStarted:Z

    .line 36
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 37
    new-instance v0, Laurabuyfix/GlassSafety$1;

    invoke-direct {v0, p0}, Laurabuyfix/GlassSafety$1;-><init>(Landroid/os/Handler;)V

    const-wide/16 v1, 0x320

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    goto :goto_0

    .line 53
    :catchall_0
    move-exception p0

    .line 55
    :goto_0
    return-void
.end method
