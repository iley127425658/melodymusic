.class public Laurabuyfix/LoginRelayActivity;
.super Landroid/app/Activity;
.source "LoginRelayActivity.java"


# instance fields
.field private launched:Z

.field private provider:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 17
    const-string v0, "qq"

    iput-object v0, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Laurabuyfix/LoginRelayActivity;->launched:Z

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/LoginRelayActivity;)Ljava/lang/String;
    .locals 0

    .line 16
    iget-object p0, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    return-object p0
.end method

.method private launchOfficialLogin()V
    .locals 8

    .line 46
    :try_start_0
    const-string v0, "q14"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 49
    :goto_0
    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge v2, v3, :cond_1

    .line 50
    aget-object v3, v0, v2

    .line 51
    const-string v6, "A"

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_0

    const-class v6, Landroid/content/Context;

    .line 52
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v1

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 53
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v5

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_0

    .line 54
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x2

    aget-object v6, v6, v7

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_3

    .line 60
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 61
    iget-object v0, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    if-eqz v0, :cond_2

    const/16 v1, 0x3e9

    .line 63
    invoke-virtual {p0, v0, v1}, Laurabuyfix/LoginRelayActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_2

    .line 62
    :cond_2
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "login intent null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_3
    new-instance v0, Ljava/lang/NoSuchMethodException;

    const-string v1, "q14.A"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    :catchall_0
    :try_start_1
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u5b98\u65b9\u767b\u5f55\u9875"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 66
    :catchall_1
    invoke-virtual {p0}, Laurabuyfix/LoginRelayActivity;->finish()V

    :goto_2
    return-void
.end method

.method private saveCookie(Ljava/lang/String;)Z
    .locals 12

    .line 100
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 103
    :cond_0
    invoke-static {}, Laurabuyfix/PlayerMode;->vm()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 104
    const-string v4, "qq"

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    .line 106
    :try_start_0
    const-string v6, "v50"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 107
    iget-object v7, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "x0"

    goto :goto_0

    :cond_1
    const-string v7, "w0"

    .line 108
    :goto_0
    const-class v8, Ljava/lang/String;

    filled-new-array {v6, v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 109
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v6, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v5

    .line 115
    :catchall_0
    :cond_2
    :try_start_1
    iget-object v2, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "qqCookie"

    goto :goto_1

    :cond_3
    const-string v2, "cookie"

    .line 116
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "w"

    invoke-virtual {v6, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 117
    invoke-virtual {v6, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 119
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "e"

    const-class v9, Ljava/lang/String;

    const-class v10, Ljava/lang/String;

    filled-new-array {v9, v10}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 120
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v7, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    move v6, v1

    .line 124
    :goto_2
    array-length v7, v2

    if-ge v6, v7, :cond_9

    .line 125
    aget-object v7, v2, v6

    .line 126
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_8

    .line 127
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v8

    .line 128
    iget-object v9, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const-string v10, "N"

    if-eqz v9, :cond_6

    :try_start_2
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "P"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v9, :cond_6

    .line 129
    :cond_5
    :try_start_3
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v7, v0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    .line 130
    :cond_6
    :try_start_4
    const-string v9, "netease"

    iget-object v11, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v9, "T"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v8, :cond_8

    .line 131
    :cond_7
    :try_start_5
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v7, v0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    :cond_8
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 135
    :cond_9
    :try_start_6
    const-string p1, "aura.login_vault"

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 136
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v2, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "ex_qq"

    goto :goto_4

    :cond_a
    const-string v2, "ex_ne"

    :goto_4
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 138
    :try_start_7
    const-string p1, "aurabuyfix.LoginVault"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "captureNow"

    const-class v2, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v2, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object v1, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 139
    invoke-virtual {p1, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    return v5

    :catchall_3
    return v1
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 71
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    if-eqz p3, :cond_0

    .line 73
    :try_start_0
    const-string p1, "cookie"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 p3, -0x1

    if-ne p2, p3, :cond_3

    if-eqz p1, :cond_3

    .line 74
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    .line 75
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laurabuyfix/LoginRelayActivity;->saveCookie(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 77
    const-string p1, "netease"

    iget-object p2, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u7f51\u6613\u4e91\u97f3\u4e50\u767b\u5f55\u6210\u529f"

    goto :goto_1

    :cond_1
    const-string p1, "QQ \u97f3\u4e50\u767b\u5f55\u6210\u529f"

    :goto_1
    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    .line 78
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Laurabuyfix/LoginRelayActivity$1;

    invoke-direct {p2, p0}, Laurabuyfix/LoginRelayActivity$1;-><init>(Laurabuyfix/LoginRelayActivity;)V

    const-wide/16 v0, 0x9c4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 88
    :cond_2
    const-string p1, "\u767b\u5f55\u4fe1\u606f\u4fdd\u5b58\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    goto :goto_2

    .line 91
    :cond_3
    const-string p1, "\u672a\u5b8c\u6210\u767b\u5f55"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 94
    :catchall_0
    const-string p1, "\u767b\u5f55\u5904\u7406\u5f02\u5e38"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    .line 96
    :goto_2
    invoke-virtual {p0}, Laurabuyfix/LoginRelayActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x1

    .line 21
    invoke-virtual {p0, v0}, Laurabuyfix/LoginRelayActivity;->requestWindowFeature(I)Z

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v1, 0x0

    .line 24
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/LoginRelayActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    :catchall_0
    invoke-virtual {p0}, Laurabuyfix/LoginRelayActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 27
    const-string v3, "provider"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 28
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Laurabuyfix/LoginRelayActivity;->provider:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    .line 31
    const-string v2, "launched"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Laurabuyfix/LoginRelayActivity;->launched:Z

    .line 33
    :cond_1
    iget-boolean p1, p0, Laurabuyfix/LoginRelayActivity;->launched:Z

    if-nez p1, :cond_2

    .line 34
    iput-boolean v0, p0, Laurabuyfix/LoginRelayActivity;->launched:Z

    .line 35
    invoke-direct {p0}, Laurabuyfix/LoginRelayActivity;->launchOfficialLogin()V

    :cond_2
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 41
    const-string v0, "launched"

    iget-boolean v1, p0, Laurabuyfix/LoginRelayActivity;->launched:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
