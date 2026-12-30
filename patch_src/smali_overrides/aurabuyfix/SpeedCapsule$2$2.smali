.class Laurabuyfix/SpeedCapsule$2$2;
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

    .line 146
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$2$2;->this$0:Laurabuyfix/SpeedCapsule$2;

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

    .line 148
    instance-of v0, p1, Laurabuyfix/SpeedCapsule$CapsuleView;

    if-eqz v0, :cond_0

    check-cast p1, Laurabuyfix/SpeedCapsule$CapsuleView;

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$2$2;->this$0:Laurabuyfix/SpeedCapsule$2;

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$2;->val$v50:Ljava/lang/Object;

    invoke-virtual {p1, p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->attach(Ljava/lang/Object;)V

    .line 149
    :cond_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
