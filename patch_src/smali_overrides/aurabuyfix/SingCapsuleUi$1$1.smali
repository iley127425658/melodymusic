.class Laurabuyfix/SingCapsuleUi$1$1;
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

    .line 93
    iput-object p1, p0, Laurabuyfix/SingCapsuleUi$1$1;->this$0:Laurabuyfix/SingCapsuleUi$1;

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

    .line 95
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p1

    .line 96
    :goto_0
    new-instance v0, Laurabuyfix/SingCapsuleView;

    iget-object v1, p0, Laurabuyfix/SingCapsuleUi$1$1;->this$0:Laurabuyfix/SingCapsuleUi$1;

    iget v1, v1, Laurabuyfix/SingCapsuleUi$1;->val$finalExpandHDp:F

    invoke-direct {v0, p1, v1}, Laurabuyfix/SingCapsuleView;-><init>(Landroid/content/Context;F)V

    .line 97
    invoke-static {}, Laurabuyfix/SingCapsuleUi;->isAllowed()Z

    move-result p1

    invoke-virtual {v0, p1}, Laurabuyfix/SingCapsuleView;->setSheetAllowed(Z)V

    .line 98
    :try_start_0
    iget-object p1, p0, Laurabuyfix/SingCapsuleUi$1$1;->this$0:Laurabuyfix/SingCapsuleUi$1;

    iget p1, p1, Laurabuyfix/SingCapsuleUi$1;->val$finalExpandHDp:F

    iget-object p0, p0, Laurabuyfix/SingCapsuleUi$1$1;->this$0:Laurabuyfix/SingCapsuleUi$1;

    iget-wide v1, p0, Laurabuyfix/SingCapsuleUi$1;->val$themeColorJ:J

    invoke-virtual {v0, p1, v1, v2}, Laurabuyfix/SingCapsuleView;->updateParams(FJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method
