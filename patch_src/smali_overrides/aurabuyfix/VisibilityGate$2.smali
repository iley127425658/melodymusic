.class Laurabuyfix/VisibilityGate$2;
.super Ljava/lang/Object;
.source "VisibilityGate.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VisibilityGate;->init(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    const/4 p1, 0x1

    .line 61
    # setter for: Laurabuyfix/VisibilityGate;->sAppFg:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$302(Z)Z

    .line 62
    # setter for: Laurabuyfix/VisibilityGate;->sScreenOn:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$002(Z)Z

    .line 63
    # invokes: Laurabuyfix/VisibilityGate;->notifyListeners()V
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$100()V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .line 56
    # operator++ for: Laurabuyfix/VisibilityGate;->sStartedActivities:I
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$208()I

    const/4 p1, 0x1

    .line 57
    # setter for: Laurabuyfix/VisibilityGate;->sAppFg:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$302(Z)Z

    .line 58
    # invokes: Laurabuyfix/VisibilityGate;->notifyListeners()V
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$100()V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 67
    # operator-- for: Laurabuyfix/VisibilityGate;->sStartedActivities:I
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$210()I

    .line 68
    # getter for: Laurabuyfix/VisibilityGate;->sStartedActivities:I
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$200()I

    move-result p1

    if-gtz p1, :cond_10

    const/4 p1, 0x0

    # setter for: Laurabuyfix/VisibilityGate;->sStartedActivities:I
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$202(I)I

    # setter for: Laurabuyfix/VisibilityGate;->sAppFg:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$302(Z)Z

    .line 69
    :cond_10
    # invokes: Laurabuyfix/VisibilityGate;->notifyListeners()V
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$100()V

    return-void
.end method
