.class Laurabuyfix/SpeedCapsule$CapsuleView$1;
.super Ljava/lang/Object;
.source "SpeedCapsule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SpeedCapsule$CapsuleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SpeedCapsule$CapsuleView;


# direct methods
.method constructor <init>(Laurabuyfix/SpeedCapsule$CapsuleView;)V
    .locals 0

    .line 244
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$CapsuleView$1;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 246
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView$1;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-static {v0}, Laurabuyfix/SpeedCapsule$CapsuleView;->access$500(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    .line 247
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView$1;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-static {v0}, Laurabuyfix/SpeedCapsule$CapsuleView;->access$600(Laurabuyfix/SpeedCapsule$CapsuleView;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
