.class Laurabuyfix/IconSwitch$2;
.super Ljava/lang/Object;
.source "IconSwitch.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/IconSwitch;->onAppCreate(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 73
    invoke-static {}, Laurabuyfix/IconSwitch;->access$308()I

    const/4 p1, 0x1

    .line 74
    invoke-static {p1}, Laurabuyfix/IconSwitch;->access$202(Z)Z

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 3

    .line 79
    invoke-static {}, Laurabuyfix/IconSwitch;->access$310()I

    .line 80
    invoke-static {}, Laurabuyfix/IconSwitch;->access$300()I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    invoke-static {v0}, Laurabuyfix/IconSwitch;->access$302(I)I

    .line 81
    :cond_0
    invoke-static {}, Laurabuyfix/IconSwitch;->access$300()I

    move-result p1

    if-lez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-static {v0}, Laurabuyfix/IconSwitch;->access$202(Z)Z

    .line 82
    invoke-static {}, Laurabuyfix/IconSwitch;->access$200()Z

    move-result p1

    if-nez p1, :cond_2

    .line 83
    invoke-static {}, Laurabuyfix/IconSwitch;->access$100()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Laurabuyfix/IconSwitch$2$1;

    invoke-direct {v0, p0}, Laurabuyfix/IconSwitch$2$1;-><init>(Laurabuyfix/IconSwitch$2;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
