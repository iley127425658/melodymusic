.class Laurabuyfix/MotionFx$2;
.super Landroid/content/BroadcastReceiver;
.source "MotionFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MotionFx;->init(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/app/Application;


# direct methods
.method constructor <init>(Landroid/app/Application;)V
    .registers 2

    .line 68
    iput-object p1, p0, Laurabuyfix/MotionFx$2;->val$app:Landroid/app/Application;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 70
    iget-object p1, p0, Laurabuyfix/MotionFx$2;->val$app:Landroid/app/Application;

    # invokes: Laurabuyfix/MotionFx;->isPowerSave(Landroid/content/Context;)Z
    invoke-static {p1}, Laurabuyfix/MotionFx;->access$100(Landroid/content/Context;)Z

    move-result p1

    # setter for: Laurabuyfix/MotionFx;->sPowerSave:Z
    invoke-static {p1}, Laurabuyfix/MotionFx;->access$002(Z)Z

    .line 71
    invoke-static {}, Laurabuyfix/MotionFx;->notifyChanged()V

    return-void
.end method
