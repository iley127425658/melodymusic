.class public final Laurabuyfix/TabKeep;
.super Ljava/lang/Object;
.source "TabKeep.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "AuraTabKeep"

.field private static sLastSaved:I

.field private static sRestored:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/TabKeep;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 17
    sput-boolean v0, Laurabuyfix/TabKeep;->sRestored:Z

    const/4 v0, -0x1

    .line 18
    sput v0, Laurabuyfix/TabKeep;->sLastSaved:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onTabState(Ljava/lang/Object;)V
    .locals 3

    .line 25
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraUiKit;->dismissHomeLoading()V

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "h"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 27
    invoke-static {p0, v0, v2}, Laurabuyfix/CRef;->flexInvoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 28
    instance-of v0, p0, Ljava/lang/Number;

    if-nez v0, :cond_1

    return-void

    .line 29
    :cond_1
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 30
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const-string v2, "aura_tab_keep"

    .line 32
    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 33
    sget-boolean v1, Laurabuyfix/TabKeep;->sRestored:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "tab"

    if-nez v1, :cond_3

    const/4 v1, 0x1

    .line 34
    :try_start_1
    sput-boolean v1, Laurabuyfix/TabKeep;->sRestored:Z

    .line 38
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 39
    sput p0, Laurabuyfix/TabKeep;->sLastSaved:I

    return-void

    .line 42
    :cond_3
    sget v1, Laurabuyfix/TabKeep;->sLastSaved:I

    if-eq p0, v1, :cond_4

    .line 43
    sput p0, Laurabuyfix/TabKeep;->sLastSaved:I

    .line 44
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "AuraTabKeep"

    const-string v1, "onTabState err"

    .line 47
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_0
    return-void
.end method
