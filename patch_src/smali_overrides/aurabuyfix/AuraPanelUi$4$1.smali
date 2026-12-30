.class Laurabuyfix/AuraPanelUi$4$1;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Factory;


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


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$4;)V
    .locals 0

    .line 187
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$4$1;->this$0:Laurabuyfix/AuraPanelUi$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$4$1;->this$0:Laurabuyfix/AuraPanelUi$4;

    iget-boolean v0, v0, Laurabuyfix/AuraPanelUi$4;->val$initial:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
