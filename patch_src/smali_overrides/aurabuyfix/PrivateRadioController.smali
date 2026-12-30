.class public final Laurabuyfix/PrivateRadioController;
.super Ljava/lang/Object;
.source "PrivateRadioController.java"


# static fields
.field private static final CARDS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/PrivateRadioCardView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final LISTENER:Laurabuyfix/PrivateRadioCardView$Listener;

.field private static hasLast:Z

.field private static sActive:Z

.field private static sBusy:Z

.field private static sColor:Ljava/lang/Integer;

.field private static sLine:Ljava/lang/String;

.field private static sPlaying:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/PrivateRadioController;->CARDS:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 10
    sput-boolean v0, Laurabuyfix/PrivateRadioController;->hasLast:Z

    .line 11
    sput-boolean v0, Laurabuyfix/PrivateRadioController;->sActive:Z

    sput-boolean v0, Laurabuyfix/PrivateRadioController;->sPlaying:Z

    sput-boolean v0, Laurabuyfix/PrivateRadioController;->sBusy:Z

    .line 12
    const-string v0, ""

    sput-object v0, Laurabuyfix/PrivateRadioController;->sLine:Ljava/lang/String;

    const/4 v0, 0x0

    .line 13
    sput-object v0, Laurabuyfix/PrivateRadioController;->sColor:Ljava/lang/Integer;

    .line 15
    new-instance v0, Laurabuyfix/PrivateRadioController$1;

    invoke-direct {v0}, Laurabuyfix/PrivateRadioController$1;-><init>()V

    sput-object v0, Laurabuyfix/PrivateRadioController;->LISTENER:Laurabuyfix/PrivateRadioCardView$Listener;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized apply(ZZZLjava/lang/String;Ljava/lang/Integer;)V
    .registers 13

    const-class v0, Laurabuyfix/PrivateRadioController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 41
    :try_start_4
    sput-boolean v1, Laurabuyfix/PrivateRadioController;->hasLast:Z

    .line 42
    sput-boolean p0, Laurabuyfix/PrivateRadioController;->sActive:Z

    .line 43
    sput-boolean p1, Laurabuyfix/PrivateRadioController;->sPlaying:Z

    .line 44
    sput-boolean p2, Laurabuyfix/PrivateRadioController;->sBusy:Z

    if-eqz p3, :cond_f

    goto :goto_11

    .line 45
    :cond_f
    const-string p3, ""

    :goto_11
    sput-object p3, Laurabuyfix/PrivateRadioController;->sLine:Ljava/lang/String;

    .line 46
    sput-object p4, Laurabuyfix/PrivateRadioController;->sColor:Ljava/lang/Integer;

    .line 47
    sget-object p3, Laurabuyfix/PrivateRadioController;->CARDS:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    .line 48
    :goto_1b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 49
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Laurabuyfix/PrivateRadioCardView;

    if-nez v2, :cond_34

    .line 50
    invoke-interface {p3}, Ljava/util/Iterator;->remove()V

    goto :goto_1b

    .line 51
    :cond_34
    sget-object v6, Laurabuyfix/PrivateRadioController;->sLine:Ljava/lang/String;

    move v3, p0

    move v4, p1

    move v5, p2

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Laurabuyfix/PrivateRadioCardView;->setState(ZZZLjava/lang/String;Ljava/lang/Integer;)V
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_40

    goto :goto_1b

    .line 53
    :cond_3e
    monitor-exit v0

    return-void

    :catchall_40
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized attach(Laurabuyfix/PrivateRadioCardView;)V
    .registers 9

    const-class v0, Laurabuyfix/PrivateRadioController;

    monitor-enter v0

    if-nez p0, :cond_7

    .line 24
    monitor-exit v0

    return-void

    .line 25
    :cond_7
    :try_start_7
    sget-object v1, Laurabuyfix/PrivateRadioController;->LISTENER:Laurabuyfix/PrivateRadioCardView$Listener;

    invoke-virtual {p0, v1}, Laurabuyfix/PrivateRadioCardView;->setListener(Laurabuyfix/PrivateRadioCardView$Listener;)V

    .line 26
    sget-object v1, Laurabuyfix/PrivateRadioController;->CARDS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    .line 28
    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 29
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/PrivateRadioCardView;

    if-nez v3, :cond_2b

    .line 30
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_13

    :cond_2b
    if-ne v3, p0, :cond_13

    const/4 v2, 0x1

    goto :goto_13

    :cond_2f
    if-nez v2, :cond_3b

    .line 33
    sget-object v1, Laurabuyfix/PrivateRadioController;->CARDS:Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    :cond_3b
    sget-boolean v1, Laurabuyfix/PrivateRadioController;->hasLast:Z

    if-eqz v1, :cond_4d

    .line 35
    sget-boolean v3, Laurabuyfix/PrivateRadioController;->sActive:Z

    sget-boolean v4, Laurabuyfix/PrivateRadioController;->sPlaying:Z

    sget-boolean v5, Laurabuyfix/PrivateRadioController;->sBusy:Z

    sget-object v6, Laurabuyfix/PrivateRadioController;->sLine:Ljava/lang/String;

    sget-object v7, Laurabuyfix/PrivateRadioController;->sColor:Ljava/lang/Integer;

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Laurabuyfix/PrivateRadioCardView;->setState(ZZZLjava/lang/String;Ljava/lang/Integer;)V

    .line 37
    :cond_4d
    invoke-static {}, Laurabuyfix/PrivateRadio;->onCardAttached()V
    :try_end_50
    .catchall {:try_start_7 .. :try_end_50} :catchall_52

    .line 38
    monitor-exit v0

    return-void

    :catchall_52
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized hasCard()Z
    .registers 2

    const-class v0, Laurabuyfix/PrivateRadioController;

    monitor-enter v0

    .line 55
    :try_start_3
    sget-object v1, Laurabuyfix/PrivateRadioController;->CARDS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    xor-int/lit8 v1, v1, 0x1

    monitor-exit v0

    return v1

    :catchall_d
    move-exception v1

    monitor-exit v0

    throw v1
.end method
