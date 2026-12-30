.class Laurabuyfix/IconSwitch$1;
.super Ljava/lang/Object;
.source "IconSwitch.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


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

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 58
    invoke-static {}, Laurabuyfix/IconSwitch;->access$100()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Laurabuyfix/IconSwitch$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/IconSwitch$1$1;-><init>(Laurabuyfix/IconSwitch$1;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    const/16 v0, 0x14

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    .line 65
    invoke-static {p1}, Laurabuyfix/IconSwitch;->access$202(Z)Z

    .line 66
    invoke-static {}, Laurabuyfix/IconSwitch;->access$000()V

    :cond_0
    return-void
.end method
