.class final Laurabuyfix/AuraPanelUi$4;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi;->addSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/AuraPanelUi$SwitchCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/AuraPanelUi$SwitchCb;

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$initial:Z

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;ZLaurabuyfix/AuraPanelUi$SwitchCb;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 183
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$4;->val$composer:Ljava/lang/Object;

    iput-boolean p2, p0, Laurabuyfix/AuraPanelUi$4;->val$initial:Z

    iput-object p3, p0, Laurabuyfix/AuraPanelUi$4;->val$cb:Laurabuyfix/AuraPanelUi$SwitchCb;

    iput-object p4, p0, Laurabuyfix/AuraPanelUi$4;->val$title:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/AuraPanelUi$4;->val$summary:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 187
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$4;->val$composer:Ljava/lang/Object;

    new-instance v1, Laurabuyfix/AuraPanelUi$4$1;

    invoke-direct {v1, p0}, Laurabuyfix/AuraPanelUi$4$1;-><init>(Laurabuyfix/AuraPanelUi$4;)V

    invoke-static {v0, v1}, Laurabuyfix/CRef;->remember(Ljava/lang/Object;Laurabuyfix/CRef$Factory;)Ljava/lang/Object;

    move-result-object v0

    .line 193
    iget-boolean v1, p0, Laurabuyfix/AuraPanelUi$4;->val$initial:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 195
    :try_start_1
    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 196
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 198
    :cond_0
    goto :goto_0

    .line 197
    :catchall_0
    move-exception v2

    .line 200
    :goto_0
    :try_start_2
    new-instance v2, Laurabuyfix/AuraPanelUi$4$2;

    invoke-direct {v2, p0, v0}, Laurabuyfix/AuraPanelUi$4$2;-><init>(Laurabuyfix/AuraPanelUi$4;Ljava/lang/Object;)V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    .line 214
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$300()Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/16 v4, 0x8

    new-array v5, v4, [Ljava/lang/Object;

    iget-object v6, p0, Laurabuyfix/AuraPanelUi$4;->val$title:Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x1

    iget-object v8, p0, Laurabuyfix/AuraPanelUi$4;->val$summary:Ljava/lang/String;

    aput-object v8, v5, v6

    const/4 v6, 0x2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v5, v6

    const/4 v1, 0x3

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v5, v1

    const/4 v1, 0x4

    aput-object v0, v5, v1

    const/4 v0, 0x5

    iget-object v1, p0, Laurabuyfix/AuraPanelUi$4;->val$composer:Ljava/lang/Object;

    aput-object v1, v5, v0

    const/4 v0, 0x6

    .line 215
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v0

    const/4 v0, 0x7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v0

    .line 214
    invoke-virtual {v2, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 218
    goto :goto_1

    .line 216
    :catchall_1
    move-exception v0

    .line 217
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 219
    :goto_1
    return-void
.end method
