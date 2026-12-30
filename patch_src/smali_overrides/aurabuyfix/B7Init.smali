.class public final Laurabuyfix/B7Init;
.super Ljava/lang/Object;
.source "B7Init.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onAppCreate(Landroid/app/Application;)V
    .registers 1

    if-nez p0, :cond_3

    return-void

    .line 10
    :cond_3
    :try_start_3
    invoke-static {p0}, Laurabuyfix/MotionFx;->init(Landroid/app/Application;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_6

    .line 11
    :catchall_6
    :try_start_6
    invoke-static {p0}, Laurabuyfix/VisibilityGate;->init(Landroid/app/Application;)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_9

    .line 12
    :catchall_9
    :try_start_9
    invoke-static {}, Laurabuyfix/BigObjGuard;->init()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_c

    .line 13
    :catchall_c
    :try_start_c
    invoke-static {p0}, Laurabuyfix/LazyInit;->schedule(Landroid/app/Application;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    :catchall_f
    return-void
.end method
