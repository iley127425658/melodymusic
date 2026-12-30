.class Laurabuyfix/HeartbeatLoader$1$1;
.super Ljava/lang/Object;
.source "HeartbeatLoader.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HeartbeatLoader$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HeartbeatLoader$1;

.field final synthetic val$tint:I


# direct methods
.method constructor <init>(Laurabuyfix/HeartbeatLoader$1;I)V
    .locals 0

    .line 27
    iput-object p1, p0, Laurabuyfix/HeartbeatLoader$1$1;->this$0:Laurabuyfix/HeartbeatLoader$1;

    iput p2, p0, Laurabuyfix/HeartbeatLoader$1$1;->val$tint:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 30
    instance-of v0, p1, Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 31
    :goto_0
    if-nez p1, :cond_1

    .line 32
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 34
    :cond_1
    new-instance v0, Laurabuyfix/HeartbeatSkeletonView;

    iget v1, p0, Laurabuyfix/HeartbeatLoader$1$1;->val$tint:I

    invoke-direct {v0, p1, v1}, Laurabuyfix/HeartbeatSkeletonView;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method
