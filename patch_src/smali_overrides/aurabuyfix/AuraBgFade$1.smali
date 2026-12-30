.class Laurabuyfix/AuraBgFade$1;
.super Ljava/lang/Object;
.source "AuraBgFade.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraBgFade;->onTrackChange(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$artworkUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    iput-object p1, p0, Laurabuyfix/AuraBgFade$1;->val$artworkUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 30
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 31
    # getter for: Laurabuyfix/AuraBgFade;->sLastRun:J
    invoke-static {}, Laurabuyfix/AuraBgFade;->access$000()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x78

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    return-void

    .line 32
    :cond_11
    # setter for: Laurabuyfix/AuraBgFade;->sLastRun:J
    invoke-static {v0, v1}, Laurabuyfix/AuraBgFade;->access$002(J)J

    .line 33
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_33

    .line 34
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_33

    .line 35
    :cond_21
    iget-object v1, p0, Laurabuyfix/AuraBgFade$1;->val$artworkUrl:Ljava/lang/String;

    # invokes: Laurabuyfix/AuraBgFade;->resolveColor(Ljava/lang/String;)I
    invoke-static {v1}, Laurabuyfix/AuraBgFade;->access$100(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x12c

    .line 36
    invoke-static {v2}, Laurabuyfix/MotionFx;->dur(I)I

    move-result v2

    int-to-long v2, v2

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/AuraBgFade;->crossfadeWindowBg(Landroid/app/Activity;IJZ)V
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    nop

    :catchall_33
    :cond_33
    :goto_33
    return-void
.end method
