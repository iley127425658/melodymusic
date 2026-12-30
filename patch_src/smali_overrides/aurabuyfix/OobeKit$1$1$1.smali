.class Laurabuyfix/OobeKit$1$1$1;
.super Ljava/lang/Object;
.source "OobeKit.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeKit$1$1;->run(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/OobeKit$1$1;


# direct methods
.method constructor <init>(Laurabuyfix/OobeKit$1$1;)V
    .registers 2

    .line 59
    iput-object p1, p0, Laurabuyfix/OobeKit$1$1$1;->this$1:Laurabuyfix/OobeKit$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 5

    .line 61
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slot anchor attached -> mountOverlay"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_a

    .line 62
    :catchall_a
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    # invokes: Laurabuyfix/OobeKit;->mountOverlay(Landroid/content/Context;)V
    invoke-static {p1}, Laurabuyfix/OobeKit;->access$100(Landroid/content/Context;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 5

    .line 65
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slot anchor detached -> unmountOverlay"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_a

    .line 66
    :catchall_a
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/OobeKit;->unmountOverlay(Landroid/content/Context;)V

    return-void
.end method
