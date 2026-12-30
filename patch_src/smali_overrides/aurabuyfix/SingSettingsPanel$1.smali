.class Laurabuyfix/SingSettingsPanel$1;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingSettingsPanel;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 87
    invoke-static {}, Laurabuyfix/SingSettingsPanel;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/SingSettingsPanel;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 88
    :goto_0
    const/4 v1, 0x0

    invoke-static {v1}, Laurabuyfix/SingSettingsPanel;->access$102(Z)Z

    .line 89
    invoke-static {}, Laurabuyfix/SingSettingsPanel;->access$200()Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 90
    const/4 v2, 0x1

    invoke-static {v2}, Laurabuyfix/SingSettingsPanel;->access$202(Z)Z

    .line 91
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 92
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->show(Landroid/content/Context;)V

    .line 94
    :cond_1
    return-void
.end method
