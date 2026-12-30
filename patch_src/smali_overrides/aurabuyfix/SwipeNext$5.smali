.class Laurabuyfix/SwipeNext$5;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->createHolder()Laurabuyfix/SwipeNext$Holder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/SwipeNext$Holder;


# direct methods
.method constructor <init>(Laurabuyfix/SwipeNext$Holder;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 259
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_5f

    .line 261
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget-object v0, v0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    if-nez v0, :cond_11

    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget-object v0, v0, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_23

    .line 262
    :cond_11
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget v2, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    add-int/2addr v2, v1

    iput v2, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    .line 263
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    # invokes: Laurabuyfix/SwipeNext;->cancelAnim(Laurabuyfix/SwipeNext$Holder;)V
    invoke-static {v0}, Laurabuyfix/SwipeNext;->access$400(Laurabuyfix/SwipeNext$Holder;)V

    .line 264
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    .line 266
    :cond_23
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {v0}, Laurabuyfix/SwipeNext$Holder;->getOff()F

    move-result v0

    .line 267
    iget-object v2, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    # invokes: Laurabuyfix/SwipeNext;->pillWidth(Laurabuyfix/SwipeNext$Holder;)F
    invoke-static {v2}, Laurabuyfix/SwipeNext;->access$500(Laurabuyfix/SwipeNext$Holder;)F

    move-result v2

    .line 268
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    add-float/2addr p1, v0

    const/4 v3, 0x0

    cmpg-float v4, p1, v3

    if-gez v4, :cond_3c

    move p1, v3

    :cond_3c
    cmpl-float v3, p1, v2

    if-lez v3, :cond_41

    move p1, v2

    :cond_41
    cmpl-float v0, p1, v0

    if-eqz v0, :cond_4a

    .line 271
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {v0, p1}, Laurabuyfix/SwipeNext$Holder;->setOff(F)V

    :cond_4a
    const v0, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v0

    .line 274
    iget-object v0, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget-boolean v0, v0, Laurabuyfix/SwipeNext$Holder;->hapticFired:Z

    if-nez v0, :cond_5f

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_5f

    .line 275
    iget-object p1, p0, Laurabuyfix/SwipeNext$5;->val$h:Laurabuyfix/SwipeNext$Holder;

    iput-boolean v1, p1, Laurabuyfix/SwipeNext$Holder;->hapticFired:Z

    .line 277
    :try_start_5c
    invoke-static {}, Laurabuyfix/HapticFx;->tick()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_5f

    :catchall_5f
    :cond_5f
    const/4 p1, 0x0

    return-object p1
.end method
