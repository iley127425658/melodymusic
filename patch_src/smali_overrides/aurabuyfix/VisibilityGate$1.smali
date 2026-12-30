.class Laurabuyfix/VisibilityGate$1;
.super Landroid/content/BroadcastReceiver;
.source "VisibilityGate.java"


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

    .line 43
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    if-eqz p2, :cond_7

    .line 45
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    .line 46
    :goto_8
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    const/4 p1, 0x0

    # setter for: Laurabuyfix/VisibilityGate;->sScreenOn:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$002(Z)Z

    goto :goto_29

    .line 47
    :cond_15
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_25

    const-string p2, "android.intent.action.USER_PRESENT"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    :cond_25
    const/4 p1, 0x1

    # setter for: Laurabuyfix/VisibilityGate;->sScreenOn:Z
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->access$002(Z)Z

    .line 48
    :cond_29
    :goto_29
    # invokes: Laurabuyfix/VisibilityGate;->notifyListeners()V
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$100()V

    return-void
.end method
