.class Laurabuyfix/AuraPanelUi$4$2;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AuraPanelUi$4;

.field final synthetic val$st:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$4;Ljava/lang/Object;)V
    .locals 0

    .line 200
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$4$2;->this$0:Laurabuyfix/AuraPanelUi$4;

    iput-object p2, p0, Laurabuyfix/AuraPanelUi$4$2;->val$st:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 204
    :try_start_0
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 205
    :goto_0
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$4$2;->val$st:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 206
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$4$2;->this$0:Laurabuyfix/AuraPanelUi$4;

    iget-object v0, v0, Laurabuyfix/AuraPanelUi$4;->val$cb:Laurabuyfix/AuraPanelUi$SwitchCb;

    if-eqz v0, :cond_1

    iget-object v0, p0, Laurabuyfix/AuraPanelUi$4$2;->this$0:Laurabuyfix/AuraPanelUi$4;

    iget-object v0, v0, Laurabuyfix/AuraPanelUi$4;->val$cb:Laurabuyfix/AuraPanelUi$SwitchCb;

    invoke-interface {v0, p1}, Laurabuyfix/AuraPanelUi$SwitchCb;->onChange(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    :cond_1
    goto :goto_1

    .line 207
    :catchall_0
    move-exception p1

    .line 208
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 210
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method
