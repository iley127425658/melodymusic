.class Laurabuyfix/SwipeNext$4;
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

    .line 245
    iput-object p1, p0, Laurabuyfix/SwipeNext$4;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 248
    iget-object v0, p0, Laurabuyfix/SwipeNext$4;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {v0}, Laurabuyfix/SwipeNext$Holder;->getOff()F

    move-result v0

    .line 249
    iget-object v1, p0, Laurabuyfix/SwipeNext$4;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {v1, v2}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v1

    neg-float v1, v1

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1a

    iget-object v0, p0, Laurabuyfix/SwipeNext$4;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {v0, v2}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v0

    neg-float v0, v0

    .line 250
    :cond_1a
    # getter for: Laurabuyfix/SwipeNext;->mTransX:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$300()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method
