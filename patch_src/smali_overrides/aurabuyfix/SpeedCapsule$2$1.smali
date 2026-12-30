.class Laurabuyfix/SpeedCapsule$2$1;
.super Ljava/lang/Object;
.source "SpeedCapsule.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SpeedCapsule$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SpeedCapsule$2;


# direct methods
.method constructor <init>(Laurabuyfix/SpeedCapsule$2;)V
    .locals 0

    .line 140
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$2$1;->this$0:Laurabuyfix/SpeedCapsule$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 142
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$400()Landroid/content/Context;

    move-result-object p1

    .line 143
    :goto_0
    new-instance v0, Laurabuyfix/SpeedCapsule$CapsuleView;

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$2$1;->this$0:Laurabuyfix/SpeedCapsule$2;

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$2;->val$v50:Ljava/lang/Object;

    invoke-direct {v0, p1, p0}, Laurabuyfix/SpeedCapsule$CapsuleView;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    return-object v0
.end method
