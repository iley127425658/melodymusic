.class public final Laurabuyfix/AutoResume;
.super Ljava/lang/Object;
.source "AutoResume.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onMainCreate(Landroid/content/Context;)V
    .locals 0

    .line 11
    :try_start_0
    invoke-static {p0}, Laurabuyfix/PlaySession;->onColdStart(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
