.class Laurabuyfix/SwipeNext$6$1;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Laurabuyfix/CRef$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SwipeNext$6;


# direct methods
.method constructor <init>(Laurabuyfix/SwipeNext$6;)V
    .registers 2

    .line 300
    iput-object p1, p0, Laurabuyfix/SwipeNext$6$1;->this$0:Laurabuyfix/SwipeNext$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 303
    # invokes: Laurabuyfix/SwipeNext;->createHolder()Laurabuyfix/SwipeNext$Holder;
    invoke-static {}, Laurabuyfix/SwipeNext;->access$600()Laurabuyfix/SwipeNext$Holder;

    move-result-object v0

    return-object v0
.end method
