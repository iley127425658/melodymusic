.class Laurabuyfix/AuraProgress$2;
.super Ljava/lang/Object;
.source "AuraProgress.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraProgress;->scheduleFrames()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 5

    const/4 p1, 0x0

    .line 290
    # setter for: Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z
    invoke-static {p1}, Laurabuyfix/AuraProgress;->access$102(Z)Z

    .line 291
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 292
    # getter for: Laurabuyfix/AuraProgress;->sLastDrawMs:J
    invoke-static {}, Laurabuyfix/AuraProgress;->access$200()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x384

    cmp-long p1, p1, v0

    if-lez p1, :cond_14

    return-void

    .line 295
    :cond_14
    invoke-static {}, Laurabuyfix/AuraProgress;->stepAnimations()V

    .line 297
    :try_start_17
    # getter for: Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraProgress;->access$300()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_4d

    .line 298
    # getter for: Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraProgress;->access$300()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    .line 299
    # getter for: Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraProgress;->access$300()Ljava/lang/Object;

    move-result-object p2

    const v0, 0x38d1b717    # 1.0E-4f

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p2, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    const p2, 0x47c35000    # 100000.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4d

    .line 300
    # getter for: Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraProgress;->access$300()Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1, p2}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4d
    .catchall {:try_start_17 .. :try_end_4d} :catchall_4d

    .line 304
    :catchall_4d
    :cond_4d
    invoke-static {}, Laurabuyfix/AuraProgress;->scheduleFrames()V

    return-void
.end method
