.class Laurabuyfix/SwipeNext$3;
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

    .line 238
    iput-object p1, p0, Laurabuyfix/SwipeNext$3;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 241
    iget-object v0, p0, Laurabuyfix/SwipeNext$3;->val$h:Laurabuyfix/SwipeNext$Holder;

    # invokes: Laurabuyfix/SwipeNext;->drawReveal(Laurabuyfix/SwipeNext$Holder;Ljava/lang/Object;)V
    invoke-static {v0, p1}, Laurabuyfix/SwipeNext;->access$200(Laurabuyfix/SwipeNext$Holder;Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method
