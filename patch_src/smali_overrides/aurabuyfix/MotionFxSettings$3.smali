.class Laurabuyfix/MotionFxSettings$3;
.super Ljava/lang/Object;
.source "MotionFxSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MotionFxSettings;->dismissDialogLater(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 140
    :try_start_0
    # getter for: Laurabuyfix/MotionFxSettings;->sLastDialog:Landroid/app/Dialog;
    invoke-static {}, Laurabuyfix/MotionFxSettings;->access$300()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_17

    # getter for: Laurabuyfix/MotionFxSettings;->sLastDialog:Landroid/app/Dialog;
    invoke-static {}, Laurabuyfix/MotionFxSettings;->access$300()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_17

    # getter for: Laurabuyfix/MotionFxSettings;->sLastDialog:Landroid/app/Dialog;
    invoke-static {}, Laurabuyfix/MotionFxSettings;->access$300()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_17

    :catchall_17
    :cond_17
    return-void
.end method
