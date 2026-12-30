.class final Laurabuyfix/BuyOverlay$1;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyOverlay;->ensureInit(Laurabuyfix/BuyOverlay$ContextLike;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 158
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$100()Ljava/lang/ref/WeakReference;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 159
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$200()Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 161
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$200()Landroid/view/ViewGroup;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object p0, v0

    :goto_0
    if-ne p0, p1, :cond_1

    .line 162
    invoke-static {p1}, Laurabuyfix/BuyOverlay;->access$000(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$300()Landroid/webkit/WebView;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 164
    :try_start_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$200()Landroid/view/ViewGroup;

    move-result-object p0

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$400()Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 165
    :catchall_1
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->access$202(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    :cond_1
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 152
    invoke-static {p1}, Laurabuyfix/BuyOverlay;->access$000(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
