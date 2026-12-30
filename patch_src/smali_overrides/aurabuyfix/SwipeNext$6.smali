.class Laurabuyfix/SwipeNext$6;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->wrap(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$mod:Ljava/lang/Object;

.field final synthetic val$out:[Ljava/lang/Object;

.field final synthetic val$song:Ljava/lang/Object;

.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 296
    iput-object p1, p0, Laurabuyfix/SwipeNext$6;->val$composer:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/SwipeNext$6;->val$song:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/SwipeNext$6;->val$v50:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/SwipeNext$6;->val$mod:Ljava/lang/Object;

    iput-object p5, p0, Laurabuyfix/SwipeNext$6;->val$out:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 300
    iget-object v0, p0, Laurabuyfix/SwipeNext$6;->val$composer:Ljava/lang/Object;

    new-instance v1, Laurabuyfix/SwipeNext$6$1;

    invoke-direct {v1, p0}, Laurabuyfix/SwipeNext$6$1;-><init>(Laurabuyfix/SwipeNext$6;)V

    invoke-static {v0, v1}, Laurabuyfix/CRef;->remember(Ljava/lang/Object;Laurabuyfix/CRef$Factory;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/SwipeNext$Holder;

    .line 307
    # getter for: Laurabuyfix/SwipeNext;->mRememberDraggable:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$700()Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, v0, Laurabuyfix/SwipeNext$Holder;->deltaCb:Ljava/lang/Object;

    iget-object v3, p0, Laurabuyfix/SwipeNext$6;->val$composer:Ljava/lang/Object;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 308
    # getter for: Laurabuyfix/SwipeNext;->mDraggable:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$1000()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v4

    # getter for: Laurabuyfix/SwipeNext;->sHorizontal:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$800()Ljava/lang/Object;

    move-result-object v6

    const/4 v2, 0x1

    .line 309
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    # getter for: Laurabuyfix/SwipeNext;->sNoopStartCd2:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$900()Ljava/lang/Object;

    move-result-object v9

    iget-object v10, v0, Laurabuyfix/SwipeNext$Holder;->stopCd2:Ljava/lang/Object;

    const/4 v13, 0x0

    .line 310
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v8, 0x0

    filled-new-array/range {v4 .. v12}, [Ljava/lang/Object;

    move-result-object v4

    .line 308
    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 312
    iget-object v3, p0, Laurabuyfix/SwipeNext$6;->val$song:Ljava/lang/Object;

    iput-object v3, v0, Laurabuyfix/SwipeNext$Holder;->song:Ljava/lang/Object;

    .line 313
    iget-object v3, p0, Laurabuyfix/SwipeNext$6;->val$v50:Ljava/lang/Object;

    iput-object v3, v0, Laurabuyfix/SwipeNext$Holder;->v50:Ljava/lang/Object;

    .line 314
    iget-object v3, v0, Laurabuyfix/SwipeNext$Holder;->boundSong:Ljava/lang/Object;

    iget-object v4, p0, Laurabuyfix/SwipeNext$6;->val$song:Ljava/lang/Object;

    if-eq v3, v4, :cond_69

    .line 315
    iput-object v4, v0, Laurabuyfix/SwipeNext$Holder;->boundSong:Ljava/lang/Object;

    .line 316
    iget v3, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    add-int/2addr v3, v2

    iput v3, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    .line 317
    # invokes: Laurabuyfix/SwipeNext;->cancelAnim(Laurabuyfix/SwipeNext$Holder;)V
    invoke-static {v0}, Laurabuyfix/SwipeNext;->access$400(Laurabuyfix/SwipeNext$Holder;)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 318
    iput v2, v0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    .line 319
    iput-boolean v13, v0, Laurabuyfix/SwipeNext$Holder;->hapticFired:Z

    const/4 v2, 0x0

    .line 320
    invoke-virtual {v0, v2}, Laurabuyfix/SwipeNext$Holder;->setOff(F)V

    .line 323
    :cond_69
    iget-object v2, p0, Laurabuyfix/SwipeNext$6;->val$mod:Ljava/lang/Object;

    if-eqz v2, :cond_6e

    goto :goto_72

    :cond_6e
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v2

    .line 324
    :goto_72
    # getter for: Laurabuyfix/SwipeNext;->mModThen:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$1100()Ljava/lang/reflect/Method;

    move-result-object v3

    iget-object v4, v0, Laurabuyfix/SwipeNext$Holder;->bgMod:Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 325
    # getter for: Laurabuyfix/SwipeNext;->mModThen:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$1100()Ljava/lang/reflect/Method;

    move-result-object v3

    iget-object v0, v0, Laurabuyfix/SwipeNext$Holder;->layerMod:Ljava/lang/Object;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 326
    # getter for: Laurabuyfix/SwipeNext;->mModThen:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$1100()Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 327
    iget-object v1, p0, Laurabuyfix/SwipeNext$6;->val$out:[Ljava/lang/Object;

    aput-object v0, v1, v13

    return-void
.end method
