.class Laurabuyfix/OobeCrashShield$1;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeCrashShield;->handleGuarded(Ljava/lang/Thread;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 211
    :try_start_0
    # invokes: Laurabuyfix/OobeCrashShield;->topActivity()Landroid/app/Activity;
    invoke-static {}, Laurabuyfix/OobeCrashShield;->access$500()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 213
    const-string v1, "OOBE \u5f02\u5e38\u5df2\u62e6\u622a\uff08\u8be6\u60c5\u53ef\u590d\u5236 OOBE \u8bca\u65ad\u65e5\u5fd7\uff09"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_10

    :catchall_10
    :cond_10
    return-void
.end method
