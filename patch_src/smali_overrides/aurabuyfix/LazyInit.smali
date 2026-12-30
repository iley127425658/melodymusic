.class public final Laurabuyfix/LazyInit;
.super Ljava/lang/Object;
.source "LazyInit.java"


# static fields
.field private static sDone:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static schedule(Landroid/app/Application;)V
    .registers 2

    if-eqz p0, :cond_16

    .line 13
    sget-boolean p0, Laurabuyfix/LazyInit;->sDone:Z

    if-eqz p0, :cond_7

    goto :goto_16

    :cond_7
    const/4 p0, 0x1

    .line 14
    sput-boolean p0, Laurabuyfix/LazyInit;->sDone:Z

    .line 16
    :try_start_a
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p0

    new-instance v0, Laurabuyfix/LazyInit$1;

    invoke-direct {v0}, Laurabuyfix/LazyInit$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_16

    :catchall_16
    :cond_16
    :goto_16
    return-void
.end method
