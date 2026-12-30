.class Laurabuyfix/AuraPanelUi$5$2;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AuraPanelUi$5;

.field final synthetic val$st:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$5;Ljava/lang/Object;)V
    .locals 0

    .line 254
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$5$2;->this$0:Laurabuyfix/AuraPanelUi$5;

    iput-object p2, p0, Laurabuyfix/AuraPanelUi$5$2;->val$st:Ljava/lang/Object;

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

    .line 258
    :try_start_0
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 259
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 260
    if-ltz p1, :cond_0

    iget-object v0, p0, Laurabuyfix/AuraPanelUi$5$2;->this$0:Laurabuyfix/AuraPanelUi$5;

    iget-object v0, v0, Laurabuyfix/AuraPanelUi$5;->val$options:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 261
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$5$2;->val$st:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 262
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$5$2;->this$0:Laurabuyfix/AuraPanelUi$5;

    iget-object v0, v0, Laurabuyfix/AuraPanelUi$5;->val$cb:Laurabuyfix/AuraPanelUi$ChoiceCb;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/AuraPanelUi$5$2;->this$0:Laurabuyfix/AuraPanelUi$5;

    iget-object v0, v0, Laurabuyfix/AuraPanelUi$5;->val$cb:Laurabuyfix/AuraPanelUi$ChoiceCb;

    invoke-interface {v0, p1}, Laurabuyfix/AuraPanelUi$ChoiceCb;->onChoice(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    :cond_0
    goto :goto_0

    .line 265
    :catchall_0
    move-exception p1

    .line 266
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 268
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
