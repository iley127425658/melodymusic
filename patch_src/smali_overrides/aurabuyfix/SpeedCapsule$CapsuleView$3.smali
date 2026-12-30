.class Laurabuyfix/SpeedCapsule$CapsuleView$3;
.super Ljava/lang/Object;
.source "SpeedCapsule.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SpeedCapsule$CapsuleView;-><init>(Landroid/content/Context;Ljava/lang/Object;)V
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

    .line 263
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$CapsuleView$3;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 265
    iget-object p1, p0, Laurabuyfix/SpeedCapsule$CapsuleView$3;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-static {p1}, Laurabuyfix/SpeedCapsule$CapsuleView;->access$800(Laurabuyfix/SpeedCapsule$CapsuleView;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/SpeedCapsule;->cycleTimer(Ljava/lang/Object;)V

    .line 266
    iget-object p1, p0, Laurabuyfix/SpeedCapsule$CapsuleView$3;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-static {p1}, Laurabuyfix/SpeedCapsule$CapsuleView;->access$500(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    .line 267
    iget-object p0, p0, Laurabuyfix/SpeedCapsule$CapsuleView$3;->this$0:Laurabuyfix/SpeedCapsule$CapsuleView;

    invoke-static {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->access$900(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    const/4 p0, 0x1

    return p0
.end method
