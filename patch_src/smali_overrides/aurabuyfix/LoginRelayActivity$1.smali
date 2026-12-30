.class Laurabuyfix/LoginRelayActivity$1;
.super Ljava/lang/Object;
.source "LoginRelayActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginRelayActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LoginRelayActivity;


# direct methods
.method constructor <init>(Laurabuyfix/LoginRelayActivity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Laurabuyfix/LoginRelayActivity$1;->this$0:Laurabuyfix/LoginRelayActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 81
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 82
    const-string v1, "aurabuyfix.LoginVault"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "captureNow"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/LoginRelayActivity$1;->this$0:Laurabuyfix/LoginRelayActivity;

    .line 83
    invoke-static {v2}, Laurabuyfix/LoginRelayActivity;->access$000(Laurabuyfix/LoginRelayActivity;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
