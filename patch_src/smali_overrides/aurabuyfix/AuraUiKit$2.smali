.class final Laurabuyfix/AuraUiKit$2;
.super Ljava/lang/Object;
.source "AuraUiKit.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraUiKit;->registerApp(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 129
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

    .line 141
    invoke-static {}, Laurabuyfix/AuraUiKit;->access$000()Landroid/app/Activity;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Laurabuyfix/AuraUiKit;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    .line 134
    invoke-static {}, Laurabuyfix/AuraUiKit;->access$000()Landroid/app/Activity;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Laurabuyfix/AuraUiKit;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 132
    invoke-static {p1}, Laurabuyfix/AuraUiKit;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 131
    invoke-static {p1}, Laurabuyfix/AuraUiKit;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 137
    invoke-static {}, Laurabuyfix/AuraUiKit;->access$000()Landroid/app/Activity;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Laurabuyfix/AuraUiKit;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    :cond_0
    return-void
.end method
