.class Laurabuyfix/AuraPanelUi$5$1;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Factory;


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

.field final synthetic val$clampedInit:I


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$5;I)V
    .locals 0

    .line 239
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$5$1;->this$0:Laurabuyfix/AuraPanelUi$5;

    iput p2, p0, Laurabuyfix/AuraPanelUi$5$1;->val$clampedInit:I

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

    .line 242
    iget v0, p0, Laurabuyfix/AuraPanelUi$5$1;->val$clampedInit:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
