.class Laurabuyfix/SwipeNext$10;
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
.field final synthetic val$song:Ljava/lang/Object;

.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 511
    iput-object p1, p0, Laurabuyfix/SwipeNext$10;->val$song:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/SwipeNext$10;->val$v50:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 514
    iget-object v0, p0, Laurabuyfix/SwipeNext$10;->val$song:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/SwipeNext$10;->val$v50:Ljava/lang/Object;

    # invokes: Laurabuyfix/SwipeNext;->playNext(Ljava/lang/Object;Ljava/lang/Object;)V
    invoke-static {v0, v1}, Laurabuyfix/SwipeNext;->access$1300(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
