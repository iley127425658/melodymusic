.class Laurabuyfix/PrivateRadio$19;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->startPollerIfNeeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1211
    :try_start_0
    # invokes: Laurabuyfix/PrivateRadio;->pollTick()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3100()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    .line 1212
    :catchall_3
    :try_start_3
    # getter for: Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1c2

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_c

    :catchall_c
    return-void
.end method
