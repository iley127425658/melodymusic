.class Laurabuyfix/SingCapsuleUi$1$2;
.super Ljava/lang/Object;
.source "SingCapsuleUi.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingCapsuleUi$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SingCapsuleUi$1;


# direct methods
.method constructor <init>(Laurabuyfix/SingCapsuleUi$1;)V
    .locals 0

    .line 102
    iput-object p1, p0, Laurabuyfix/SingCapsuleUi$1$2;->this$0:Laurabuyfix/SingCapsuleUi$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 104
    instance-of v0, p1, Laurabuyfix/SingCapsuleView;

    if-eqz v0, :cond_0

    .line 105
    check-cast p1, Laurabuyfix/SingCapsuleView;

    iget-object v0, p0, Laurabuyfix/SingCapsuleUi$1$2;->this$0:Laurabuyfix/SingCapsuleUi$1;

    iget v0, v0, Laurabuyfix/SingCapsuleUi$1;->val$finalExpandHDp:F

    iget-object p0, p0, Laurabuyfix/SingCapsuleUi$1$2;->this$0:Laurabuyfix/SingCapsuleUi$1;

    iget-wide v1, p0, Laurabuyfix/SingCapsuleUi$1;->val$themeColorJ:J

    invoke-virtual {p1, v0, v1, v2}, Laurabuyfix/SingCapsuleView;->updateParams(FJ)V

    .line 107
    :cond_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
