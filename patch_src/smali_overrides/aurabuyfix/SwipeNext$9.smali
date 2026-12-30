.class Laurabuyfix/SwipeNext$9;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/SwipeNext$Holder;

.field final synthetic val$velocity:F


# direct methods
.method constructor <init>(Laurabuyfix/SwipeNext$Holder;F)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 492
    iput-object p1, p0, Laurabuyfix/SwipeNext$9;->val$h:Laurabuyfix/SwipeNext$Holder;

    iput p2, p0, Laurabuyfix/SwipeNext$9;->val$velocity:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 495
    iget-object v0, p0, Laurabuyfix/SwipeNext$9;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget v1, p0, Laurabuyfix/SwipeNext$9;->val$velocity:F

    # invokes: Laurabuyfix/SwipeNext;->handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V
    invoke-static {v0, v1}, Laurabuyfix/SwipeNext;->access$000(Laurabuyfix/SwipeNext$Holder;F)V

    return-void
.end method
