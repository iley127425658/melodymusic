.class public final Laurabuyfix/NativeBackFx;
.super Ljava/lang/Object;
.source "NativeBackFx.java"


# static fields
.field private static mRegister:Ljava/lang/reflect/Method;

.field private static mUnregister:Ljava/lang/reflect/Method;

.field private static sDefaultCbObj:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 16
    invoke-static {p0, p1}, Laurabuyfix/NativeBackFx;->unregister(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(F)F
    .registers 1

    .line 16
    invoke-static {p0}, Laurabuyfix/NativeBackFx;->progressScaleFactor(F)F

    move-result p0

    return p0
.end method

.method public static attachDialogBack(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 18

    move-object/from16 v6, p1

    if-eqz p0, :cond_99

    if-eqz v6, :cond_99

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_e

    goto/16 :goto_99

    .line 43
    :cond_e
    :try_start_e
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    if-nez v7, :cond_15

    return-void

    .line 45
    :cond_15
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getOnBackInvokedDispatcher"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v7, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_27

    return-void

    .line 47
    :cond_27
    const-string v0, "android.window.OnBackInvokedCallback"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_e .. :try_end_2d} :catchall_99

    .line 49
    :try_start_2d
    const-string v1, "android.window.OnBackAnimationCallback"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_34

    goto :goto_35

    :catchall_34
    move-object v1, v2

    :goto_35
    if-eqz v1, :cond_3f

    .line 50
    :try_start_37
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_99

    const/16 v4, 0x22

    if-lt v3, v4, :cond_3f

    move-object v9, v1

    goto :goto_40

    :cond_3f
    move-object v9, v0

    .line 52
    :goto_40
    :try_start_40
    const-string v0, "android.window.OnBackInvokedDispatcher"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "PRIORITY_DEFAULT"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_50
    .catchall {:try_start_40 .. :try_end_50} :catchall_51

    goto :goto_54

    :catchall_51
    const v0, 0xf4240

    :goto_54
    move v10, v0

    const/4 v0, 0x1

    .line 55
    :try_start_56
    new-array v11, v0, [Z

    const/4 v12, 0x0

    aput-boolean v12, v11, v12

    .line 56
    new-array v13, v0, [F

    const/4 v1, 0x0

    aput v1, v13, v12

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    .line 59
    new-array v15, v0, [Ljava/lang/Object;

    .line 60
    new-instance v5, Laurabuyfix/NativeBackFx$1;

    move-object v0, v5

    move-object v1, v11

    move-object v2, v8

    move-object v3, v15

    move-object/from16 v4, p0

    move-object v12, v5

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Laurabuyfix/NativeBackFx$1;-><init>([ZLjava/lang/Object;[Ljava/lang/Object;Landroid/app/Dialog;Landroid/view/View;)V

    .line 69
    new-instance v0, Laurabuyfix/NativeBackFx$2;

    invoke-direct {v0, v13, v14, v6, v12}, Laurabuyfix/NativeBackFx$2;-><init>([FLandroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 108
    invoke-virtual {v9}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v1, v2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 109
    aput-object v0, v15, v1

    .line 110
    invoke-static {v8, v0, v10}, Laurabuyfix/NativeBackFx;->register(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 112
    invoke-virtual {v7}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_99

    .line 114
    new-instance v1, Laurabuyfix/NativeBackFx$3;

    invoke-direct {v1, v11, v8, v15}, Laurabuyfix/NativeBackFx$3;-><init>([ZLjava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    :try_end_99
    .catchall {:try_start_56 .. :try_end_99} :catchall_99

    :catchall_99
    :cond_99
    :goto_99
    return-void
.end method

.method public static backAnimationCallbackClass()Ljava/lang/Class;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 164
    :try_start_0
    const-string v0, "android.window.OnBackAnimationCallback"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public static backCallbackClass()Ljava/lang/Class;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 168
    :try_start_0
    const-string v0, "android.window.OnBackInvokedCallback"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public static maxProgressRatio(Landroid/content/Context;)F
    .registers 4

    const/4 v0, 0x0

    .line 26
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "aura.settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 27
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 28
    const-string v1, "backMaximum"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1e

    .line 29
    const-string v1, "back_maximum"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 30
    :cond_1e
    instance-of p0, v1, Ljava/lang/Number;

    if-eqz p0, :cond_29

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result p0

    goto :goto_35

    :cond_29
    if-eqz v1, :cond_34

    .line 31
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_34

    goto :goto_35

    :catchall_34
    :cond_34
    move p0, v0

    .line 33
    :goto_35
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_3f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_42

    :cond_3f
    const p0, 0x3e3851ec    # 0.18f

    :cond_42
    const/high16 v0, 0x40000000    # 2.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_4b

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    :cond_4b
    const v0, 0x3f266666    # 0.65f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_53

    move p0, v0

    :cond_53
    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_5b

    move p0, v0

    :cond_5b
    return p0
.end method

.method private static progressScaleFactor(F)F
    .registers 2

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr p0, v0

    return p0
.end method

.method private static register(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 7

    .line 133
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "registerOnBackInvokedCallback"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v3, "android.window.OnBackInvokedCallback"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 134
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_21

    :catchall_21
    return-void
.end method

.method public static registerActivityCallback(Landroid/app/Activity;Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 7

    .line 148
    const-string v0, "getOnBackInvokedDispatcher"

    const/4 v1, 0x0

    if-eqz p0, :cond_37

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_37

    if-nez p1, :cond_e

    goto :goto_37

    .line 150
    :cond_e
    :try_start_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_30

    .line 151
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :cond_30
    if-nez v2, :cond_33

    return-object v1

    .line 153
    :cond_33
    invoke-static {v2, p1, p2}, Laurabuyfix/NativeBackFx;->register(Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_36
    .catchall {:try_start_e .. :try_end_36} :catchall_37

    return-object v2

    :catchall_37
    :cond_37
    :goto_37
    return-object v1
.end method

.method private static unregister(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    if-eqz p0, :cond_20

    if-nez p1, :cond_5

    goto :goto_20

    .line 141
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "unregisterOnBackInvokedCallback"

    const-string v2, "android.window.OnBackInvokedCallback"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 142
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_20

    :catchall_20
    :cond_20
    :goto_20
    return-void
.end method

.method public static unregisterActivityCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 160
    invoke-static {p0, p1}, Laurabuyfix/NativeBackFx;->unregister(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
